---
title: "YAPC::Tokyo 2026レポート —— 登壇に踊り場にランチセッション、“Glue”でつないだパッチワークな2.5日間"
source: "https://tech.smarthr.jp/entry/2026/12/10/161630"
publishedDate: "2026-12-10"
category: "design"
feedName: "SmartHR Tech Blog"
author: "smarthr_dev"
---

> **Note:** Full content could not be retrieved. [Read the original article](https://tech.smarthr.jp/entry/2026/12/10/161630)

SmartHRは、2026年11月27日（金）の前夜祭と、28日（土）、29日（日）に東京ビッグサイトで開催された「[YAPC::Tokyo 2026](https://yapcjapan.org/2026tokyo/)」に協賛しました。

SmartHRの協賛テーマは「“Glue”vy & Patchworks」でした。 これは、グルー言語と呼ばれるPerlのグルー（Glue）とノリのよさを表すグルーヴィー（Groovy）をかけ合わせ、それにYAPC::Tokyo 2026のテーマであるパッチワークと組み合わせたものです。

SmartHRからは17名のメンバーが現地参加し、そのうち3名が登壇し、2名が踊り場企画のオーナーを務め、ランチセッションでは6名が登壇しました。

この記事は、DevRel（Developer Relations）の[natty](https://x.com/natty_natty254)がお届けします。一部は、担当したydah、itojum、inao、osyoyu、nansekiがそれぞれレポートしています！

[yapcjapan.org](https://yapcjapan.org/2026tokyo/)

![東京ビッグサイトのホールのステージで、3人が椅子に座って対談している。左の男性がマイクを持って話し、中央に赤いアロハシャツの男性、右にジャケット姿の男性が座っている。左上のスクリーンには発言の字幕が映っている](https://cdn-ak.f.st-hatena.com/images/fotolife/s/smarthr/20261204/20261204164624.jpg)

本編1日目のオープニングは、moznionさんのファシリテーションによる、Matz（まつもとゆきひろ）さんとLarry Wallさんの対談でした

## 目次

-   [目次](#目次)
-   [前夜祭](#前夜祭)
-   [登壇](#登壇)
    -   [「今夜くらべてみました「Perl・Ruby・PHP」 〜 文法ファイルから見る構文の裏側 〜」（ydah）](#今夜くらべてみましたPerlRubyPHP--文法ファイルから見る構文の裏側-ydah)
    -   [「技術書典に初同人誌を出してみた報告会」（itojum）](#技術書典に初同人誌を出してみた報告会itojum)
    -   [「TMTOWTDI 駅伝 LT」1区「人生、TMTOWTDI」（natty）](#TMTOWTDI-駅伝-LT1区人生TMTOWTDInatty)
-   [踊り場](#踊り場)
    -   [「Perl Hackers Hub」（inao）](#Perl-Hackers-Hubinao)
    -   [「Parser蠱毒」（オーナー：ydah）](#Parser蠱毒オーナーydah)
-   [ランチセッション](#ランチセッション)
    -   [「SmartHR新卒エンジニアのあるある言いたい」（itojum）](#SmartHR新卒エンジニアのあるある言いたいitojum)
    -   [「個人サイトを作るタイプのオタクだった私が、コードを書くことを仕事にするまで」（yuriko）](#個人サイトを作るタイプのオタクだった私がコードを書くことを仕事にするまでyuriko)
    -   [「やっていき2026」（ydah）](#やっていき2026ydah)
    -   [「AI開発の認知負債返済のためのコードリーディング会の実践」（delhi09）](#AI開発の認知負債返済のためのコードリーディング会の実践delhi09)
    -   [「SmartHRのエンジニアのおもしろさ、その裏側」（pndcat）](#SmartHRのエンジニアのおもしろさその裏側pndcat)
    -   [「Scaling @ SmartHR」（osyoyu）](#Scaling--SmartHRosyoyu)
-   [当日スタッフ](#当日スタッフ)
    -   [踊り場、前夜祭・懇親会の誘導スタッフ（osyoyu）](#踊り場前夜祭懇親会の誘導スタッフosyoyu)
    -   [踊り場スタッフ（nanseki）](#踊り場スタッフnanseki)
-   [まとめ](#まとめ)
-   [YAPC::Tokyo 2026事後勉強会](#YAPCTokyo-2026事後勉強会)
-   [We Are Hiring!](#We-Are-Hiring)

## 前夜祭

前夜祭では、PerlやRaku、YAPCにまつわる4択クイズの企画「パールスター感謝祭」が開催されました。

クイズの問題は事前に一般から募集されていて、SmartHRの[ydah](https://github.com/ydah)と[inao](https://github.com/inao)が出した問題も採用されました。

ydahは問題を最多投稿していて、その中から次の2問が採用されました。

-   1999年の第1回YAPCで、カーネギーメロン大学（CMU）の学生を除く基本参加費はいくらだった？
    -   正解：60ドル
-   [Dan Kogai](https://github.com/dankogai)さんが[PyCon JP 2012の基調講演](https://www.dan.co.jp/~dankogai/pyconjp2012/python.html)で、Perlにたとえた『魔法少女まどか☆マギカ』のキャラクターは誰？
    -   正解：巴マミ

当日は、第1ピリオドで問題投稿数が多かった4名として前にも呼ばれ、ガヤ係として会場を盛り上げていました。 本人いわく、楽しくビールを飲んでいたこともあって、作問数が多くても、いざとなると何も答えられなかったそうです。

![前夜祭の会場。左手前の演台で、オレンジ色のTシャツを着た2人がマイクを持って司会をしている。正面のスクリーンには「パールスター感謝祭 YAPC::Tokyo 2026」と表示され、奥には前に呼ばれた参加者が横一列に並んでいる](https://cdn-ak.f.st-hatena.com/images/fotolife/s/smarthr/20261204/20261204164631.jpg)

前夜祭「パールスター感謝祭」。ydahも前に呼ばれました

inaoは問題を2つ投稿していて、そのうちの1問が採用されました。 投稿した2問はいずれもPerl Mongerが芝生で談笑している写真で、それがいつのYAPCかというものでした。投稿した写真はYAPC::Asia Tokyo 2010と2011のもので、このうち2011の写真が採用されていました。回答の選択肢はいずれも2010〜2013の4択にしていて、芝生があったのは東京工業大学大岡山キャンパスが会場のときだったので、それがわかれば、2択にまでは絞れる問題でした。

![クイズの正解発表の画面。「第2ピリオド 第4問」として、芝生に座って談笑する人たちの写真に「いつのYAPCでしょう？」という問題が添えられている。選択肢は「1 YAPC::Asia Tokyo 2010 49人」「2 YAPC::Asia Tokyo 2011 60人」「3 YAPC::Asia Tokyo 2012 39人」「4 YAPC::Asia Tokyo 2013 26人」で、2011に「正解」の印が付いている](https://cdn-ak.f.st-hatena.com/images/fotolife/s/smarthr/20261210/20261210120159.jpg)

inaoが投稿して採用された問題。正解は②のYAPC::Asia Tokyo 2011でした

また、ydahとinaoは、回答の選択肢にもなっていました。

![クイズの正解発表の画面。「第3ピリオド 第3問 YAPC::Hokkaidoの大雪を問題として投稿しなかったのは？」という問題に、「1 inao 47人」「2 papix 40人」「3 onk 38人」「4 ydah 41人」と回答した人数が並び、inaoに「正解」の印が付いている](https://cdn-ak.f.st-hatena.com/images/fotolife/s/smarthr/20261210/20261210120210.jpg)

inaoとydahが選択肢に登場した問題も。正解は①のinaoでした

## 登壇

SmartHRからは、セッションで1名、LTで2名が登壇しました。

ここからは、登壇したメンバーが、それぞれ自分の発表を紹介します。

### 「[今夜くらべてみました「Perl・Ruby・PHP」 〜 文法ファイルから見る構文の裏側 〜](https://fortee.jp/yapc-tokyo-2026/proposal/e4019609-0a73-4809-9403-0dd5f99b4834)」（ydah）

こんにちは。プロダクト基盤開発本部でプロダクトエンジニアをしているydahです。

今回は「今夜くらべてみました「Perl・Ruby・PHP」 〜 文法ファイルから見る構文の裏側 〜」というタイトルで発表しました。

普段は、Rubyの構文解析器の改善や、Rubyが使っているパーサージェネレーターの[Lrama](https://github.com/ruby/lrama)の開発をしています。 この発表では、Perl、Ruby、PHPの3つの言語の文法ファイルを並べて、構文の裏側をくらべてみました。 並べてみると、ソースの字面だけでは決めきれない曖昧なところを、誰が、いつ片付けるのかが言語ごとに違っていました。 資料を作りながら、すごく面白くてついつい夢中になってしまいました。

さまざまな方から「面白かった！」と感想をいただけて、本当にうれしかったです。

スライドはこちらです。

[speakerdeck.com](https://speakerdeck.com/ydah/tonight-we-compare-perl-ruby-and-php)

![演台で話すydah。右のスクリーンには「今夜くらべてみました「Perl・Ruby・PHP」 文法ファイルから見る構文の裏側 Yudai Takada（@ydah）」というタイトルスライドが映っている](https://cdn-ak.f.st-hatena.com/images/fotolife/s/smarthr/20261204/20261204164646.jpg)

登壇するydah

![会場の後方から見た発表の様子。長机の席がほぼ埋まり、正面のスクリーンには「パーサーの話を40分します」と映っている](https://cdn-ak.f.st-hatena.com/images/fotolife/s/smarthr/20261204/20261204164654.jpg)

ydahのセッションは大盛況でした

### 「技術書典に初同人誌を出してみた報告会」（itojum）

こんにちは！ プロダクト基盤開発本部でプロダクトエンジニアをしている[itojum](https://x.com/itojum1230)です。

私はLightning Talksで「技術書典に初同人誌を出してみた報告会」というタイトルで発表しました。

経緯をお伝えすると、[即席LTワークショップ](https://fortee.jp/yapc-tokyo-2026/proposal/b7c6c592-c3c9-478a-b178-d235510cf369)に参加して、「ベスト即席LT賞」をいただきました。ベスト即席LT賞の特典としてLightning Talksのトップバッターとして発表できるというものがあり、登壇することになりました。

LTの内容は、私が初めて技術同人誌を執筆し、技術書典に出したという話でした。Bookathonで技術同人誌を執筆し、準備を行い、技術書典に出すまでとその学びをお話ししました。Bookathonが気になった方は、[こちらの記事](https://tech.smarthr.jp/entry/2026/08/10/110305)もぜひどうぞ。

[speakerdeck.com](https://speakerdeck.com/itojum/gijutsusho-ten-ni-hatsudoujinshi-o-dashi-te-mita-houkokukai-1)

![ホールのステージの演台で話すitojum。左の大型スクリーンには「技術書典に初同人誌を出してみた報告会 いとじゅん」と映っている](https://cdn-ak.f.st-hatena.com/images/fotolife/s/smarthr/20261204/20261204164724.jpg)

即席LTワークショップでベスト即席LT賞を受賞し、Lightning Talksのトップバッターとして登壇したitojum

### 「TMTOWTDI 駅伝 LT」1区「人生、TMTOWTDI」（natty）

ここからnattyに戻ります。

「TMTOWTDI 駅伝 LT」は、Perlのモットーである「TMTOWTDI（There's More Than One Way To Do It、やり方はひとつじゃない）」をテーマに、8人の走者（登壇者）がLTで襷（たすき）をつないでいく企画です。私はその1区を担当し、「人生、TMTOWTDI」というタイトルで、エンジニアからDevRelになった話をしました。

私は、よく「どういう流れでエンジニアからDevRelになったんですか？」と聞かれます。今回はその答えと、DevRelの道を選ぶにあたって遭遇した葛藤を発表しました。

私は法人営業からエンジニアになり、チームや組織のマネジメントにも関わってきました。そのうち採用支援や技術広報も担うようになって、やりがいを感じる一方で「とにかく時間が足りない！」という状態になってしまいました。業務の棚卸しを上長に相談したところ、返ってきたのが「DevRel専任になるのはどう？」という提案でした。

きっかけは組織に必要とされたことでしたが、その道を選ぶと決めたのは自分自身です。正直、エンジニアへの未練もありましたし、この選択が正解だったかは今もわかりません。それでも、選んだ道でどう動くかを大切にしたい。そんな気持ちを込めて「人生、TMTOWTDI」というタイトルにしました。

1区ということで、スタートダッシュを決めるつもりで話しました。 2区は、DevRelからエンジニアになったkwappaさん。ちょうど逆向きのキャリアの方に襷をつなげたのも、うれしかったです！

[speakerdeck.com](https://speakerdeck.com/natty_natty254/20261128-yapc-tokyo2026-tmtowtdi-lt)

![ホールの客席の後方から見たステージ。大型スクリーンには「人生、TMTOWTDI エンジニアからDevRelへ、私が選んだ道 natty（Chinami Miyashita）」というスライドが映り、右の演台でnattyが話している](https://cdn-ak.f.st-hatena.com/images/fotolife/s/smarthr/20261204/20261204164732.jpg)

TMTOWTDI 駅伝 LTの1区で登壇するnatty

![ステージの演台のまわりに8人が並んでいる。左端の人は両手を挙げ、右端の人は拍手している](https://cdn-ak.f.st-hatena.com/images/fotolife/s/smarthr/20261204/20261204164739.jpg)

走者（登壇者）のみなさん。8区まで、無事に襷をつなぎました

## 踊り場

踊り場は、オーナーが掲げたテーマのもとに参加者が集まり、自由に語り合う企画です。SmartHRからは、inaoとydahの2名がオーナーを務めました。

それぞれの企画の趣旨は、開催前に公開した次の記事で紹介しています。

[tech.smarthr.jp](https://tech.smarthr.jp/entry/2026/11/24/160000)

ここからは、オーナーの2人が、それぞれの踊り場を紹介します。

### 「Perl Hackers Hub」（inao）

こんにちは、inaoです。

本編1日目の11月28日（土）に開催した「Perl Hackers Hub」は、生まれて初めて出した[プロポーザル](https://fortee.jp/yapc-tokyo-2026/proposal/faa00626-eac7-4549-bfc6-8077507d552c)を、踊り場企画として採用していただいたものです。

当初の企画意図としては「Perlハッカーたちに次々とマイクをパスし、リレー形式でYAPCやPerlコミュニティの思い出、エピソード、感謝を語っていただきます」というものだったのですが、結果的には、名前の由来となった「[WEB+DB PRESS](https://gihyo.jp/magazine/wdpress)」の連載「[Perl Hackers Hub](https://gihyo.jp/list/group/Perl-Hackers-Hub)」のご執筆陣によるリレートークとなりました。

ホストは、監修者だった[lestrrat](https://x.com/lestrrat)さん、[Yappo](https://x.com/Yappo)さん、[songmu](https://x.com/songmu)さん、[papix](https://x.com/__papix__)さんと、担当編集者だったinaoが務めました。lestrratさんは[キーノート](https://fortee.jp/yapc-tokyo-2026/proposal/be20e703-ab4b-42a4-9065-b8b17e4dcdf3)、Yappoさんは[トーク](https://fortee.jp/yapc-tokyo-2026/proposal/71ae6e0f-377e-4a64-8675-f980ccedb326)、songmuさんは[LT](https://fortee.jp/yapc-tokyo-2026/proposal/1561d4bf-2e10-4b86-855e-1ed526a7809d)のスピーカーでもあります。

これらのホスト陣に、会場にいらっしゃってくださったたくさんの連載ご執筆者を交え、同窓会的に楽しくお話しさせていただきました。

いらっしゃってくださった方々、本当にありがとうございました。

![会議室の長机に5人が集まって写っている。前の列には、ノートPCを前に座った3人がいて、左から紺のパーカーの人、金髪で青いTシャツの人、オレンジ色のTシャツの人。後ろの列には、親指を立てた2人が立っている](https://cdn-ak.f.st-hatena.com/images/fotolife/s/smarthr/20261210/20261210122535.jpg)

ホストを務めた連載「Perl Hackers Hub」の監修陣とinaoで開始前にパシャリ

![会議室の左手前の演台で、紺のパーカーの人がマイクに向かって話している。後ろのスクリーンには「Perl Hackers Hub」と、各回のテーマと著者の一覧が映っている。右奥の長机には、ノートPCを前にしたホストたちが並んで座り、話を聞いて笑っている](https://cdn-ak.f.st-hatena.com/images/fotolife/s/smarthr/20261210/20261210122550.jpg)

踊り場「Perl Hackers Hub」の様子

![会議室で、20人ほどが前列はしゃがみ、後列は立って記念撮影をしている。親指を立てたり、ピースをしたりしている人もいる](https://cdn-ak.f.st-hatena.com/images/fotolife/s/smarthr/20261210/20261210122559.jpg)

終了後に、連載「Perl Hackers Hub」の著者さんとinaoで記念撮影。20名以上そろってすごい！

### 「Parser蠱毒」（オーナー：ydah）

ふたたびydahです。踊り場企画のオーナーとして、本編2日目の11月29日（日）に「Parser蠱毒」も開催しました！

Parser蠱毒は、言語を問わず、パーサーや字句解析器、文法ファイルに興味がある人が集まる場です。 確か、Kaigi on RailsのDay0にPasta-Kさんとビールを飲む機会があって、その場で出た企画だったと記憶しています。

Rubyには最近、なぜか構文解析器に情熱を持った方が集まるという不思議（？）な状況があります。 いつもはRubyKaigiなどのカンファレンスの廊下や飲み会で盛り上がっている話を、YAPCの踊り場に持ち込んでみました。

パネリストは、金子さん（[@yui-knk](https://github.com/yui-knk)）と藤浪さん（[@makenowjust](https://github.com/makenowjust)）に事前にお願いしていました。

当日は、本当に人が集まるのだろうかと少し不安でした。 蓋を開けてみると、たくさんの方が参加してくださって、とても盛り上がりました。 1時間の枠のあいだ、ずっとパーサーの話をしていて、私も楽しく聞いていました。 厳密に言うと、途中でなぜかUnicodeの話に脱線したりもしていましたね。

楽しんでいただけたようで、本当に良かったです。

![踊り場の会場。左の演台にマイクを持ったydahが立ち、右の長机に2人のパネリストが座っている。中央のスクリーンには、Bison、Yacc、PEG、LL(1)、再帰下降パーサーの名前が付いた人影が壺の中でひしめく「パーサー蠱毒」のイラストが映っている](https://cdn-ak.f.st-hatena.com/images/fotolife/s/smarthr/20261204/20261204164702.jpg)

踊り場「Parser蠱毒」。モデレーターのydahと、パネリストの金子さん、藤浪さん

## ランチセッション

SmartHRは、本編2日目の11月29日（日）のお昼に、ランチセッション「“Glue”vy & Patchworks!!!」を開催しました。

![ランチセッションのアイキャッチ。破れた紙を重ねたコラージュ風のデザインで、中央に「SmartHR」「Lunch Session」、下に「“Glue”vy &amp; Patchworks!!!」の文字がある。左右にはスピーカーやスポットライト、マイクの白黒の切り抜きが配置されている](https://cdn-ak.f.st-hatena.com/images/fotolife/s/smarthr/20261210/20261210150913.png)

![ランチセッションの会場。左のスクリーンに「SmartHR Lunch Session “Glue”vy &amp; Patchworks!!!」と映り、右の演台にydahが立ち、スクリーンの横の椅子にinaoが座っている](https://cdn-ak.f.st-hatena.com/images/fotolife/s/smarthr/20261204/20261204164747.jpg)

ランチセッションのスタート。ファシリテーターのydahと、ドラを鳴らす役のinao

![満席の会場を後方から見た様子。多くの参加者が手を挙げている](https://cdn-ak.f.st-hatena.com/images/fotolife/s/smarthr/20261210/20261210144419.jpg)

「SmartHRを使っている人！」の問いかけに、たくさんの方が手を挙げてくださいました

ここからは、nattyが6本のLTを登壇順に紹介します。

### 「SmartHR新卒エンジニアのあるある言いたい」（itojum）

1人目はitojumの「SmartHR新卒エンジニアのあるある言いたい」です。SmartHRに新卒で入社したエンジニアならではの「あるある」を紹介しました。

[speakerdeck.com](https://speakerdeck.com/itojum/smarthr-shinsotsu-aru-aru-yapc-tokyo-2026)

![演台で話すitojum。スクリーンには「SmartHR新卒エンジニアのあるある言いたい」というタイトルスライドが映っている](https://cdn-ak.f.st-hatena.com/images/fotolife/s/smarthr/20261204/20261204164801.jpg)

登壇するitojum

### 「個人サイトを作るタイプのオタクだった私が、コードを書くことを仕事にするまで」（yuriko）

2人目は[yuriko](https://x.com/yuriko12111)の「個人サイトを作るタイプのオタクだった私が、コードを書くことを仕事にするまで」です。2000年代に個人サイトを作るなかでHTMLやCSS、PerlのCGIに触れたことがプログラミングの入り口になったことを振り返り、当時のCGIで動いていた「Web拍手」を作り直して、会場からたくさんの拍手を集めました。

[speakerdeck.com](https://speakerdeck.com/yuriko1211/my-website-got-me-into-smarthr)

![演台で話すyuriko。スクリーンには「個人サイトを作るタイプのオタクだった私が、コードを書くことを仕事にするまで」というタイトルスライドが映り、横の椅子にドラを持ったinaoが座っている](https://cdn-ak.f.st-hatena.com/images/fotolife/s/smarthr/20261204/20261204164809.jpg)

登壇するyuriko

### 「やっていき2026」（ydah）

3人目はydahの「やっていき2026」です。SmartHRでOSSに取り組む「OSSやっていき」の活動を紹介しました。

![演台で話すydah。スクリーンには「やっていき2026」というタイトルスライドが映っている](https://cdn-ak.f.st-hatena.com/images/fotolife/s/smarthr/20261204/20261204164816.jpg)

登壇するydah

### 「AI開発の認知負債返済のためのコードリーディング会の実践」（delhi09）

4人目は[delhi09](https://github.com/delhi09)の「AI開発の認知負債返済のためのコードリーディング会の実践」です。AIが書いたコードは全体像をつかみにくいという課題に対して、チームで毎週続けているコードリーディング会を紹介しました。準備やファシリテーションの一部をAIに任せることで負担を減らし、これまでに10回以上開催しています。

[speakerdeck.com](https://speakerdeck.com/delhi09/code-reading-sessions-to-repay-ai-cognitive-debt)

![演台で話すdelhi09。スクリーンには「AI開発の認知負債返済のためのコードリーディング会の実践 AIをフル活用して持続可能な会へ」というタイトルスライドが映っている](https://cdn-ak.f.st-hatena.com/images/fotolife/s/smarthr/20261204/20261204164823.jpg)

登壇するdelhi09

### 「SmartHRのエンジニアのおもしろさ、その裏側」（pndcat）

5人目は[pndcat](https://x.com/pndcat)の「SmartHRのエンジニアのおもしろさ、その裏側」です。労務領域のプロダクトエンジニアから開発者の生産性を支えるチームに移った経緯とあわせて、勉強会の開催や登壇への支援など、SmartHRでエンジニアとして働くおもしろさを紹介しました。

[speakerdeck.com](https://speakerdeck.com/pndcat/what-makes-engineering-at-smarthr-fun)

![演台で話すpndcat。スクリーンには「SmartHRのエンジニアのおもしろさ、その裏側」というタイトルスライドが映っている](https://cdn-ak.f.st-hatena.com/images/fotolife/s/smarthr/20261204/20261204164831.jpg)

登壇するpndcat

### 「Scaling @ SmartHR」（osyoyu）

最後は、[osyoyu](https://x.com/osyoyu)の「Scaling @ SmartHR」です。SmartHRにおける「Scaling」について話しました。

![演台で話すosyoyu。スクリーンには「Scaling @ SmartHR」というタイトルスライドが映っている](https://cdn-ak.f.st-hatena.com/images/fotolife/s/smarthr/20261204/20261204164838.jpg)

「Scaling @ SmartHR」で登壇するosyoyu

![「SmartHR Lunch Session」と映ったスクリーンの前で、8人がポーズをとって記念撮影をしている。右端の人はドラを持っている](https://cdn-ak.f.st-hatena.com/images/fotolife/s/smarthr/20261204/20261204164845.jpg)

ランチセッションのみなさん、お疲れさまでした！

## 当日スタッフ

SmartHRからは、osyoyuとnansekiの2名がYAPC::Tokyo 2026の当日スタッフを務めました。

ここからは、2人がそれぞれの担当を紹介します。

### 踊り場、前夜祭・懇親会の誘導スタッフ（osyoyu）

こんにちは、osyoyuです。今回は当日スタッフとして参加していました。

基本的には踊り場を担当しつつ、前夜祭や懇親会のタイミングで誘導する係もしていました。

初めて参加した「YAPC」と名のつくイベントは、YAPC::Asia Tokyo 2015でした。あのときはテックカンファレンスの右も左もわからず、東京ビッグサイトの会議棟を果てしなく広く感じたものでした。11年経って、微力ながらYAPCを作るお手伝いをできたことをうれしく思います。今回はサイズなりに感じられ…… いや、やっぱりエスカレーターは長かったですね。

### 踊り場スタッフ（nanseki）

人事部でエンジニア採用と採用広報をしている[nanseki](https://x.com/nanseki_o)です。YAPCへの参加は、YAPC::Hiroshima 2024以来、2年ぶり2回目でした。広島では自社ブースに張り付きでしたが、今回は当日スタッフとして主に「踊り場」を担当しました。

当日は、参加者のみなさんをなるべく前方の席にご案内したり、マイクを適宜まわしたりしながら、ほとんどイチ参加者として楽しませていただきました。

踊り場は、気軽に立ち寄れるひらかれた雰囲気でありながら、特定の関心を煮詰めた話が聞ける空間です。さまざまなカンファレンスのオーガナイザーや編集者、著者、デザイナーの方々から想いや裏話を直接聞けて、「歴史（もしくはこれから歴史になること）を聞いている……！」という興奮がありました。「即席LTワークショップ」では、既出の通り、itojumの即席LTがベスト即席LT賞に輝くなど、熱い展開もありました。

私自身、コミュニティや周囲のエンジニアからいろんなことを学び、今があり、感謝があり、憧れがあり、お返しをしたい気持ちがあります。最後のYAPCに微力ながら関われたことは、とてもうれしかったです。

![ホールのステージに、オレンジ色のスタッフTシャツを着た数十人が集まって記念撮影をしている。後ろの大型スクリーンには「Staff」の文字と、スタッフのアイコンが並んでいる](https://cdn-ak.f.st-hatena.com/images/fotolife/s/smarthr/20261204/20261204164853.jpg)

YAPC::Tokyo 2026のコアスタッフと当日スタッフのみなさん。osyoyu、nansekiもお疲れさまでした！

## まとめ

今回のYAPC::Tokyo 2026では、セッションに加えて、Lightning Talks、TMTOWTDI 駅伝 LT、踊り場、そしてランチセッションと、いろいろな枠でSmartHRのメンバーが登壇しました。前夜祭のクイズにまでメンバーの名前が選択肢として登場したのには、思わず笑ってしまいました。

本編1日目のオープニングではMatzさんとLarry Wallさんが対談し、踊り場ではRubyのパーサーの話で盛り上がるなど、PerlとRubyのコミュニティが交わる場面もたくさんありました。言語の垣根を越えて、まさに「Glue」なつながりが生まれた2.5日間だったと思います。

スタッフのみなさん、協賛企業のみなさん、登壇者のみなさん、参加者のみなさん、本当にありがとうございました！ またどこかでお会いしましょう！

![YAPC::Tokyo 2026のロゴとスポンサーのロゴが並んだパネルの前で、17人が3列になり、ピースや親指を立てるポーズをとっている](https://cdn-ak.f.st-hatena.com/images/fotolife/s/smarthr/20261204/20261204164902.jpg)

最後は、現地に参加したSmartHRのメンバーで集合写真。2.5日間、お疲れさまでした！

## YAPC::Tokyo 2026事後勉強会

SmartHRは、本日12月10日（木）19時から、東京・六本木のSmartHR Spaceにて「YAPC::Tokyo 2026事後勉強会 —— “Glue”vy & Patchworks!!!」を開催します。

![事後勉強会のアイキャッチ。紺色の背景に、ネオンサインのような文字で「YAPC::Tokyo 2026 事後勉強会」「“Glue”vy &amp; Patchworks!!!」と書かれている。上部に「SmartHR」のロゴ、下部に「12.10（木）19:00〜 住友不動産六本木グランドタワー8階」とあり、左にカセットテープ、右にマイクを持つ手の切り抜きが配置されている](https://cdn-ak.f.st-hatena.com/images/fotolife/s/smarthr/20261210/20261210150921.png)

[smarthr.connpass.com](https://smarthr.connpass.com/event/412070/)

## We Are Hiring!

SmartHRでは、一緒に働く仲間を募集中です！

YAPC::Tokyo 2026では、登壇に踊り場、ランチセッション、当日スタッフと、SmartHRのメンバーがそれぞれのやり方でイベントを盛り上げました。 こうした技術コミュニティのイベントを、一緒に盛り上げていく仲間を待っています。少しでも興味を持っていただけたら、ぜひ採用サイトをご覧ください！

[recruit.smarthr.co.jp](https://recruit.smarthr.co.jp/engineer/)