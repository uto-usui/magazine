---
title: "「YAPC::Tokyo 2026 事後勉強会 —— “Glue”vy & Patchworks」を開催しました"
source: "https://tech.smarthr.jp/entry/2026/12/22/070000"
publishedDate: "2026-12-21"
category: "design"
feedName: "SmartHR Tech Blog"
author: "smarthr_dev"
---

![SmartHRのロゴと「YAPC::Tokyo 2026 事後勉強会 “Glue”vy &amp; Patchworks!!!」のタイトル。下に「12.10（木）19:00〜」と「住友不動産六本木グランドタワー8階」とある。左にはカセットテープ、右にはマイクを持った手の絵が描かれている](https://cdn-ak.f.st-hatena.com/images/fotolife/s/smarthr/20261221/20261221160818.png)

こんにちは。SmartHRのプロダクトエンジニアの[naitoh](https://github.com/naitoh)と、pandamanです。

SmartHRは、2026年12月10日（木）に、「[YAPC::Tokyo 2026 事後勉強会 —— “Glue”vy & Patchworks](https://smarthr.connpass.com/event/412070/)」を開催しました。[YAPC::Tokyo 2026](https://yapcjapan.org/2026tokyo/)のあとに、参加した方どうしで振り返るために開いた勉強会です。この記事では、その模様をお届けします。オープニングからharukiさんの発表までをnaitohが、yurikoさんの発表から最後までをpandamanが担当します。

YAPC::Tokyo 2026の当日の様子は、次の記事でお届けしています。

[tech.smarthr.jp](https://tech.smarthr.jp/entry/2026/12/10/161630)

## 目次

-   [目次](#目次)
-   [開催概要](#開催概要)
-   [オープニング](#オープニング)
-   [登壇枠](#登壇枠)
-   [YAPC::Tokyo 2026がYAPC初参加だった方によるLT](#YAPCTokyo-2026がYAPC初参加だった方によるLT)
    -   [「RubyistがYAPCに初めて参加してみて」（noriさん）](#RubyistがYAPCに初めて参加してみてnoriさん)
    -   [「やれっていわれた」（harukiさん）](#やれっていわれたharukiさん)
    -   [「YAPC::Tokyo 2026に参加してよかったと伝えたい」（yurikoさん）](#YAPCTokyo-2026に参加してよかったと伝えたいyurikoさん)
    -   [「強くなくてもOSSに参加してみる」（井上 裕也さん）](#強くなくてもOSSに参加してみる井上-裕也さん)
-   [YAPC::Tokyo 2026がYAPC2回目以上の参加だった方によるLT](#YAPCTokyo-2026がYAPC2回目以上の参加だった方によるLT)
    -   [「いろんな形でYAPCに参加して思ったこと」（kimkim0106さん）](#いろんな形でYAPCに参加して思ったことkimkim0106さん)
    -   [「勝手に選定 YAPC::Asia/Japan史上最高のLT5選」（moznionさん）](#勝手に選定-YAPCAsiaJapan史上最高のLT5選moznionさん)
    -   [「極私的YAPC::\*参加記録」（荻野淳也さん）](#極私的YAPC参加記録荻野淳也さん)
-   [YAPC::Tokyo 2026スピーカーの方によるLT](#YAPCTokyo-2026スピーカーの方によるLT)
    -   [「幻になったアンコール」（5hunさん）](#幻になったアンコール5hunさん)
    -   [「cowsay, forever」（makenowjust（藤浪大弥）さん）](#cowsay-forevermakenowjust藤浪大弥さん)
-   [YAPC::Tokyo 2026オーガナイザーの方によるLT](#YAPCTokyo-2026オーガナイザーの方によるLT)
    -   [「YAPC::Tokyo 2026で生み落としたコンテンツたちの狙いと今後」（Pasta-Kさん）](#YAPCTokyo-2026で生み落としたコンテンツたちの狙いと今後Pasta-Kさん)
    -   [「なにが YAPC を YAPC たらしめるのか」（karupaneruraさん）](#なにが-YAPC-を-YAPC-たらしめるのかkarupaneruraさん)
-   [写真撮影](#写真撮影)
-   [懇親会](#懇親会)
-   [まとめ](#まとめ)
-   [We Are Hiring!](#We-Are-Hiring)

## 開催概要

YAPC::Tokyo 2026 事後勉強会は、YAPC::Tokyo 2026の約2週間後に、SmartHRが主催して開きました。会場は、東京・六本木のSmartHR Space（住友不動産六本木グランドタワー8階）です。

[smarthr.connpass.com](https://smarthr.connpass.com/event/412070/)

## オープニング

司会は、SmartHRの[itojum](https://x.com/itojum1230)さんです。会場の案内や注意事項を伝えたあと、登壇枠と登壇者を紹介しました。

![SmartHRのロゴが掲げられた壁の前の演台で、司会が話している。左右のスクリーンには「登壇者の皆様と枠のご紹介」と題したスライドが映り、YAPC初参加枠、YAPC 2回目以上枠、スピーカー枠、オーガナイザー枠ごとに登壇者の名前が並んでいる。手前の客席には、参加者が後ろ姿で座っている](https://cdn-ak.f.st-hatena.com/images/fotolife/s/smarthr/20261216/20261216183638.jpg)

登壇枠と登壇者を紹介する、司会のitojumさん

## 登壇枠

今回の事後勉強会では、YAPC::Tokyo 2026とのかかわり方に合わせて、[LT（Lightning Talk）](https://shibuya.pm.org/blosxom/common/lightning_talks.html)の登壇枠を次の4つ設けました。

-   YAPC::Tokyo 2026がYAPC初参加だった方によるLT
-   YAPC::Tokyo 2026がYAPC2回目以上の参加だった方によるLT
-   YAPC::Tokyo 2026スピーカーの方によるLT
-   YAPC::Tokyo 2026オーガナイザーの方によるLT

4つの枠をあわせて、11名が5分間のLTをしました。枠ごとにドラ係を立て、5分たった発表にはドラを鳴らしてもらいました。

まずは、YAPC::Tokyo 2026がYAPC初参加だった方によるLTです。ドラ係は、登壇者と同じくYAPC::Tokyo 2026がYAPC初参加だった[chae](https://github.com/chae-mfac)さんでした。

![木目の壁の前で、髪の長い人がステージの横に立ち、ひもでつるしたドラとばちを手に持っている](https://cdn-ak.f.st-hatena.com/images/fotolife/s/smarthr/20261216/20261216183644.jpg)

ドラ係のchaeさん

### 「RubyistがYAPCに初めて参加してみて」（noriさん）

最初は、SmartHRの[nori](https://github.com/se4weed)さんによる「RubyistがYAPCに初めて参加してみて」でした。

ふだんはRubyを書いていて、Perlは学生時代に少し書いただけというnoriさんが、YAPCに初めて参加して考えたことを話しました。藤原俊一郎さんのキーノート「[すべてのものはパッチである](https://fortee.jp/yapc-tokyo-2026/proposal/364b54ba-a56c-42b5-9b55-ea57cc03a8c1)」を聞いて、今あるものに小さく足して直す日々の開発を「パッチワーク」として捉え直したそうです。また、小賀昌法さんのセッション「[15年前に技術力評価会を作った。いまは「何を伸ばすか」より、「どんな状況なら力が出るか」を考えている](https://fortee.jp/yapc-tokyo-2026/proposal/f3b8790a-01f7-4ec1-ad85-57e8ce90b1e8)」を聞いて、自分が力を発揮できた状況を振り返ることの大切さに気づいたといいます。

私も、日々の開発ではパッチを当てるように仕組みを少しずつ改善しているので、まさにパッチワークだと共感しました。

![SmartHRのロゴが掲げられた青緑の壁の前で、登壇者が演台に立ち、マイクを持って話している。左右のスクリーンには「でも、聞きたいセッションがたくさん」と映っている。手前の客席では、参加者が後ろ姿で座り、ノートパソコンを開いている人もいる](https://cdn-ak.f.st-hatena.com/images/fotolife/s/smarthr/20261217/20261217183038.jpg)

発表するnoriさん

[speakerdeck.com](https://speakerdeck.com/se4weed/yapc-tokyo2026-jigo-benkyoukai-nori)

### 「やれっていわれた」（harukiさん）

次は、[haruki](https://x.com/tari_3210_)さんによる「やれっていわれた」でした。

新卒1年目のharukiさんは、「やれ」と言われたことをきっかけに、YAPC::Tokyo 2026に当日スタッフとして初めて参加しました。司会やタイムキープ、誘導といった運営の裏側や、すさまじい量のノベルティを目の当たりにしたそうです。また、駅伝LTや即席LTでは、ベテランの参加者たちの熱意に心を動かされ、登壇者それぞれのキャリアの話も1つ1つがとても面白かったと話しました。

私は、こうしたキャリアの話が、harukiさんのような若い人たちのこれからの学びになればいいなと思いました。

![SmartHRのロゴが掲げられた青緑の壁の前で、登壇者が演台に立ち、マイクを持って話している。左のスクリーンには、「やれっていわれた」というタイトルのスライドが映っている](https://cdn-ak.f.st-hatena.com/images/fotolife/s/smarthr/20261216/20261216183657.jpg)

発表するharukiさん

### 「YAPC::Tokyo 2026に参加してよかったと伝えたい」（yurikoさん）

ここからは、pandamanがお届けします。

次は、SmartHRの[yuriko](https://x.com/yuriko12111)さんによる「YAPC::Tokyo 2026に参加してよかったと伝えたい」でした。

同僚にYAPCの楽しさを聞いて初めて参加したyurikoさんは、[イベントソーシングのハンズオン](https://fortee.jp/yapc-tokyo-2026/proposal/a21683f2-0372-4df7-9e4c-5c0fb02faca7)で、自分の手を動かしながら学ぶ面白さを知りました。藤原俊一郎さんのキーノート「[すべてのものはパッチである](https://fortee.jp/yapc-tokyo-2026/proposal/364b54ba-a56c-42b5-9b55-ea57cc03a8c1)」で知った「隙間家具OSS」は、身近な不便を解決するソフトウェアを自分でも作ってみたいと思うきっかけになったそうです。今度は自分が、会場で何を学んだか、参加して仕事への意欲がどう変わったかを同僚に伝えたいと話しました。

カンファレンスから「自分のやる気」も持ち帰れるという話には私も同感で、YAPCのあとの夕飯がおいしかったのも、たぶんそのせいです。

![SmartHRのロゴが掲げられた青緑の壁の前で、登壇者が演台に立ち、マイクを持って話している。左右のスクリーンには、「YAPC::Tokyo 2026に参加してよかったと伝えたい」というタイトルのスライドが映っている。手前の客席には、参加者が後ろ姿で座っている](https://cdn-ak.f.st-hatena.com/images/fotolife/s/smarthr/20261217/20261217183055.jpg)

発表するyurikoさん

[speakerdeck.com](https://speakerdeck.com/yuriko1211/yapc-tokyo-is-good)

### 「強くなくてもOSSに参加してみる」（井上 裕也さん）

続いて、[井上 裕也](https://github.com/inoway46)さんが「強くなくてもOSSに参加してみる」を発表しました。

井上さんは、Node.jsに寄せられた課題をほかの開発者と整理するうちに、オープンソースソフトウェア（OSS）は自分たちで育てるものだと感じるようになりました。YAPCでJxckさんの「[日本の Web と標準化の距離](https://fortee.jp/yapc-tokyo-2026/proposal/4b4ba620-537c-4748-9512-72bb5aaa86e7)」を聞いたことをきっかけに、インターネット技術の標準化に取り組むIETF（Internet Engineering Task Force）のメーリングリストにも登録しました。会話データを扱う仕様の議論にも、具体的な事例を持ち寄れそうだと話しました。

井上さんがご自身の経験を通して、OSSに参加するハードルは思ったより高くないよ、コワクナイヨ、と伝えてくれたのが印象に残りました。

![SmartHRのロゴが掲げられた青緑の壁の前で、登壇者が演台に立ち、マイクを持って話している。左のスクリーンには、「強くなくてもOSSに参加してみる」というタイトルのスライドが映っている](https://cdn-ak.f.st-hatena.com/images/fotolife/s/smarthr/20261216/20261216183712.jpg)

発表する井上 裕也さん

## YAPC::Tokyo 2026がYAPC2回目以上の参加だった方によるLT

次は、YAPC::Tokyo 2026がYAPC2回目以上の参加だった方によるLTです。ドラ係は、Rubyコミッターで、YAPC::Tokyo 2026で「[Perl on Ruby → Ruby on Python → Python on Perl → ...](https://fortee.jp/yapc-tokyo-2026/proposal/6e17c376-6460-4fa7-bb63-1cf656e506ed)」を発表した[makenowjust（藤浪大弥）](https://x.com/make_now_just)さんでした。

![髪を後ろで束ねた人が、ひもでつるしたドラをばちで鳴らそうとしている。後ろのスクリーンには、YAPC::Fukuoka 2025のトーク「伝統的日本企業のソフトウェアエンジニアになって無双しよう！」を紹介するスライドが映っている](https://cdn-ak.f.st-hatena.com/images/fotolife/s/smarthr/20261216/20261216183718.jpg)

ドラ係のmakenowjust（藤浪大弥）さん

### 「いろんな形でYAPCに参加して思ったこと」（kimkim0106さん）

最初は、[kimkim0106](https://x.com/kimkim0106_3218)さんによる「いろんな形でYAPCに参加して思ったこと」でした。

kimkim0106さんは、2024年の函館ではスポンサーLTで登壇し、翌年の福岡では運営の役に立ちたいとボランティアスタッフに応募して、LTの終了を知らせるドラを鳴らしました。今回の東京では、Larry Wallさんを前にLTをしました。心残りは、持ち時間より早く話し終えたため、miyagawaさんにドラを鳴らしてもらえなかったことだそうです。

ドラを鳴らしてもらうのも憧れのエンジニアと交流するきっかけになると思うと、YAPCってフラットなカンファレンスだなと感じました。

![SmartHRのロゴが掲げられた青緑の壁の前で、登壇者が演台に立ち、マイクを持って話している。左のスクリーンには、「いろんな形でYAPCに参加して思ったこと」というタイトルのスライドが映っている](https://cdn-ak.f.st-hatena.com/images/fotolife/s/smarthr/20261216/20261216183727.jpg)

発表するkimkim0106さん

[speakerdeck.com](https://speakerdeck.com/kimkim0106/261210-ironna-katachi-de-yapc-ni-sanka-shi-te-omota-koto)

### 「勝手に選定 YAPC::Asia/Japan史上最高のLT5選」（moznionさん）

次は、[moznion](https://x.com/moznion)さんによる「勝手に選定 YAPC::Asia/Japan史上最高のLT5選」でした。

かつてのYAPC::AsiaではLTの採択が当日に発表され、moznionさん自身も採択が決まってからスライドを作り始めたそうです。お気に入りの5本には、hakobe932さんが2011年に発表した、Perlでアニメの番組表を扱う話も入っています。最後の1本に選んだ2010年の「[草とPerl](https://www.youtube.com/watch?v=BFzMlHMbl80)」は、ぜひ映像で見てほしいと勧めていました。

5分では聞けなかった話の続きを発表のあとで聞きに行くと、そこから登壇者との会話が始まる、というのがLTのいいところだなと思いました。

![SmartHRのロゴが掲げられた青緑の壁の前で、登壇者が演台に立ち、マイクを持って話している。左のスクリーンには、「勝手に選定 YAPC::Asia/Japan史上最高のLT5選」というタイトルのスライドが映っている](https://cdn-ak.f.st-hatena.com/images/fotolife/s/smarthr/20261216/20261216183734.jpg)

発表するmoznionさん

[speakerdeck.com](https://speakerdeck.com/moznion/yapc-lt-best5)

### 「極私的YAPC::\*参加記録」（荻野淳也さん）

続いて、荻野淳也さんが「極私的YAPC::\*参加記録」を発表しました。

荻野さんはチケットの購入メールや当時のTwitterの投稿を手がかりに、2006年からの参加歴をたどりました。2015年には、会場にいられたのはわずか1時間でした。2024年の函館ではコーヒーをふるまう側で参加し、2日間でおよそ600杯をいれたそうです。

荻野さんの参加記録には、長く続いてきたYAPCならではの物語があって、コーヒーのような深みを感じました。

![SmartHRのロゴが掲げられた青緑の壁の前で、登壇者が演台に立ち、マイクを持って話している。左のスクリーンには、「極私的YAPC::\*参加記録」というタイトルのスライドが映っている](https://cdn-ak.f.st-hatena.com/images/fotolife/s/smarthr/20261216/20261216183740.jpg)

発表する荻野淳也さん

## YAPC::Tokyo 2026スピーカーの方によるLT

10分間の休憩を挟んで、YAPC::Tokyo 2026スピーカーの方によるLTです。ドラ係は、SmartHRの[osyoyu](https://x.com/osyoyu)さんでした。

![帽子をかぶり、オレンジ色のTシャツを着た人が、ひもでつるしたドラをばちで鳴らしている。奥のステージでは登壇者が片手を挙げ、スクリーンには「cowsay.wasm」のコマンドと、「YAPC Forever」と話す牛のアスキーアートが映っている](https://cdn-ak.f.st-hatena.com/images/fotolife/s/smarthr/20261216/20261216183747.jpg)

ドラ係のosyoyuさん

### 「幻になったアンコール」（5hunさん）

最初は、[5hun](https://x.com/5hun_s)さんによる「幻になったアンコール」でした。

本編の発表「[ファミコン音源をコードで再現する](https://fortee.jp/yapc-tokyo-2026/proposal/70842adc-f0ed-4c2d-8d18-c438f9b5e9d1)」でフルートを演奏した5hunさんは、アンコールの曲も用意していました。もう1曲聞きたいと声をかけてくれるはずだった知人が当日来られず、アンコールはお預けになったそうです。そこで事後勉強会では、ファミコン音源の伴奏に合わせて、エルガーの「威風堂々」をフルートで演奏しました。

笛を吹くソフトウェア界の有名人といえば、GNUプロジェクトの創始者である[リチャード・ストールマン](https://ja.wikipedia.org/wiki/%E3%83%AA%E3%83%81%E3%83%A3%E3%83%BC%E3%83%89%E3%83%BB%E3%82%B9%E3%83%88%E3%83%BC%E3%83%AB%E3%83%9E%E3%83%B3)さん（RMS）を連想しました。

![SmartHRのロゴが掲げられた青緑の壁の前で、登壇者が演台に立って話している。演台の横には譜面台が置かれ、左のスクリーンには「幻になったアンコール」というタイトルのスライドが映っている](https://cdn-ak.f.st-hatena.com/images/fotolife/s/smarthr/20261216/20261216183753.jpg)

発表する5hunさん

![SmartHRのロゴが掲げられた青緑の壁の前で、登壇者が演台に立ち、譜面台の楽譜を見ながらフルートを吹いている。左のスクリーンには、エルガーの「威風堂々」を日本語と英語で紹介する文章が映っている](https://cdn-ak.f.st-hatena.com/images/fotolife/s/smarthr/20261218/20261218131115.jpg)

「威風堂々」をフルートで演奏する5hunさん

[speakerdeck.com](https://speakerdeck.com/5hun/maboroshi-ni-nata-ankoru)

### 「cowsay, forever」（makenowjust（藤浪大弥）さん）

次は、本編で「[Perl on Ruby → Ruby on Python → Python on Perl → ...](https://fortee.jp/yapc-tokyo-2026/proposal/6e17c376-6460-4fa7-bb63-1cf656e506ed)」を発表した[makenowjust（藤浪大弥）](https://x.com/make_now_just)さんによる「cowsay, forever」でした。

`cowsay`は牛の吹き出しに好きな言葉を表示するコマンドで、牛の絵を定義するファイルもPerlで書かれています。Goによる移植版には、このファイルをそのまま実行できるようにPerlの処理系を組み込んだものもあります。藤浪さんはC言語で書いた`cowsay`をWebAssemblyにコンパイルし、自作のツール`dewasm`でRubyのコードに変換して、牛を表示してみせました。

自分の持っている技術を次々と`cowsay`につなぎ込んでいく藤浪さんの情熱がすごかったです。

![SmartHRのロゴが掲げられた青緑の壁の前で、登壇者が演台に立ち、マイクを持って話している。左のスクリーンには、大きな文字で「cowsay、ご存知ですか？」と映っている](https://cdn-ak.f.st-hatena.com/images/fotolife/s/smarthr/20261216/20261216183801.jpg)

発表するmakenowjust（藤浪大弥）さん

[speakerdeck.com](https://speakerdeck.com/makenowjust/cowsay-forever-25b56dcb-8592-46b6-979c-4958ce7ca9eb)

## YAPC::Tokyo 2026オーガナイザーの方によるLT

最後は、YAPC::Tokyo 2026オーガナイザーの方によるLTです。ドラ係は、YAPC::Tokyo 2026のコアスタッフを務めた[にゃんこ](https://x.com/nyanco15)さんでした。

![オレンジ色のTシャツを着た人が、ひもでつるしたドラをばちで鳴らしている。奥のステージの演台には登壇者が立ち、スクリーンには「YAPCをYAPCたらしめるもの」と映っている](https://cdn-ak.f.st-hatena.com/images/fotolife/s/smarthr/20261216/20261216183808.jpg)

ドラ係のにゃんこさん

### 「YAPC::Tokyo 2026で生み落としたコンテンツたちの狙いと今後」（Pasta-Kさん）

次は、コンテンツを担当した[Pasta-K](https://x.com/pastak)さんによる「YAPC::Tokyo 2026で生み落としたコンテンツたちの狙いと今後」でした。

「踊り場」は、カンファレンスの廊下で交わす立ち話を、その場にいない人にも届けたいという発想から生まれた企画です。前年の福岡で空いていた部屋にトークの参加者を集め、マイクを客席に向けて感想を聞いたのが、観客も話に加わる今の形の始まりだそうです。最後に、別のイベント「Programmers' Fes」を2027年夏に京都で開く予定だと紹介しました。

客席にもマイクが回ってくる「踊り場」の話を聞いて、エンジニアのアドリブ力が試される場面で頼りになるのは、それまでに培ってきた自信なんだなと思いました。

![SmartHRのロゴが掲げられた青緑の壁の前で、紫の帽子をかぶった登壇者が演台に立ち、マイクを持って話している。左のスクリーンには、「YAPC::Tokyo 2026で生み落としたコンテンツたちの狙いと今後」というタイトルのスライドが映っている](https://cdn-ak.f.st-hatena.com/images/fotolife/s/smarthr/20261216/20261216183816.jpg)

発表するPasta-Kさん

[speakerdeck.com](https://speakerdeck.com/pastak/yapcjapan-smarthr)

### 「なにが YAPC を YAPC たらしめるのか」（karupaneruraさん）

最後は、YAPC::Tokyo 2026を主宰した[karupanerura](https://x.com/karupanerura)さんによる「なにが YAPC を YAPC たらしめるのか」でした。

karupaneruraさんは、YAPCのゲストや企画が毎回変わるのは、実行委員一人ひとりが思い描くYAPCの姿が違うからかもしれないと振り返りました。たとえば、原っぱで餃子を食べながら語り合うのも一つの形だといいます。作りたいものを好きな言語で自由に作る人たちが集まったからこそ、Perl以外の話も楽しめる場に育ったのではないかと話しました。

この話を聞いて、YAPC（Yet Another Perl Conference）って「Yet Another YAPC」の略でもあるんだなと思いました。

![SmartHRのロゴが掲げられた青緑の壁の前で、登壇者が演台に立ち、マイクを持って話している。左のスクリーンには、「なにがYAPCをYAPCたらしめるのか」というタイトルのスライドが映っている](https://cdn-ak.f.st-hatena.com/images/fotolife/s/smarthr/20261216/20261216183822.jpg)

発表するkarupaneruraさん

[speakerdeck.com](https://speakerdeck.com/karupanerura/nani-ga-yapc-o-yapc-tarashimeru-no-ka)

## 写真撮影

発表のあとに、登壇者と参加者で記念撮影をしました。

![SmartHRのロゴが掲げられた青い壁の前で、大勢の参加者と登壇者が3列ほどに並び、カメラに向かって笑顔でピースサインや親指を立てている。前列には、YAPC::Tokyo 2026のオレンジ色のTシャツを着た人が何人もいる](https://cdn-ak.f.st-hatena.com/images/fotolife/s/smarthr/20261216/20261216183829.jpg)

みんなで記念撮影

## 懇親会

懇親会は、司会のitojumさんの音頭による乾杯から始まりました。「懇親会でもYAPCの話など色々していきましょう」という呼びかけのとおり、会場のあちこちでYAPC::Tokyo 2026の思い出話に花が咲きました。最後は、YAPC::Tokyo 2026を主宰したkarupaneruraさんの締めの挨拶でお開きとなりました。

![会場の木の床の上で、3人が立って話している。左と中央の2人はYAPC::Tokyo 2026のオレンジ色のTシャツを着ていて、中央の人は缶を顔の横に掲げて笑っている。右の人は白いパーカーを着て、缶を手に持っている](https://cdn-ak.f.st-hatena.com/images/fotolife/s/smarthr/20261216/20261216183836.jpg)

懇親会で話す、左からにゃんこさん、karupaneruraさん、moznionさん

![SmartHRのロゴが掲げられた青緑の壁の前のステージで、YAPC::Tokyo 2026のオレンジ色のTシャツを着た人が、マイクと缶を持って話している。右のスクリーンには、「YAPC::Tokyo 2026 事後勉強会 “Glue”vy &amp; Patchworks!!!」と映っている](https://cdn-ak.f.st-hatena.com/images/fotolife/s/smarthr/20261216/20261216183843.jpg)

締めの挨拶をするkarupaneruraさん

## まとめ

最後となったYAPCを振り返りながら、熱意と楽しさに満ちたLTで盛り上がりました。ご登壇いただいたみなさま、素敵なLTをありがとうございました。参加してくださったみなさまとも、懇親会でたくさんお話しできてうれしかったです。

LTという文化を生んだPerl Mongerたちは、いい意味でクレイジーだなあと思いながら、moznionさんが歴代のLTから「草とPerl」を選んだかと思えば、karupaneruraさんからは、原っぱで餃子を食べながら語り合うのもYAPCの一つの形だという話を聞いていました。最後のYAPCを振り返る場で、これまでの思い出を語りながら、もうこの先の新しい形のYet Another YAPCの形を考えている姿に私もやる気をもらいました。(pandaman)

## We Are Hiring!

SmartHRでは一緒にSmartHRを作りあげていく仲間を募集中です！

少しでも興味を持っていただけたら、ぜひ採用サイトをご覧ください！

[recruit.smarthr.co.jp](https://recruit.smarthr.co.jp/engineer/)

撮影：natty、pandaman、inao