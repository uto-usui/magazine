---
title: "Rubyにも入出力に型がつき、非同期I/Oを前提にしたAPIフレームワークがあるといいだろうか"
source: "https://tech.smarthr.jp/entry/2026/12/23/144000"
publishedDate: "2026-12-23"
category: "design"
feedName: "SmartHR Tech Blog"
author: "smarthr_dev"
---

> **Note:** Full content could not be retrieved. [Read the original article](https://tech.smarthr.jp/entry/2026/12/23/144000)

![](https://cdn-ak.f.st-hatena.com/images/fotolife/s/smarthr/20261223/20261223144002.png)

こんにちは、Developer Productivity Engineeringユニットの [@osyoyu](https://github.com/osyoyu) です。この記事はSmartHRのRuby 4.1のリリース記念企画の3日目の記事です。

-   1日目：[SpinelはRustぐらい速い？ —— Rubyは可能性にあふれている](https://tech.smarthr.jp/entry/2026/12/21/155836)
-   2日目：[RubyKaigi Effectで作ったもの41選 —— Ruby 4.1リリース記念！](https://tech.smarthr.jp/entry/2026/12/22/110249)

この記事では、最近試作しているProof of Concept（PoC）的なAPIフレームワーク「nzhttp」を紹介します。ここでのAPIフレームワークとは、入出力としてJSONを扱うことに特化したWebフレームワークのことです。

[https://github.com/osyoyu/nzhttp](https://github.com/osyoyu/nzhttp)

### 目次

-   [目次](#目次)
-   [いまさらWebフレームワーク？](#いまさらWebフレームワーク)
-   [APIの入出力に型がつくことのありがたみ](#APIの入出力に型がつくことのありがたみ)
-   [NZHTTP::Schemaによるスキーマの静的定義](#NZHTTPSchemaによるスキーマの静的定義)
    -   [RBSの生成とSteepとの連動](#RBSの生成とSteepとの連動)
    -   [型注釈をハンドラに書かずに済む](#型注釈をハンドラに書かずに済む)
    -   [Steepによる静的検査](#Steepによる静的検査)
-   [非同期I/Oとパフォーマンス](#非同期IOとパフォーマンス)
    -   [復習：非同期なI/Oになるコード](#復習非同期なIOになるコード)
    -   [リクエストのキャンセルとデッドライン](#リクエストのキャンセルとデッドライン)
    -   [Server-sent Events（SSE）にも対応](#Server-sent-EventsSSEにも対応)
-   [ベンチマーク](#ベンチマーク)
-   [まとめ](#まとめ)
-   [We are Hiring!](#We-are-Hiring)

## いまさらWebフレームワーク？

WebフレームワークはRubyでも掘り尽くされた題材のように思われます。RailsやSinatraは素晴らしいものですが、Hono（TypeScript）やFastAPI（Python）を使ってみると、Rubyのものとは一味違った良さがあるように感じられます。簡潔な記述でありながら種々の静的検査に対応し、しかも非同期I/Oの恩恵を受けパフォーマンスも良い。

昨年までの私は、こういった要素にさほど大きな魅力を感じていませんでした。多少の静的検査のために冗長な型注釈を記述したくない、非同期I/Oが必要になることはそんなにない、いざとなればRailsやSinatraにライブラリを組み込めばどうにかなるだろう、と強固に思っていたものです。

しかし、AIによるコーディングの変化を受け、この考えは少し変わりました。コードを端から端までレビューする代わりに、明快に記述されたインタフェースの定義（契約）だけに集中力を向けたい。既存のHTTP APIよりもはるかに遅くレスポンスを返すLLM APIをプロダクトに組み込み、[Server-sent Events（SSE）](https://developer.mozilla.org/ja/docs/Web/API/Server-sent_events/Using_server-sent_events)なんかも扱いたい。こういった前提で技術選定を考え直すと、HonoやFastAPIがしっくりくる反面、Rubyにはどうもちょうど良いライブラリがないのです。

そこで、Rubyでも近しい体験を作れないかと実験的に作っている、JSON APIを扱うことに特化したAPIフレームワークがnzhttpです。まずはToDo管理アプリのAPIの例をご覧ください。

class Task < NZHTTP::Schema
  required :id, String
  required :title, String
  required :priority, String
end

class CreateTask < NZHTTP::Schema
  required :title, String
  optional :priority, String, default: "normal"
end

APP = NZHTTP.app
APP.post "/tasks", body: CreateTask, responses: {201 => Task} do |ctx|
  ctx.header("location", "/tasks/123")
  ctx.json({id: "123", title: ctx.body.title, priority: ctx.body.priority}, status: 201)
end

ぱっと見て目立つのは `NZHTTP::Schema` で定義されたスキーマらしきものでしょう。これは以下の役割を果たしています。

-   実行時の入出力バリデーション
    -   未定義のキーが含まれるリクエストの拒否
-   型検査器[Steep](https://github.com/soutaro/steep)による静的な型検査のためのRBS生成
    -   この例では `Task` から生成された型がハンドラの `ctx` につき、ハンドラが `Task` に適合しないレスポンスを返しているかを型検査によって検出することができる
-   `openapi.json` の自動生成
    -   クライアントの生成にも便利

さらに、nzhttpは最初から[Falcon](https://github.com/socketry/falcon)をベースとした非同期I/Oを前提に設計されています。このことで、リクエストハンドラ内で長時間かかるI/Oを行う、あるいはnzhttp自身が長時間かけレスポンスを返す場合でもよくスケールするようになっています。

スキーマの静的定義と非同期I/Oの2つの大きなテーマについて取り上げましたので、一つずつ見ていきます。まずはAPIの入出力に型を付けることの利点について整理しておきましょう。

## APIの入出力に型がつくことのありがたみ

Rubyの好ましいとされていた性質の一つに、型注釈を記述しなくて良いという点があったように思います。かつては私もこれがRubyの最大の良さと考え、RBSについても保守的な見方をしていました（つまり、型注釈なんて書きたくない！）。

しかし、AIで大量のコードを生成するようになったことで、コードの全体をレビューすることに現実味がなくなってきました。とはいえ、まずい設計がそのまま出荷されることは避けたい。今のチームでも、設計の歪みが最もよく現れるコンポーネント間のインタフェースに限ってしっかりとレビューすることにしています。このような開発方針では、インタフェースの定義が一箇所に集約されていることでレビューの効率がぐっと向上します。

逆に、コンポーネントの内側の実装については丁寧なコードレビューを要求しない方針としています。内側の品質を維持するにあたっては高い実力をもつ基盤モデルを使うだけでなく、各種の静的検証を組み合わせることが重要とされています。インタフェースの定義に対して正しい実装になっているか、Steepで検査されることはこの一助となるでしょう。

> 補足：SmartHRのすべてのチームがこうしたレビューを簡略化するプロセスに移行しているわけではありません。一方、Developer Productivity Engineeringユニットではミッションクリティカルでないシステムを開発することが多いので、新しい開発プロセスの実験を積極的に行うことを意識しています。

## NZHTTP::Schemaによるスキーマの静的定義

nzhttpでは `NZHTTP::Schema` に1種類のJSONオブジェクトのスキーマを定義します。これが実行時のリクエスト／レスポンスのパーサーの生成元、RBSの生成元、OpenAPIの生成元の3つとして機能します。

`NZHTTP::Schema` は以下を表現できます。

-   フィールドの定義・省略可能性
    -   `required` または `optional` を通して、あるオブジェクトが持つべきフィールドを宣言できる
-   フィールドの型
    -   第2引数にRubyのクラス（`Integer` や `String` のような組込みクラス、もしくは `NZHTTP::Schema`）を指定することで、そのフィールドの値の型を宣言できる
-   フィールドのnullability
    -   nzhttpでは明示的な `null` と省略されたフィールドとを区別する

たとえば、タスクの期限（`due_date`）を部分更新する `PATCH /tasks/:id` を考えてみましょう。

class UpdateTask < NZHTTP::Schema
  optional :title, String
  optional :due\_date, String, nullable: true
end

`due_date` をキーごと省略したのか、`"due_date": null` と明示して期限を解除したいのかを、ハンドラ側では `case` で分岐できます。Steepのtype narrowingが効くため、`else` 節では安全に `String` として扱えます。

case ctx.body.due\_date
when NZHTTP::Missing
  \# キー省略の場合: 期限はそのまま維持
when nil
  \# 明示的に null が渡された場合: due\_date をクリア
else
  \# Stringの場合: 新しい期限で更新
  \# ctx.body.due\_date は String であることが Steep に保証される
end

### RBSの生成とSteepとの連動

次にRBSの生成機能をご紹介します。

この例では認証用のミドルウェアとエンドポイントのグループを追加してみます（これ自体もnzhttpの便利な機能です）。`/tasks` 以下に `AUTH` ミドルウェアが適用され、認証を要求するようになっています。

class User < NZHTTP::Schema
  required :id, String
  required :name, String
end

class ApiError < NZHTTP::Schema
  required :message, String
end

AUTH = NZHTTP.middleware(
  :authenticate,
  provides: {current\_user: User},
  responses: {401 => ApiError}
) do |ctx, nxt|
  if ctx.request.header("authorization") == "Bearer demo"
    ctx.set(:current\_user, User.new(id: "demo", name: "Demo user"))
    nxt.call
  else
    ctx.json({message: "Use Authorization: Bearer demo"}, status: 401)
  end
end

tasks = APP.group("/tasks", middleware: \[AUTH\])

tasks.post "/", body: CreateTask, responses: {201 => Task} do |ctx|
  ctx.header("x-owner-id", ctx.current\_user.id) \# non-nil な User として推論される
  ctx.json({id: "123", title: ctx.body.title, priority: ctx.body.priority}, status: 201)
end

ミドルウェアの `provides` と `responses` はグループ配下の全ルートへ自動的にマージされ、OpenAPIにも 401 が反映されます。さらに `bin/nzhttp dev` を動かしていれば、ファイル保存のたびに `sig/generated.rbs` と `openapi.json` を再生成しつつ、裏で `steep check` が走って型エラーを即座にターミナルへ出力します。

### 型注釈をハンドラに書かずに済む

nzhttpではハンドラの引数 `|ctx|` のRBSを手動で定義しなくていいよう、自動生成を頑張っています。

`sig/generated.rbs` にrouteごとの `ContextN` クラスと、リテラルパス文字列によるオーバーロードを自動生成しています。生成されるRBSの大枠はこんな感じです。

class NZHTTP::Generated::Context1 < ::NZHTTP::Context
  def body: () -> ::CreateTask
  def current\_user: () -> ::User
  def json: ({ message: ::String }, status: 401) -> ::NZHTTP::Response
          | ({ id: ::String, title: ::String, priority: ::String }, status: 201) -> ::NZHTTP::Response
end

class NZHTTP::Generated::Group0 < ::NZHTTP::App
  def group: ("/tasks", ?middleware: Array\[::NZHTTP::Middleware\]) -> ::NZHTTP::Generated::Group1
  def get: ("/health", ...) { (::NZHTTP::Generated::Context0) -> ::NZHTTP::Response } -> self
end

class NZHTTP::Generated::Group1 < ::NZHTTP::Group
  def post: ("/", ...) { (::NZHTTP::Generated::Context1) -> ::NZHTTP::Response } -> self
  def patch: ("/:id", ...) { (::NZHTTP::Generated::Context2) -> ::NZHTTP::Response } -> self
end

`APP.group("/tasks", ...)` の返り値が `Group1` になり、`tasks.post("/", ...)` のリテラル `"/"` が `Context1` にマッチすることで、ハンドラ側に型注釈を書かなくてもいいようになっています。

### Steepによる静的検査

`ctx` に型がつくようになると、以下のようなコードを実行する前に誤りであると検出できます。

tasks.post "/", body: CreateTask, responses: {201 => Task} do |ctx|
  ctx.json({id: "", title: 1984, priority: "normal"}, status: 201) \# タイトルが String でない
end

## 非同期I/Oとパフォーマンス

さて、APIフレームワークの話題で欠かしてはならないのがパフォーマンスです。

最近ではLLM APIの呼び出しなどに伴い、従来より長時間のI/Oを扱う機会が増えています。こうした数分以上にもわたることのあるリクエストを扱えるよう、nzhttpは非同期I/Oに立脚したサーバーであるFalcon上で動作させることを前提に設計しています。また、その前提のもとで実現可能になった便利な機能をいくつか組み込んでいます。

### 復習：非同期なI/Oになるコード

Ruby 3.0以降、FalconのようにFiber Schedulerを動かすサーバー上では、`Net::HTTP` や `sleep` といった標準のブロッキングI/Oはそのまま非同期に処理されます。いわゆる[colored function問題](https://journal.stuffwithstuff.com/2015/02/01/what-color-is-your-function/)に悩まされることなく、非同期な処理を実現できるのはRubyの素敵なところですね。

また、1リクエスト内で複数の外部APIを並行に呼び出したい場合も、呼び出しごとに `Async{}` でラップすれば軽量なFiberとして並行に実行されます。ただし、Fiber Schedulerに対応していないC拡張ではブロッキングI/Oになるので、利用側での注意が必要です。これもRubyらしいといえばらしいですね。

### リクエストのキャンセルとデッドライン

前述の通り、nzhttpはFiber Scheduler上で非同期I/Oを用いて動作することを大前提に設計しました。つまり、Rackアプリではありますが、UnicornやPumaは推奨環境から外し、事実上Falconのみをターゲットとしています。

非同期I/Oを前提にしたことで、いくつかの便利な性質を実装できるようになりました。たとえば、実行中のI/O待ちも含め、リクエストを安全にタイムアウトできます。[危険な `Timeout.timeout` を利用することなく](https://jvns.ca/blog/2015/11/27/why-rubys-timeout-is-dangerous-and-thread-dot-raise-is-terrifying/)、リクエスト全体に5秒のタイムアウトをかけている点にご注目ください。

\# リクエスト全体のタイムアウトを5秒に指定
APP = NZHTTP.app(timeout: 5)

APP.post "/summarize", body: Prompt, responses: {200 => Summary} do |ctx|
  \# 5秒を超過すると Net::HTTP の応答待ちが "いい感じに" 中断され、504 が返る
  res = Net::HTTP.post(
    URI("https://api.example.com/very\_slow\_api"),
    JSON.generate(prompt: ctx.body.prompt),
    "content-type" => "application/json"
  )
  ctx.json({text: res.body})
ensure
  \# タイムアウトで中断された場合も ensure ブロックが安全に実行される
end

これを実現するため、nzhttpではリクエストのミドルウェアとハンドラを `Async::Task` の子タスクとして実行しています。`NZHTTP.app(timeout: ...)` で指定したデッドラインを超過した場合や、`ctx.cancellation.cancel` で明示的にキャンセルされた場合は、進行中の `Net::HTTP` のソケット待ちなどをその場で中断し、`ensure` 節を実行した上で、それぞれHTTPステータス504/503を返します。

### Server-sent Events（SSE）にも対応

せっかく長時間かかる処理を扱いやすくなったので、nzhttpではSSEへの対応を最初から組み込んでいます。

Railsにも `ActionController::Live` の対応はありますが、Puma的なモデルのサーバーで動かすとThreadを占有してしまう・データベースのコネクションプールを枯らしてしまう、などの問題が起きがちです。nzhttpではこの辺が最初から考慮に入っており、気持ちよく・安全に実装を書けるはずです。

例として、長時間かかる別のAPIを呼び出しつつ、そこから得られるデータをSSEでストリームするようなハンドラを考えてみましょう。

APP.post "/chat", body: Prompt, responses: {200 => NZHTTP.stream(Token)} do |ctx|
  ctx.sse do |stream|
    stream.on\_abort { warn "chat client disconnected" }
    begin
      ctx.body.prompt.split.each\_with\_index do |word, index|
        stream.emit({text: word}, event: "token", id: index.to\_s)
        sleep 0.02
      end
    ensure
      \# 実際のアプリではここで上流 SDK のストリームを閉じる
    end
  end
end

`ctx.sse` を呼び出すことで、SSEによるストリーミングを行うことが宣言できます。もちろん `stream` にも型がついているので、通常のJSONレスポンスと同様に、 `stream.emit` に渡すペイロードにもSteepによる静的型検査と実行時のバリデーションが効きます。例えば `stream.emit({text: 42})` のような型の誤りも静的に検出できます。

## ベンチマーク

PoCとはいえ、APIフレームワークとしてパフォーマンスは無視できません。ベンチマークを取ってみましょう。

1リクエストの中で50 msかかる外部のHTTP APIを3並行で呼び出す（Fan-out）ワークロードを128個のコネクションで呼び出した結果が以下です。理論的には `128 / 0.05s = 2,560 req/s` 出るはずです。

サーバー構成

128 I/O (req/s)

p95 latency (ms)

nzhttp / Puma (64 threads)

1,152

123.37

**nzhttp / Falcon (fiber fan-out)**

**2,346**

**60.48**

Go (`net/http`, GOMAXPROCS=1)

2,442

56.17

細かく比較していきましょう。Puma（64 threads）では 128 の同時リクエストに対してスレッド数がボトルネックとなり、約 1,152 req/s（p95 約 123 ms）で頭打ちになります。一方、Falcon（Fiber）によるFan-outでは2,346 req/sに達し、理論値およびGoに肉薄する結果となりました。本質的にはFalconがすごいという話ではありますが、型検査のオーバーヘッドを払っても十分なパフォーマンスが出ることが分かります。

もちろん、これはI/O待ちが支配的なワークロードでの結果であり、小規模なJSONを返すだけの純粋なCPU boundな処理では依然としてGoの方が約4倍高速です。CPU boundな処理についてはRuby 4.1で大幅強化されたRactorを利用することでどうにかしたいところです。

## まとめ

「Rubyにも入出力に型がつき、非同期I/Oを前提にしたAPIフレームワークがあるといいだろうか」。1年前の私であれば、少なくとも全肯定はしなかったと思いますが、実際に試作してさわってみると感想が変わったように思います。

人間がタイピングするコードが減った未来でも、Rubyが実用的に選ばれ続ける言語であるよう頑張りたいです。

## We are Hiring!

SmartHRでは[RFC 9110](https://datatracker.ietf.org/doc/html/rfc9110)に関心のあるエンジニアを募集しています。