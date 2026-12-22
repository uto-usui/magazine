---
title: "RubyKaigi Effectで作ったもの41選 —— Ruby 4.1リリース記念！"
source: "https://tech.smarthr.jp/entry/2026/12/22/110249"
publishedDate: "2026-12-22"
category: "design"
feedName: "SmartHR Tech Blog"
author: "smarthr_dev"
fetchedBy: "playwright"
---

![赤い宝石のマークに挟まれた「Ruby 4.1リリース記念企画」の下に「RubyKaigi Effectで作ったもの41選」「Ruby 4.1リリース記念！」と書かれている](https://cdn-ak.f.st-hatena.com/images/fotolife/s/smarthr/20261222/20261222100537.png)

Ruby 4.1リリース記念企画の2日目

こんにちは！ SmartHRで労務基本機能を開発しているフロントエンドエンジニアの[NGT（ながた）](https://x.com/pyayy)です。

RubyKaigiに参加すると、Rubyで何かを作りたくなりませんか？ 私はなります。なりました。

私の場合、初参加の[RubyKaigi 2025](https://rubykaigi.org/2025/)で受けた刺激が今も続いています。ゲームを作り、ゲーム機を作り、気付けばゲームを作るための開発環境まで作っていました。これが私の「RubyKaigi Effect」です。

SmartHRでは、Ruby 4.1のリリースを記念して、12月21日から25日までの5日間、プロダクトエンジニアが毎日1本ずつRubyにまつわる記事をお届けしています。初日は、udzuraさんの「[SpinelはRustぐらい速い？ —— Rubyは可能性にあふれている](https://tech.smarthr.jp/entry/2026/12/21/155836)」でした。

2日目の今日は、Ruby 4.1にちなんで、私が作ったものを41個紹介します！ 作った時期ごとに振り返ってみましょう。 試作機や移植版も含め、ゲームは1本、機械は1台、アプリやサービスは1つずつ数えています。

## 目次[](#目次)

-   [目次](#目次)
-   [RubyKaigi 2025のあとに作ったもの](#RubyKaigi-2025のあとに作ったもの)
    -   [1\. NGT2 —— 自作の携帯ゲーム機](#1-NGT2--自作の携帯ゲーム機)
    -   [2\. JINJI ROUMU SURVIVOR —— 初めてRubyで作ったゲーム](#2-JINJI-ROUMU-SURVIVOR--初めてRubyで作ったゲーム)
    -   [3\. お絵描きマシーン](#3-お絵描きマシーン)
    -   [4\. 応援歌演奏マシーン](#4-応援歌演奏マシーン)
-   [RubyKaigi 2026に向けて作ったもの](#RubyKaigi-2026に向けて作ったもの)
    -   [5\. IKATSURUBY —— 2人で対戦するイカ釣りゲーム](#5-IKATSURUBY--2人で対戦するイカ釣りゲーム)
    -   [6〜7. 試作コントローラー2台](#67-試作コントローラー2台)
    -   [8〜11. 本番用コントローラー4台](#811-本番用コントローラー4台)
    -   [12\. アクキーカウンター](#12-アクキーカウンター)
    -   [13\. ユニバーサル基板配線アプリ](#13-ユニバーサル基板配線アプリ)
-   [RubyKaigi 2026のあとに作ったもの](#RubyKaigi-2026のあとに作ったもの)
    -   [14\. UzumibiとFunicularで作ったブログ](#14-UzumibiとFunicularで作ったブログ)
    -   [15\. NGT2用OS](#15-NGT2用OS)
    -   [16〜20. NGT2用Ruby 2Dゲーム](#1620-NGT2用Ruby-2Dゲーム)
    -   [21\. 天気予報ダッシュボード](#21-天気予報ダッシュボード)
    -   [22\. 天気予報ダッシュボードのミニ版](#22-天気予報ダッシュボードのミニ版)
    -   [23\. PicoRubitto —— PicoRuby用のゲーム開発プラットフォーム](#23-PicoRubitto--PicoRuby用のゲーム開発プラットフォーム)
-   [PicoRubyKaigiまでに作ったゲーム機と開発環境、ゲーム5本](#PicoRubyKaigiまでに作ったゲーム機と開発環境ゲーム5本)
    -   [24\. NGT3の試作1号機](#24-NGT3の試作1号機)
    -   [25\. NGT3の試作2号機](#25-NGT3の試作2号機)
    -   [26\. NGT3 —— 単三電池2本で動く携帯ゲーム機](#26-NGT3--単三電池2本で動く携帯ゲーム機)
    -   [27\. PicoRubitto Studio —— ブラウザでゲームを作れる開発環境](#27-PicoRubitto-Studio--ブラウザでゲームを作れる開発環境)
    -   [28〜32. PicoRubittoで作ったゲーム](#2832-PicoRubittoで作ったゲーム)
-   [最近作っているもの](#最近作っているもの)
    -   [33〜38. PicoRubittoでさらに作ったゲーム](#3338-PicoRubittoでさらに作ったゲーム)
    -   [39\. NGT4の試作機](#39-NGT4の試作機)
    -   [40\. 開発中の携帯ゲーム機NGT4](#40-開発中の携帯ゲーム機NGT4)
-   [作ったものを持っていくと、次のRubyKaigiがもっと楽しい](#作ったものを持っていくと次のRubyKaigiがもっと楽しい)
-   [41\. 4.1秒チャレンジ](#41-41秒チャレンジ)
-   [We Are Hiring!](#We-Are-Hiring)

## RubyKaigi 2025のあとに作ったもの[](#RubyKaigi-2025のあとに作ったもの)

私がプログラミングを始めたきっかけは、ゲームを作りたいと思ったことでした。RubyKaigi 2025でRubyを使ったものづくりを楽しむ人たちに出会い、Rubyでゲームを作ってみることにしました。せっかくなので、ゲーム機も。

### 1\. NGT2 —— 自作の携帯ゲーム機[](#1-NGT2--自作の携帯ゲーム機)

NGT2は、小型コンピューターのRaspberry Pi Zero 2 Wを使った自作の携帯ゲーム機です。ディスプレイ、スティック、ボタン、バッテリーを組み合わせ、3Dプリンターで作った筐体に収めました。

![中央にディスプレイ、左側にスティック、右側に3つのボタンがある青い自作ゲーム機](https://cdn-ak.f.st-hatena.com/images/fotolife/s/smarthr/20250917/20250917154232.png)

Ruby製のゲームを搭載した自作ゲーム機「NGT2」

筐体の設計や、次に紹介するゲームの開発については、以前このテックブログに書きました。

[tech.smarthr.jp](https://tech.smarthr.jp/entry/2025/09/17/154224)

### 2\. JINJI ROUMU SURVIVOR —— 初めてRubyで作ったゲーム[](#2-JINJI-ROUMU-SURVIVOR--初めてRubyで作ったゲーム)

「JINJI ROUMU SURVIVOR」は、私が初めてRubyで作ったゲームで、NGT2で遊べます。SmartHRのプロダクトにちなんで、青いヤギが書類のおばけを倒していくゲームにしました。開発には、2Dゲーム用のライブラリ[Ruby 2D](https://www.ruby2d.com/)を使いました。

![青いヤギの周りに白い書類のおばけが集まり、画面上部に体力とレベル、経過時間が表示されている](https://cdn-ak.f.st-hatena.com/images/fotolife/s/smarthr/20261218/20261218102728.jpg)

初めてRubyで作ったゲーム「JINJI ROUMU SURVIVOR」

### 3\. お絵描きマシーン[](#3-お絵描きマシーン)

お絵描きマシーンでは、画面をペンでタッチしたところに白い点が描かれます。開発に使ったのは、マイコン向けのRuby実装である[PicoRuby](https://picoruby.org/)です。マイコンは、コンピューターの機能を備えた電子部品です。

![水色の画面に白い線でSmartHRのロゴと文字を描き、ペン先で最後の文字をなぞっている](https://cdn-ak.f.st-hatena.com/images/fotolife/s/smarthr/20261218/20261218102736.jpg)

お絵描きマシーンでSmartHRのロゴに挑戦

メモリ不足と戦いながら、なんとか動くようになりました。ところが、いざペンでSmartHRのロゴを描いてみると、これも難しい！

### 4\. 応援歌演奏マシーン[](#4-応援歌演奏マシーン)

PicoRubyで、好きなプロ野球球団の応援歌を演奏するマシーンも作りました。電池で動き、4つのブザーで4和音を奏でます。

![透明なケースの中に電池ボックスと青い基板が収まり、基板の端に丸いブザーが4つ並んでいる](https://cdn-ak.f.st-hatena.com/images/fotolife/s/smarthr/20261218/20261218102744.jpg)

電池で動く、4和音の応援歌演奏マシーン

社内のライトニングトーク（LT）大会では、実際にこのマシーンで応援歌を演奏しました。当日の様子は次のレポートで紹介しています。

[tech.smarthr.jp](https://tech.smarthr.jp/entry/lt16)

## RubyKaigi 2026に向けて作ったもの[](#RubyKaigi-2026に向けて作ったもの)

私はSmartHRが協賛した[RubyKaigi 2026](https://rubykaigi.org/2026/)に向けて、来場者に遊んでもらうゲームと、会場で使う道具を作りました。2025年は会場で刺激を受ける側でしたが、今度は自分で作ったものを持って参加することになりました。

### 5\. IKATSURUBY —— 2人で対戦するイカ釣りゲーム[](#5-IKATSURUBY--2人で対戦するイカ釣りゲーム)

「IKATSURUBY」は、函館開催のRubyKaigi 2026に向けて作ったイカ釣りゲームです。 ゲーム本体は、軽量なRuby実装のmrubyを使ったゲームエンジン[Taylor](https://github.com/HellRok/Taylor)で作りました。グラフィックはデザイナーのkozoさんに作ってもらいました。

![海を背景にIKATSURUBYのロゴやたくさんのイカ、釣りざおを持ったキツネと人間のキャラクターが描かれたタイトル画面](https://cdn-ak.f.st-hatena.com/images/fotolife/s/smarthr/20260416/20260416171412.png)

イカ釣りゲーム「IKATSURUBY」

「IKATSURUBY」は2人で対戦します。船を左右に動かし、釣り針を沈めたり巻き上げたりして、制限時間内の得点を競います。まとめてイカを釣ると高得点ですが、カニにぶつかると、せっかく釣ったイカが消えてしまいます。

RubyKaigi 2026では、[たまり場「五稜郭」のSmartHR郭](https://tech.smarthr.jp/entry/thank_you_hakodate)で延べ970人に遊んでもらいました。最終日には[IKATSURUBY Championship 2026](https://tech.smarthr.jp/entry/thank_you_hakodate#IKATSURUBY-Championship-2026)という大会まで！

まさか自分が作ったゲームで大会を開く日が来るとは、夢にも思いませんでした。参加してくださった皆さん、遊んでくださった皆さんに大感謝です。

### 6〜7. 試作コントローラー2台[](#67-試作コントローラー2台)

「IKATSURUBY」専用のコントローラーを2台試作しました。コントローラーには、PicoRubyでキーの動作を設定できるキーボード向けの[PRK Firmware](https://github.com/picoruby/prk_firmware)を利用しました。

RubyKaigi 2026に先立って開いた「IKATSURUBYゲームバトル」の社内お披露目大会で、この2台を使ってもらいました。

![青灰色の細長いコントローラーが2台。どちらも左に十字キー、右に丸いボタンが2つあり、上部からケーブルが伸びている](https://cdn-ak.f.st-hatena.com/images/fotolife/s/smarthr/20261218/20261218102751.jpg)

社内お披露目大会で使った試作コントローラー

ところが、この社内お披露目大会の最中に、見事に（？）コントローラーが1台動かなくなりました。直前に急いではんだ付けしたので、接触不良だったのかもしれません。そこで、残った1台を使って1人ずつの得点勝負に切り替えました。当日の様子は、[社内お披露目大会のレポート](https://tech.smarthr.jp/entry/2026/04/17/173335#%E3%81%BE%E3%81%95%E3%81%8B%E3%81%AE%E3%83%88%E3%83%A9%E3%83%96%E3%83%AB%E7%99%BA%E7%94%9F)で紹介しています。

### 8〜11. 本番用コントローラー4台[](#811-本番用コントローラー4台)

RubyKaigi本番ではトラブルを起こすまいと、スペアを含めてコントローラーを4台作りました。

![ミントグリーンのコントローラーが4台。各台に白い十字キーが1つと丸いボタンが2つあり、左右のグリップが手前に張り出している](https://cdn-ak.f.st-hatena.com/images/fotolife/s/smarthr/20261218/20261218102759.jpg)

RubyKaigi 2026に持っていった本番用の4台

本番用のコントローラーは、はんだ付けした箇所を念入りに確認しました。そのかいあって、本番では一度も不具合が起きませんでした。よかったです。

また、両手で握りやすいように、左右にグリップを付けました。パソコンにつなげば「IKATSURUBY」以外のゲームでも使えます。ただ、ボタンが少ないので、遊べるゲームは限られますが……。

### 12\. アクキーカウンター[](#12-アクキーカウンター)

アクキーカウンターは、アクリルキーホルダー（アクキー）を何個配ったか、種類ごとに記録する機械です。会場で配る「[SmartHRの増えてくアクキー](https://tech.smarthr.jp/entry/2025/04/11/105902)」を数えるために作りました。

アクキーの箱と同じ配置でボタンを並べ、1つ配るたびに、その箱に対応するボタンを押します。 ボタンの読み取り、液晶への表示、配布数の保存をPicoRubyで実装しました。

![緑色の基板に水色のボタンが4行6列に並び、右にさらに2つのボタンがある。上の液晶には「Inventory System Ready」と表示されている](https://cdn-ak.f.st-hatena.com/images/fotolife/s/smarthr/20261218/20261218102807.jpg)

アクキーの箱に合わせてボタンを並べたアクキーカウンター

会場での運用には苦戦しましたが、こういう特定の用途にぴったりの道具を作れるのがPicoRubyのいいところだな、と思いました。

### 13\. ユニバーサル基板配線アプリ[](#13-ユニバーサル基板配線アプリ)

コントローラーやアクキーカウンターには、格子状に穴が並んだ電子工作用のユニバーサル基板を用いました。 はんだ付けの前に配線を決めておくと楽だろうと思い、画面上で部品を並べて配線図を描けるアプリを作りました。

![緑色の基板の上にマイコンとボタンを配置し、青い線でつないだ配線図。左側に部品と配線の一覧がある](https://cdn-ak.f.st-hatena.com/images/fotolife/s/smarthr/20261218/20261218102817.png)

ユニバーサル基板配線アプリでコントローラーの配線を設計しているところ

一応（？）フロントエンドエンジニアなので、Reactと、SmartHRのUIコンポーネントライブラリである[SmartHR UI](https://smarthr.design/products/components/)を使って作りました。

このアプリで配線図を作っておくと、同じコントローラーを何台も作るのが楽になりました。本番で不具合が起きなかった理由の1つでもあると思います。 アクキーカウンターでは、ボタンを行と列の組み合わせで読み取るマトリックス回路の配線にも役立ちました。

## RubyKaigi 2026のあとに作ったもの[](#RubyKaigi-2026のあとに作ったもの)

RubyKaigi 2026のあとは、発表を聴いて気になった技術でブログを作ったり、NGT2を改良したりしました。マイコンで作るものも、天気予報ダッシュボードからゲーム開発プラットフォームまで広がりました。

### 14\. UzumibiとFunicularで作ったブログ[](#14-UzumibiとFunicularで作ったブログ)

RubyKaigi 2026で紹介された2つのWebフレームワークを組み合わせて、ブログを作りました。 サーバー側でHTMLの配信や記事データの読み書きを担当するのは、同僚の[udzura](https://x.com/udzura)さんが発表した[Uzumibi](https://rubykaigi.org/2026/presentations/udzura.html)です。ブラウザ側の記事表示や画面遷移には、hasumikinさんが発表した[Funicular](https://rubykaigi.org/2026/presentations/hasumikin.html)を使っています。

ブログの制作過程は、完成した「NGT Blog」の[記事](https://blog.ngt-y.uk/post/built_a_blog_with_uzumibi_and_funicular)にまとめました。

### 15\. NGT2用OS[](#15-NGT2用OS)

NGT2では、もともとRaspberry Pi OSを使っていました。でも、Raspberry Pi上でRubyをビルドするのにかなり時間がかかるうえ、ビルド自体も不安定でした。 そのうえ、いざRuby 2D製のゲームを遊んでみると、動作は重いし、本体は熱い。どれくらい熱くなったかというと、3Dプリンターで作った筐体がゆがむほどでした。

それなら、最初からRubyのゲームが動く環境を丸ごとOSイメージにしてしまえばいいのでは？ そう思って、NGT2専用のOSを作りました。 組み込み機器向けのLinux環境を構築できる[Buildroot](https://buildroot.org/)を使い、Ruby 2Dでゲームを動かすのに必要なソフトウェアに絞りました。

OSを入れ替えると、ゲームの動作が軽くなりました。特に驚いたのは発熱の変化です。以前は遊んでいると手にかなりの熱が伝わってきたのに、今ではまったく温かさを感じません。計測はしていませんが、バッテリーの持ちもかなりよくなった気がします。

また、電源を入れるとすぐにゲームを選んで起動できる専用ランチャーも用意しました。

![NGT2の画面にアイコン付きでゲーム名が6つ並び、先頭の「IKATSURUBY」が選択されている](https://cdn-ak.f.st-hatena.com/images/fotolife/s/smarthr/20261218/20261218102831.jpg)

電源を入れると開くNGT2のゲーム選択画面

### 16〜20. NGT2用Ruby 2Dゲーム[](#1620-NGT2用Ruby-2Dゲーム)

NGT2で遊べるゲームをちょくちょく増やしています。「JINJI ROUMU SURVIVOR」に続いて作ったのは、次の5本です。

-   IKATSURUBY（NGT2移植版）
    -   RubyKaigi 2026に向けて作ったイカ釣りゲーム
-   IKA CLIMBER
    -   「IKATSURUBY」の素材を使った、イカがカニを避けながら登っていくゲーム
-   GHOST LIGHT
    -   鏡で光を反射させておばけを倒すパズルゲーム
-   NINJA EXPRESS
    -   高層ビルの間を忍者が飛び回る横スクロールアクションゲーム
-   ABYSS FORGE
    -   次々と現れる敵を倒して生き残るハックアンドスラッシュ系のゲーム

![画面上部の船から下ろした釣り針の周りに、白や黄色のイカと赤いカニがひしめいている](https://cdn-ak.f.st-hatena.com/images/fotolife/s/smarthr/20261218/20261218102839.jpg)

イカもカニもひしめき合うNGT2版「IKATSURUBY」

![左右を壁に挟まれた縦長の通路に赤いカニが4匹いて、右下に白いイカがいる](https://cdn-ak.f.st-hatena.com/images/fotolife/s/smarthr/20261218/20261218102847.jpg)

カニを避けながらイカが登る「IKA CLIMBER」

![マス目に斜めの鏡と3体のおばけが並び、右下のおばけを黄色い枠が囲んでいる](https://cdn-ak.f.st-hatena.com/images/fotolife/s/smarthr/20261218/20261218102855.jpg)

鏡で光を反射させておばけを倒す「GHOST LIGHT」

![三日月とビルを背景に忍者が立ち、タイトルの下に「1 START」と表示されている](https://cdn-ak.f.st-hatena.com/images/fotolife/s/smarthr/20261218/20261218102903.jpg)

高層ビルの間を忍者が飛び回る「NINJA EXPRESS」

![四角い部屋の中でキャラクターが敵と向かい合い、画面の上下に体力や残り時間が表示されている](https://cdn-ak.f.st-hatena.com/images/fotolife/s/smarthr/20261218/20261218102911.jpg)

次々と現れる敵を倒して生き残る「ABYSS FORGE」

こうして並べてみると、やっぱりNGT2は画面が小さい！ 「IKATSURUBY」を移植してみたら、狭くてカニを避けられません！

### 21\. 天気予報ダッシュボード[](#21-天気予報ダッシュボード)

私の興味は、PicoRubyをきっかけにマイコンそのものにも広がりました。次の2つはRubyを離れての電子工作です。

Wi-Fiで通信できるマイコン「ESP32」と5インチの液晶を搭載したボードを買って、天気予報ダッシュボードを作りました。通常版も次に紹介するミニ版も、ESP32向けの開発フレームワーク[ESP-IDF（Espressif IoT Development Framework）](https://docs.espressif.com/projects/esp-idf/en/stable/esp32/get-started/)を使いました。

天気や雨雲・雷レーダー、警報、地震情報を表示し、25分のタイマーも付けました。私は気圧が変化すると片頭痛が起きるので、直近の気圧予報も見られるようにしました。

![横長の液晶の左半分に関東の雨雲の分布、右半分に東京の天気と気圧のグラフ、警報や地震の情報、25分のタイマーが並んでいる](https://cdn-ak.f.st-hatena.com/images/fotolife/s/smarthr/20261218/20261218102919.jpg)

雨雲・雷レーダーも直近の地震情報も見られる天気予報ダッシュボード

### 22\. 天気予報ダッシュボードのミニ版[](#22-天気予報ダッシュボードのミニ版)

天気予報ダッシュボードのミニ版には、2.8インチの液晶を使いました。小さな画面に時刻と天気、気圧のグラフをまとめました。24時間で気圧がどれくらい変わるかがひと目で分かります。

![小さな液晶の上部に時刻、中央に現在と明日の天気、下部に気圧の折れ線グラフと24時間の変動幅が表示されている](https://cdn-ak.f.st-hatena.com/images/fotolife/s/smarthr/20261218/20261218102927.jpg)

気圧の変化がひと目で分かるミニ版

### 23\. PicoRubitto —— PicoRuby用のゲーム開発プラットフォーム[](#23-PicoRubitto--PicoRuby用のゲーム開発プラットフォーム)

[PicoRubitto](https://github.com/ngtyuk/picorubitto)は、PicoRubyでゲームを作るためのプラットフォームです。作ったゲームは、マイコンチップのRP2350を搭載したゲーム機と、Webブラウザの両方で動きます。

![両手で基板を持ち、左右の親指でボタンを操作している。小さな液晶にはバッターが映っている](https://cdn-ak.f.st-hatena.com/images/fotolife/s/smarthr/20261218/20261218102935.jpg)

野球ゲーム「3D BASEBALL」を、後ほど紹介する自作ゲーム機NGT3で遊んでいるところ

きっかけは、RubyKaigi 2026で聴いた[harukasan](https://github.com/harukasan)さんの発表「[Building a Standalone Ruby Programming Environment](https://rubykaigi.org/2026/presentations/harukasan.html)」です。マイコン上で画面への描画やキーボード入力を実現し、パソコンがなくてもRubyでプログラミングできる環境を作るという話でした。

マイコンだけでここまでできるのか！ 私も自分の好きなゲームで、RP2350の性能をめいっぱい引き出してみたい。そこにロマンを感じて、PicoRubittoを作り始めました。

実機ではPicoRubyを、ブラウザではPicoRubyをWebAssembly向けにビルドしたPicoRuby.wasmを使います。画面に絵を描くときも、ボタンが押されたか調べるときも、ゲーム側から呼び出すのは共通の「Game API」です。実行環境の違いをPicoRubittoが吸収するので、同じコードで遊べます。

## PicoRubyKaigiまでに作ったゲーム機と開発環境、ゲーム5本[](#PicoRubyKaigiまでに作ったゲーム機と開発環境ゲーム5本)

SmartHRは、2026年10月31日に開催されたPicoRubyのイベント「[PicoRubyKaigi 2026 Assemble](https://picorubykaigi.org/)」（以下、PicoRubyKaigi）にブースを出展しました。私はブースに自作の携帯ゲーム機NGT3を持ち込み、来場した方にPicoRubittoのゲームを遊んでもらいました。

NGT3を作るのと並行して、ブラウザでゲームを作れる開発環境「PicoRubitto Studio」の制作も進めました。

### 24\. NGT3の試作1号機[](#24-NGT3の試作1号機)

NGT3の試作1号機は、PicoRubittoを動かすために作ったゲーム機です。RP2350を搭載したマイコンボード「Pimoroni Pico Plus 2」を使いました。

![白いブレッドボードに黒いボタンが一列に並び、隣の液晶には緑の枠と水色の線で描いた飛行機が映っている](https://cdn-ak.f.st-hatena.com/images/fotolife/s/smarthr/20261218/20261218102944.jpg)

Pimoroni Pico Plus 2を使ったNGT3の試作1号機

### 25\. NGT3の試作2号機[](#25-NGT3の試作2号機)

NGT3の試作2号機では、マイコンボードをWeActStudioの「[RP2350BCoreBoard](https://github.com/WeActStudio/WeActStudio.RP2350BCoreBoard)」に変更しました。いちばんの理由は、試作1号機に使ったPimoroni Pico Plus 2よりも安く買えたことです。もう1つの理由は、自分でメモリを増設するのが面白そうだったからです。

外付けメモリのPSRAM（Pseudo Static RAM）を自分ではんだ付けしました。細かくて大変でした。

![液晶につながったブレッドボードと、十字にボタンを配置した手元のブレッドボードを、虹色のケーブルでつないでいる](https://cdn-ak.f.st-hatena.com/images/fotolife/s/smarthr/20261218/20261218102952.jpg)

WeActStudioのRP2350BCoreBoardを使ったNGT3の試作2号機

### 26\. NGT3 —— 単三電池2本で動く携帯ゲーム機[](#26-NGT3--単三電池2本で動く携帯ゲーム機)

NGT3は、単三電池2本で動く、基板むき出しの携帯ゲーム機です。PicoRubyKaigiの前日に、6時間かけて手作業ではんだ付けしました。もうやりたくありません！

![緑色の基板の上半分に取り付けた液晶に「PICORUBITTO」の文字が浮かぶ赤い起動画面。下半分には黒いボタンが並び、配線の一部を樹脂で覆っている](https://cdn-ak.f.st-hatena.com/images/fotolife/s/smarthr/20261218/20261218103000.jpg)

PicoRubyKaigiに持っていった、基板むき出しのNGT3

横から見ると、2枚の基板の間に部品がぎっしり。側面にはSDカードスロット、電源ボタン、音量調節ダイヤルを付けました。

![上下の基板の間に、左からSDカードスロット、黒いダイヤル、電源ボタンが並び、右側に電池ボックスが収まっている](https://cdn-ak.f.st-hatena.com/images/fotolife/s/smarthr/20261221/20261221190627.jpg)

横から見たNGT3。配線も丸見えです

さて、LボタンとRボタンはどこにあるでしょう？

![緑色の基板に「NGT（ながた）」と書いた白いテープが貼ってあり、その下の左右に灰色のボタンが1つずつ付いている](https://cdn-ak.f.st-hatena.com/images/fotolife/s/smarthr/20261221/20261221190635.jpg)

NGT3を裏返すと、ここにLボタンとRボタンが！

本当はもう少し押しやすい位置に付けたかったのですが、背面にしか置き場所がありませんでした……。

会場では、NGT3で遊んでもらいながら、ゲームやゲーム機の作り方の話もできました。

当日の様子は次のイベントレポートで紹介しています。

[tech.smarthr.jp](https://tech.smarthr.jp/entry/2026/11/13/102559)

### 27\. PicoRubitto Studio —— ブラウザでゲームを作れる開発環境[](#27-PicoRubitto-Studio--ブラウザでゲームを作れる開発環境)

[PicoRubitto Studio](https://picorubitto.ngt-y.uk/studio/)は、PicoRubittoのゲームをブラウザで作れる開発環境です。PicoRubyKaigiのころには、Studioで作ったゲームを実機で遊べるようになっていました。

Rubyのコードやドット絵を編集して、その場でゲームを実行できます。今では音楽の作成や簡単な3Dモデルの編集にも対応しています。ゲームは実機用とWeb用に書き出せます。

![左側のエディターにmain.rbのRubyコードが表示され、右側には立体のブロックが並ぶゲーム画面と操作ボタンが表示されている](https://cdn-ak.f.st-hatena.com/images/fotolife/s/smarthr/20261218/20261218103008.png)

PicoRubitto Studioで、ブロックを組み合わせて遊ぶ「PICOCRAFT」を実行したところ

PicoRubitto Studioは、ブラウザさえあれば誰でも使えます。「サンプルゲーム」から「PICOCRAFT」を開いて遊んでみてください。Rubyのコードを書き換えて「実行」を押すと、ゲームがどう変わるかもその場で確かめられます。

### 28〜32. PicoRubittoで作ったゲーム[](#2832-PicoRubittoで作ったゲーム)

PicoRubyKaigiの時点で、PicoRubittoで遊べるゲームは次の5本でした。

-   IKATSURUBY（PicoRubitto移植版）
    -   NGT3でも遊べるイカ釣りゲーム
-   PICOCRAFT
    -   立方体のブロックを組み合わせて遊ぶサンドボックスゲーム
-   SKY INTERCEPT
    -   3D空戦ゲーム
-   3D BASEBALL
    -   3D野球ゲーム
-   3Dワイヤーフレームゲーム
    -   線だけで立体を描くワイヤーフレームのテスト用に作ったゲーム

![上段はイカ釣りとブロックで作った地形、中段は空を飛ぶ機体と野球の打席、下段は線で描いた機体と奥へ続く緑の四角い枠](https://cdn-ak.f.st-hatena.com/images/fotolife/s/smarthr/20261218/20261218103033.png)

PicoRubyKaigiのころに遊べたPicoRubittoのゲーム5本

函館のRubyKaigiで「IKATSURUBY」を遊んでくれた方には、あのイカ釣りが携帯ゲーム機でも楽しめると、NGT3版が好評でした。

PicoRubyKaigiの会場では、「SKY INTERCEPT」を遊んでくれた方に、3Dのゲームがちゃんと動くところをほめてもらえました。6時間はんだ付けしたかいがありました！

## 最近作っているもの[](#最近作っているもの)

私はPicoRubyKaigiのあともPicoRubittoでゲームを作り続けています。また、次世代ゲーム機「NGT4」の開発も始めました。

### 33〜38. PicoRubittoでさらに作ったゲーム[](#3338-PicoRubittoでさらに作ったゲーム)

PicoRubyKaigiのあとに作ったゲームは、次の6本です。

-   Fuse Vault
    -   2Dパズルゲーム
-   彼方への旅路
    -   ひたすら歩きながら敵を倒していく2DのRPG（ロールプレイングゲーム）
-   NEKO VOLT
    -   2Dアクションゲーム
-   星風ステーブル
    -   競走馬育成ゲーム
-   まちびより
    -   まちづくりゲーム
-   NGT2 ARCADE
    -   NGT2のゲームをPicoRubittoに移植してまとめたゲーム集

![上段は木箱が並ぶパズルと草原を歩く冒険、中段は夕焼けの空を跳ぶネコと競走馬の育成画面、下段は川沿いの街と「NGT2 ARCADE」のゲーム選択画面](https://cdn-ak.f.st-hatena.com/images/fotolife/s/smarthr/20261218/20261218103043.png)

さらに増えたPicoRubittoのゲーム6本

### 39\. NGT4の試作機[](#39-NGT4の試作機)

NGT4はNGT3の後継機です。まずは試作機で「IKATSURUBY」を動かしてみました。

![ブレッドボードのマイコンと手元のボタンをケーブルでつなぎ、液晶にイカとカニが泳ぐ海を表示している](https://cdn-ak.f.st-hatena.com/images/fotolife/s/smarthr/20261218/20261218103053.jpg)

NGT4の試作機で動かした「IKATSURUBY」

### 40\. 開発中の携帯ゲーム機NGT4[](#40-開発中の携帯ゲーム機NGT4)

NGT4は今も試行錯誤の真っ最中です。どんなゲーム機に仕上がるのか、実はまだ私にも分かりません。

NGT3と何が違うのかは、[沖縄Ruby会議03](https://ruby.okinawa/okrk03/)まで内緒です。2027年2月20日、那覇の桜坂劇場で、ここまでに試したことをお話しする予定です。お楽しみに！

RubyKaigi 2025で「Rubyで何か作るの、楽しそうだな」と思った私が、翌年には自分で作ったゲームを持って函館へ。そこで延べ970人もの方に遊んでもらえました。

RubyKaigiで刺激を受けて何かを作ると、次のRubyKaigiがもっと楽しくなる。私はこの話を「[Kaigi Effect Effect](https://speakerdeck.com/ngtyuk/kaigi-effect-effect)」と題して、[RubyKaigi 2026の事後勉強会](https://tech.smarthr.jp/entry/2026/06/04/113124)で発表しました。

そもそも私がRubyKaigiに参加したのは、2024年に同じチームになったudzuraさんと一緒に働くうちに、Rubyに興味が湧いたからです。そのudzuraさんと今、こうして並んでRuby 4.1リリース記念の記事を書いています。沖縄Ruby会議03には2人とも登壇することになりました。なんだかエモいですね。きっかけをくれたudzuraさんには、本当に感謝しています。

ゲーム機がなくても、[PicoRubitto Studio](https://picorubitto.ngt-y.uk/studio/)ならブラウザでゲームを作れます。皆さんもぜひ触ってみてください！

## 41\. 4.1秒チャレンジ[](#41-41秒チャレンジ)

……と、ここまでに紹介したものを数えてみると、40個。あと1つ足りません。

というわけで、Ruby 4.1にちなんで「4.1秒チャレンジ」を作りました！

ルールは簡単。4.1秒ぴったりを狙ってストップウォッチを止めるだけです。途中で時間表示が隠れるので、自分の感覚が頼りになります。4.1秒に近ければクリアです。

![赤い宝石と紙吹雪の上に「祝 Ruby 4.1！ リリースおめでとう！」と表示され、記録は4.066秒、目標との差はマイナス34ミリ秒](https://cdn-ak.f.st-hatena.com/images/fotolife/s/smarthr/20261218/20261218103101.png)

記録は4.066秒。34ミリ秒早かったけれど、チャレンジ成功！

PicoRubittoのWeb出力機能でゲームをWebページとして書き出しました。次のページを開くと、ブラウザで遊べます。

[ruby410.ngt-y.uk](https://ruby410.ngt-y.uk/)

ぜひ4.1秒ぴったりを目指してみてください！

## We Are Hiring![](#We-Are-Hiring)

SmartHRでは一緒に働く仲間を募集中です！

仕事の話はもちろん、Rubyやものづくりの話もできたらうれしいです。ご応募をお待ちしています！

[recruit.smarthr.co.jp](https://recruit.smarthr.co.jp/engineer/)