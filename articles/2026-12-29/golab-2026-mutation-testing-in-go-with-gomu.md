---
title: "GoLab 2026 登壇記：Mutation Testing in Go with gomu と現地で学んだこと"
source: "https://tech.layerx.co.jp/entry/golab-2026"
publishedDate: "2026-12-29"
category: "engineering"
feedName: "LayerX エンジニアブログ"
author: "sivchari"
fetchedBy: "playwright"
---

こんにちは。バクラク事業部 の [sivchari](https://x.com/sivchari) です。

2026 年 11 月 1 日から 3 日にかけて、イタリアのボローニャで [GoLab 2026](https://golab.io/) が開催されました。僕は「Your tests pass, but do they work? Mutation Testing in Go with gomu」というタイトルで登壇し、参加者としてもワークショップやセッションを楽しんできました。はじめての英語での登壇でもあり、忘れたくないことがたくさんあるので、現地で学んだこと、自分の発表、そして素敵な出会いについて書き残しておきます。

![GoLab 2026 のオープニング。](https://cdn-ak.f.st-hatena.com/images/fotolife/s/sivchari/20261228/20261228221548.jpg)

## Workshop: Mechanical Sympathy in Go[](#Workshop-Mechanical-Sympathy-in-Go)

初日は Jesús Espino さんによる [Mechanical Sympathy in Go](https://golab.io/talks/mechanical-sympathy-in-go-workshop) のワークショップに参加しました。今回の GoLab で特に良かったコンテンツのひとつです。資料は [GitHub](https://github.com/jespino/mechanical-sympathy-workshop) と [サイト](https://jespino.github.io/mechanical-sympathy-workshop/) で公開されています。

ワークショップ全体の進め方は一貫していました。benchmark を回し、pprof で見て、`-gcflags` でコンパイラの判断を確認し、直して、benchstat で比較するという流れを lab ごとに繰り返します。ラップトップで計測するので「回している間は他の作業はしないでね」と最初に言われたのも、当たり前ですが大事な話です。

### CPU profile には runtime しか出てこなかった[](#CPU-profile-には-runtime-しか出てこなかった)

profiling の lab で CPU profile を `-top -cum` で見てみると、上位に並ぶのは `runtime.systemstack` や `runtime.kevent`、`runtime.gcStart` といった runtime の関数ばかりでした。`head -50` まで広げてようやく自分のコードが出てきます。

一方で memory profile を `-sample_index=alloc_space` で見ると、原因がすぐにわかりました。

$ go tool pprof \-sample\_index\=alloc\_space \-top mem.prof | head \-12
Showing nodes accounting for 2.78GB, 99.35% of 2.80GB total
      flat  flat%   sum%        cum   cum%
    1.02GB 36.24% 36.24%     1.02GB 36.24%  regexp/syntax.(\*compiler).inst (inline)
    0.78GB 27.85% 64.09%     0.78GB 27.85%  regexp/syntax.(\*parser).newRegexp (inline)
    0.27GB  9.62% 73.71%     2.47GB 88.22%  regexp.compile

allocation の 88% が `regexp.compile` です。hot path で正規表現をコンパイルし続けた結果として GC の負荷が高くなり、CPU profile には runtime ばかりが見えていたのだと理解しました。CPU profile だけを眺めていると見落とすので、両方を見る癖をつけたいところです。

ちなみに pprof の memory profile はデフォルトでサンプリングされています。すべての allocation を記録したいときは `go test` に `-memprofilerate=1` を渡します。これは知りませんでした。

### stack に置いて allocation を消す[](#stack-に置いて-allocation-を消す)

`append(dst[:0], ...)` で既存の backing array を使い回す、というのはメモリ節約でよく出てくる書き方です。`fmt.Appendf` を使うと引数が `any` になり、そこで heap への escape が生まれるので、あえて `append` と `strconv.AppendInt` で頑張る、という話も面白かったです。

escape analysis の lab で出てきたこのコードにはなるほどと思いました。

func CountKnownAfter(known map\[string\]bool, names \[\]string) int {
    var scratch \[128\]byte
    n := 0
    for \_, name := range names {
        key := appendNormalized(scratch\[:0\], name)
        if known\[string(key)\] {
            n++
        }
    }
    return n
}

stack 上の固定長配列を scratch として使い、map の lookup を `m[string(b)]` と書くことで、コンパイラが allocation なしで処理してくれます。

### コンパイラに聞く[](#コンパイラに聞く)

[interface と boxing の lab](https://jespino.github.io/mechanical-sympathy-workshop/08-interfaces-boxing.html) では、inline される場合とされない場合を比較するための `//go:noinline` の使い方が参考になりました。[bounds check elimination の lab](https://jespino.github.io/mechanical-sympathy-workshop/09-bounds-check-elimination.html) で使った次のフラグも、すぐに手元で試したいものです。

go build \-gcflags\='\-d=ssa/check\_bce/debug=1' ./...

`-gcflags` 自体は知っていましたが、計測して、コンパイラに聞いて、直して、比較する、という流れを 1 ステップずつ積み上げていく進め方がとてもよかったです。bce についても機能として入ったことは知っていましたが、実際に手元で触ることで理解が深まり良かったです。

## Keynote: Go in the New World[](#Keynote-Go-in-the-New-World)

2 日目の朝のキーノートは Go team の Jonathan Amsterdam さんによる [Go in the New World](https://golab.io/talks/go-in-the-new-world) でした。印象に残ったのは、新しい時代ではトークンもリソースのひとつになったという話です。そして Go はこの時代でもトークン効率がいい言語だという主張でした。

Go の強みとして挙げられていたのは、互換性、goroutine や channel、mutex による並行性、セキュリティ、そしてワンバイナリであることや profile をはじめとした生産性です。

syntax tree の明確さの話にも納得しました。Go では `a-b` と書かれていれば、それは引き算だと決まります。Claude の risk-based approval を例に、言語としての堅牢性が重要になるという話でした。標準ライブラリを使うことで CVE のリスクを避けられるという話もありました。

一方で nil を避けることの難しさや、struct と変数の初期化といった Go がまだ抱えている課題にも触れられていました。なかでも面白かったのは union についての話です。以前は union を入れないというデザインを気に入っていたけれど、いまは入れてもいいと思っている、という個人的な意見を Go team の人から聞けたのは新鮮でした。言語の互換性は大事だけれど、同じくらい意味の正確性も重要だから、という理由です。

## 登壇: Your tests pass, but do they work?[](#登壇-Your-tests-pass-but-do-they-work)

僕のセッションでは Mutation Testing と、それを Go 向けに実装した OSS ツール [gomu](https://github.com/sivchari/gomu) についてお話ししました。スライドは [Speaker Deck](https://speakerdeck.com/sivchari/golab-2026) で公開しています。

![GoLab 2026 の登壇会場。タイトルスライド「Your tests pass, but do they work?」の前に立っている](https://cdn-ak.f.st-hatena.com/images/fotolife/s/sivchari/20261228/20261228221554.jpg)

### 発表の趣旨[](#発表の趣旨)

「CI が通ったのでレビューお願いします」「CI が落ちているので直してください」。この 2 つの文章に異論を唱える人はいません。命名やアーキテクチャ、PR の大きさではチームの意見が割れても、CI の green check だけは全員がすでに合意しているものです。そしていまは AI エージェントも同じように CI を使います。CI を回し、失敗を読み、直して、green になった瞬間に「完了しました」と判断します。

エージェントが書くコードの量は、人間が 1 行ずつ読める量をとっくに超えています。そうなると問うべきは CI が green かどうかではなく、その green check をどれだけ信頼できるのかです。

発表では 5 行の `Div` 関数をずっと例に使いました。

func Div(a, b int) (int, error) {
    if b == 0 {
        return 0, errors.New("b must not be zero")
    }
    return a / b, nil
}

func TestDiv(t \*testing.T) {
    \_, \_ = Div(1, 1) 
    \_, \_ = Div(1, 0) 
}

このテストは assertion をひとつも書いていませんが、すべての statement を通るので coverage は 100% です。割り算を掛け算に書き換えてもテストは通り続けます。coverage が教えてくれるのは「その行が実行されたか」であって「その結果が検証されたか」ではありません。

そこで Mutation Testing です。コードにわざと小さなバグ (mutant) を埋め込み、既存のテストが落ちれば KILLED、通ってしまえば SURVIVED と数えます。先ほどのテストに gomu をかけると、coverage 100% に対して mutation score は 35.7% でした。しかも KILLED になった 5 つはすべて、ゼロ除算の panic でテストバイナリが落ちただけで、テストが何かを検証した結果ではありません。同じ 5 行、同じテストから 100% と 35.7% という 2 つの数字が出てくる、というのがこの発表で一番伝えたかったことです。

### gomu の中身[](#gomu-の中身)

後半は Go を書く人に向けて、gomu の内部実装を紹介しました。mutant の生成はテキスト置換ではなく `go/ast` の node に対する操作で行い、`go/types` の型情報でコンパイルが通らない mutant を事前に落としています。

gomu の Go だからこそできるユニークな実装は mutant の実行部分です。Go 1.16 で入った `-overlay` フラグを使うことで、working tree を一切書き換えずに mutant を走らせています。`-overlay` はもともと gopls が保存されていないバッファを型チェックするために用意されたフラグですが、リポジトリに存在しない mutant を走らせるのにもそのまま使えます。mutant ごとにディレクトリが分かれるので、ファイルロックなしで goroutine と semaphore だけで並列に回せます。

### 発表を終えて[](#発表を終えて)

普段 OSS のメンテナンスを行う中で英語の読み書き等は発生するので、抵抗は以前に比べると少ないです。また登壇自体も初めてではなかったのですが、英語での発表自体は今回がはじめてで、かなり緊張していました。お昼の後一発目の登壇だったのもありランチ食べずに流れを確認していました。

それでも発表のあとには質問をしに来てくれる人がいて、会場で「良かったよ」と声をかけてくれる人もいました。とても嬉しかったです。発表が終わり、緊張もほどけてお腹が空いた頃にはランチは無くなっていました。食べておけばよかったです。

## 印象に残ったセッション[](#印象に残ったセッション)

### Yes, it runs Doom[](#Yes-it-runs-Doom)

Tarcisio Ferraz さんの [Yes, it runs Doom: building a WebAssembly VM in Go from scratch](https://golab.io/talks/yes-it-runs-doom-building-a-webassembly-vm-in-go-from-scratch) が良かったです。最小の WebAssembly インタプリタからはじめて、少しずつ発展させていき、最後には Doom が動きます。実装は [goom](https://github.com/tarcisiozf/goom) と [wasp](https://github.com/tarcisiozf/wasp) で公開されています。

### State of Agentic Coding[](#State-of-Agentic-Coding)

そしてセッションの中で特に良かったのが、Daniela Petruzalek ([danicat](https://danicat.dev/)) さんの [State of Agentic Coding](https://golab.io/talks/state-of-agentic-coding) です。

MCP は増やしすぎると context window を圧迫するので、ドキュメントの取得のような向いている用途に使い、それ以外は skills と CLI で、という整理は日頃から僕も感じているため非常に納得感がありました。何を MCP にして、何を skills や CLI に任せるのかは、LayerX で内製している Background Coding Agent の [haro](https://tech.layerx.co.jp/entry/haro-in-haro) でもうまく考えたいテーマです。

## 素敵な出会い[](#素敵な出会い)

GoLab ではたくさんの素敵な出会いがありました。

ひとりは先ほど発表を紹介した danicat さんです。実は danicat さんは僕にとって前から憧れの人でした。danicat さんが GopherCon 2024 で話した「[Who Tests the Tests?](https://www.youtube.com/watch?v=av2f2okDOyk)」というセッションを聞いたことが、gomu を作るモチベーションになったからです。その gomu の話をしに来た GoLab で、きっかけをくれた本人に会うことができました。

![GoLab 2026 の会場で danicat さんと撮った写真](https://cdn-ak.f.st-hatena.com/images/fotolife/s/sivchari/20261228/20261228221524.jpg)

もうひとりは [Klaus Post](https://github.com/klauspost) さんです。Go で圧縮を扱ったことがある人なら [klauspost/compress](https://github.com/klauspost/compress) にお世話になっているのではないでしょうか。GoLab でも [Go data compression](https://golab.io/talks/go-data-compression) というタイトルで登壇されていました。懇親会でたまたま横の席になり、そこから仲良くなって一緒に写真も撮りました。OSS を運営していくことの難しさについて話せたのも嬉しかったです。

![GoLab 2026 の懇親会で Klaus Post さんと撮った写真](https://cdn-ak.f.st-hatena.com/images/fotolife/s/sivchari/20261228/20261228221542.jpg)

日本から持っていった Go Conference 2026 のバッジでも盛り上がりました。

## まとめ[](#まとめ)

学生の頃にオンラインで Go Conference に登壇したところからはじまって、海を越えて Go の話をしに行くところまで来ることができました。

GoLab の運営のみなさま、発表を聞いてくださったみなさま、現地で声をかけてくださったみなさま、本当にありがとうございました。Grazie!

LayerX で、一緒に Go を書く方をお待ちしています！

[https://open.talentio.com/r/1/c/layerx/pages/113198](https://open.talentio.com/r/1/c/layerx/pages/113198)

[https://open.talentio.com/r/1/c/layerx/pages/81843](https://open.talentio.com/r/1/c/layerx/pages/81843)

[https://open.talentio.com/r/1/c/layerx/pages/52741](https://open.talentio.com/r/1/c/layerx/pages/52741)