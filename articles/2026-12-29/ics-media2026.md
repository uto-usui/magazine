---
title: "これがフロントエンドで話題になった記事！ ICS MEDIAの2026年"
source: "https://ics.media/entry/261229/"
publishedDate: "2026-12-28"
category: "frontend"
feedName: "ICS MEDIA"
author: "ikeda"
---

フロントエンド専門のウェブ制作会社ICSでは、オウンドメディア『[ICS MEDIA](https://ics.media/)』を運営しています。

記事を書くのは、ウェブサイト制作・開発に携わるICSのエンジニアです。ウェブの最新動向を日々ウォッチし、新しい技術を実際に試してわかったことを発信しています。

さて、今年公開した記事のなかで、もっとも読まれたのはどの記事でしょうか？　年末恒例のアクセスランキングを、Xやはてなブックマークに寄せられたコメントとともに発表します。

記事の後半では、今年のアクセス解析をもとに、AIの普及で私たちエンジニアの調べ方や学び方がどう変わってきたのかを考えてみました。

### 1位　JavaScriptの新しい日付処理API「Temporal」

![](https://ics.media/entry/261229/images/261229_ranking_260715.png)

[JavaScriptの日付処理が変わる！　DateからTemporalへ](https://ics.media/entry/260715/)

11,000 PV（日本語 10,870、英語 130）

JavaScriptで日付や時刻を扱う標準の機能といえば、長らく`Date`クラスしかありませんでした。待望の新しいAPI「Temporalテンポラル」が登場！　ついに主要ブラウザーすべてに搭載されました。

**読者のコメント**

-   「Dateは扱いづらかったからなー」
-   「やっと標準に入る！っという思いと前も見たなー感。2017年から揉んでたのか。」
-   「やっとタイムゾーンが公式で扱えるのか」

### 2位　CSSだけで作るスクロール連動UI

![](https://ics.media/entry/261229/images/261229_ranking_260130.jpg)

[スクロール連動UIはCSSだけで作れる！　疑似クラス:target-current/before/afterが便利](https://ics.media/entry/260130/)

8,700 PV（日本語 8,630、英語 70）

スクロールにあわせて、今読んでいる章を目次で強調する「スクロールスパイ」。JavaScriptで実装するのが定番でしたが、CSSの`:target-current`疑似クラスを使って作れるようになりました。

**読者のコメント**

-   「あーーやりたかったのはこれだ！読めてHappy」
-   「待って待って待って　キャッチアップできてなかった　やばい」

### 3位　HTML-in-Canvasで何が変わる？

![](https://ics.media/entry/261229/images/261229_ranking_260825.jpg)

[新API「HTML-in-Canvas」を紹介 - CanvasにHTMLを描くAPIは何を解決するのか？](https://ics.media/entry/260825/)

7,900 PV（日本語 7,580、英語 320）

ウェブのデータビジュアライゼーションや3D表現に使われる`<canvas>`タグ。これまでCanvasに文章を描くには、折り返しの位置まで自前で計算する必要がありました。2026年11月にリリースされたChrome・Edge 157では「HTML-in-Canvas」が使えるようになり、HTMLとCSSでレイアウトした文章をそのまま描けます。

2026年10月の「[フロントエンドカンファレンス関西2026](https://frontend-conf.osaka.jp/timetable)」では、ICSがHTML-in-Canvasについて発表しました。発表の様子は次のリンクからご覧いただけます。

-   [HTML-in-Canvasで作る未来のWeb UI表現 - YouTube](https://www.youtube.com/watch?v=CRnSDIaGvxY)

**読者のコメント**

-   「これはインパクト大きいな」
-   「おぉ、コレは、ちょっと注目したいかも・・・？（細かなレンダリングとかも制御出来るのかな・・・）」

### 4位　dialogタグで作るハンバーガーメニュー

![](https://ics.media/entry/261229/images/261229_ranking_260527.png)

[dialogタグで面倒が減る！　見直したいハンバーガーメニューの作り方](https://ics.media/entry/260527/)

7,800 PV（日本語 7,510、英語 290）

ハンバーガーメニューを開いたままTabキーを押すと、背面の見えないリンクにフォーカスが移ってしまうことがあります。そこで活用したのが`<dialog>`タグのモーダル機能です。おなじみのUIも、新しいHTMLやCSSで作り方を見直してみました。

**読者のコメント**

-   「自分のところどうしてたっけなあ。見直したい。」
-   「こういうやり方があるのかー！次作るサイトで使ってみよー！」

### 5位　角丸だけじゃない、CSSのcorner-shape

![](https://ics.media/entry/261229/images/261229_ranking_260226.jpg)

[角の形を自在に変える！　CSS corner-shapeプロパティ入門](https://ics.media/entry/260226/)

7,100 PV（日本語 6,610、英語 490）

CSSの角丸に「スーパー楕円」を使えるようになりました。`border-radius`で指定できる角丸の大きさに加えて、`corner-shape`でカーブの形まで調整できます。

**読者のコメント**

-   「形を変えられるだけでなく、滑らかにできるのもいいですね！」
-   「難しいけど仕上がり綺麗🥺✨」

### 6位　ページ遷移を高速化するSpeculation Rules API

![](https://ics.media/entry/261229/images/261229_ranking_260415.png)

[Speculation Rules APIでウェブサイトのページ遷移を速くする - クリック前にプリレンダリングする実装手法](https://ics.media/entry/260415/)

6,100 PV（日本語 5,750、英語 350）

リンク先のページを先読みするルールをHTMLに書ける「Speculation Rules API」。たとえば、商品一覧でマウスカーソルを重ねた商品の詳細ページを先に描画しておくことで、クリックしてからの待ち時間を短縮できます。

**読者のコメント**

-   「めちゃくちゃおもしろい仕組みだ。リソースのプリフェッチじゃなくて、レンダリングまでバックグラウンドで実行してるのね。」
-   「View Transitions APIと相性抜群やろなと思ってたら記事中でも触れてた。」

### 7位　CSSだけでメイソンリーレイアウト

![](https://ics.media/entry/261229/images/261229_ranking_260611.png)

[CSSだけでメイソンリーレイアウト - display: grid-lanesの使い方](https://ics.media/entry/260611/)

6,000 PV（日本語 5,740、英語 260）

高さの異なるカードを列ごとに隙間なく敷き詰めるメイソンリーレイアウト。CSSだけで、画像の読み込みや画面幅の変化にあわせてカードが自動で並び直します。2026年3月にリリースされたSafari 26.4が、いち早く`display: grid-lanes`を搭載しました。

この記事は、ICSの楢山が6月の「[フロントエンド・PHPカンファレンス北海道2026](https://frontend-php-con.hokkaido.jp/)」で発表した内容をもとにしています。

**読者のコメント**

-   「かつてはjsとか駆使してやってたやつが…」
-   「Safari 26.4からの新機能 display: grid-lanes の登場で、かつての苦労が報われます。」
-   「もーほんと待ってんスよ早くベースラインにな〜れ」

### 8位　CSSで作るスタッガーアニメーション

![](https://ics.media/entry/261229/images/261229_ranking_260116.png)

[CSSでスタッガーアニメーションがつくれる！　sibling-index() / sibling-count()の活用アイデア](https://ics.media/entry/260116/)

5,900 PV（日本語 5,740、英語 160）

文字や写真が少しずつ時間差をつけて現れる演出を、スタッガーアニメーションと呼びます。CSSで要素の並び順を取得できるようになったので、ひとつずつ開始時間を指定する手間が省けます。

**読者のコメント**

-   「カードが並んで浮かび上がってくるUI、これがCSSだけで出来るなんて…」
-   「直感的な指定がしやすくて、創作工夫が捗りそう」

### 9位　階層メニューの誤操作を防ぐセーフ・トライアングル

![](https://ics.media/entry/261229/images/261229_ranking_260803.png)

[メニューUIの誤操作を減らせ！　CSSで作るヒットエリア「セーフ・トライアングル」](https://ics.media/entry/260803/)

5,700 PV（日本語 5,180、英語 520）

階層メニューには、マウスを斜めに動かしてもサブメニューが閉じないよう、見えない三角形の領域を設ける工夫があります。

普段なにげなく使っているUIにも、使いやすさのためのこだわりが詰まっています。ICSではこうした細部に注目し、UIの作り方を研究しています。

**読者のコメント**

-   「なるほど、これは絶対使いやすくなる＋思いつかなかったわ　シンプル凄い」
-   「サンプルがもう気持ちいい」
-   「こういう言わないと気づいてもらえないやつこっそり仕込んでおくのが好き」

### 10位　Playwrightでウェブアプリのテストを自動化

![](https://ics.media/entry/261229/images/261229_ranking_260219.png)

[PlaywrightではじめるE2Eテスト入門（後編）](https://ics.media/entry/260219/)

5,400 PV（日本語 5,360、英語 40）

ブラウザーの操作を自動化し、ウェブアプリが意図どおりに動くかを確認できる「Playwrightプレイライト」。2025年の[入門編](https://ics.media/entry/251226/)に続き、テストが失敗した原因の調べ方や、コードの変更にあわせてテストを自動実行する方法を紹介しました。

**読者のコメント**

-   「Trace Viewerの便利さを知るとCypressには戻れんわ。CI連携まで含めて網羅してるの有能」
-   「前半はしっくりきたが、後半は自分のスキル不足でわからんことだらけだ。」

### 11位以降の記事

#### 11〜20位

11.  [CSSのlinear()でUIが軽快になる！　スプリングアニメーション活用術13選](https://ics.media/entry/260402/) 5,300 PV
12.  [君はIE11を覚えているか？　2010年代のHTML制作は何が大変だったか](https://ics.media/entry/260216/) 5,200 PV
13.  [まかすな危険？　Safariの適応型ダークモード](https://ics.media/entry/261217/) 5,000 PV
14.  [CSSのattr()関数が進化！　HTML属性値を参照する新しい使い方](https://ics.media/entry/260326/) 4,800 PV
15.  [CSSのrandom()関数でつくる、不規則なデザイン表現](https://ics.media/entry/261001/) 4,500 PV
16.  [モーダルやツールチップで役立つ！　HTMLのcommandとinterestfor属性を使って、JSを減らすスマートなUI開発](https://ics.media/entry/260209/) 4,250 PV
17.  [gapに線をひきたい！　gridとflexに罫線を入れられる新しいCSS](https://ics.media/entry/260618/) 4,230 PV
18.  [小さな見づらさを減らすCSS - ::selection、caret-color、::target-text など、テキスト周りの装飾を改善しよう](https://ics.media/entry/260521/) 4,000 PV
19.  [Storybookとは？　UIコンポーネントを効率よく開発・確認するウェブのツール](https://ics.media/entry/260806/) 3,500 PV
20.  [手軽で高速なフォーマッターBiomeの導入手順](https://ics.media/entry/260126/) 3,400 PV

#### 21〜30位

21.  [Web Components × Litが便利！　ReactでもVueでも、どこでも使えるコンポーネントを作ろう](https://ics.media/entry/260303/) 3,230 PV
22.  [文字の変化を気持ちよく見せる！　テキストアニメーションのJavaScriptライブラリまとめ](https://ics.media/entry/260709/) 3,200 PV
23.  [スクロール完了をawaitで待てる！　進化したJSのスクロール関数](https://ics.media/entry/260702/) 3,110 PV
24.  [HTMLのセマンティクスを意識して、壊れにくいテストコードを書こう](https://ics.media/entry/260624/) 3,090 PV
25.  [useStateとuseEffectだけじゃもったいない！　ユーザー体験を改善するReactの便利機能](https://ics.media/entry/260903/) 3,061 PV（同率）

25.  [CSSだけでつくる！　スクロールトリガーアニメーション](https://ics.media/entry/261027/) 3,061 PV（同率）

27.  [CSSカスタムハイライトAPI - DOM操作なしでテキストをハイライト](https://ics.media/entry/260427/) 3,000 PV
28.  [AIがChromeを自分で見る時代へ。Chrome DevTools for agents入門](https://ics.media/entry/260727/) 2,800 PV
29.  [ESLintを「入れただけ」で終わらせない - 適切なルールの選び方と実行タイミング](https://ics.media/entry/260410/) 2,500 PV
30.  [Jotaiで複雑なフロントエンドを構築する実践テクニック](https://ics.media/entry/261210/) 2,200 PV

#### 31〜41位

31.  [開発ツールをひとつにまとめる！　Vite+入門](https://ics.media/entry/261111/) 2,000 PV
32.  [Reactはここまで変わった！　メモ化・Effect・アニメーションの最新事情](https://ics.media/entry/261119/) 1,900 PV
33.  [fetchのキャンセルだけじゃない！　AbortSignalで実現するクリーンなJS非同期処理](https://ics.media/entry/260423/) 1,800 PV
34.  [Tailwind CSS入門](https://ics.media/entry/261016/) 1,700 PV
35.  [CSSだけで横スクロールと見出し固定を両立！　単一軸スクロールコンテナー](https://ics.media/entry/261104/) 1,610 PV
36.  [Three.jsでの3Dガウシアンスプラッティング入門](https://ics.media/entry/260917/) 1,590 PV
37.  [WebStorage / IndexedDB / OPFS 個人開発でも活躍するブラウザーのデータ保存機能を紹介](https://ics.media/entry/260603/) 1,500 PV
38.  [Mastra入門 - TypeScriptで作るAIエージェント](https://ics.media/entry/260312/) 1,300 PV
39.  [枠線の形を自在に変える！　CSS border-shapeプロパティ入門](https://ics.media/entry/261204/) 1,200 PV
40.  [Three.js Conf Paris 2026参加レポート](https://ics.media/entry/260925/) 730 PV
41.  [WebGPU版のThree.jsで大量オブジェクトの描画負荷を最適化するBundleGroup](https://ics.media/entry/261030/) 640 PV

### 過去記事を含めたアクセスランキング

上位10本を占めたのは、いずれも2025年以前に公開した記事でした。

1.  [文字詰めできるCSSのfont-feature-settingsが凄い！](https://ics.media/entry/14087/)  
    20,200 PV（日本語 19,730、英語 470）
2.  [文章の折り返し指定のCSS最新版](https://ics.media/entry/240411/)  
    18,400 PV
3.  [detailsとsummaryタグで作るアコーディオンUI](https://ics.media/entry/220901/)  
    15,900 PV（日本語 15,740、英語 160）
4.  [2026年に最適なfont-familyの書き方](https://ics.media/entry/200317/)  
    15,600 PV
5.  [シンプルで使いやすいHTML・CSSボタンデザイン集11選](https://ics.media/entry/230629/)  
    14,200 PV（日本語 13,890、英語 310）
6.  [ウェブ制作者のためのNoto Sans JP最新実装ガイド](https://ics.media/entry/250718/)  
    13,700 PV
7.  [VS Codeでマークダウンを快適に書きたい！　オススメの拡張機能と設定5選](https://ics.media/entry/240523/)  
    13,600 PV（日本語 13,360、英語 240）
8.  [Flexbox入門 - 横並びを実現する定番のCSS](https://ics.media/entry/13117/)  
    13,500 PV（日本語 13,470、英語 30）
9.  [CSSイージングのお手本](https://ics.media/entry/18730/)  
    13,220 PV（日本語 12,760、英語 460）
10.  [JavaScript不要！　HTMLとCSSでつくるカルーセルUI](https://ics.media/entry/250516/)  
     13,210 PV（日本語 12,600、英語 610）

1位は2016年に公開した[文字詰めの記事](https://ics.media/entry/14087/)です。公開当時、SNSで多くの方にシェアされ、CSSの`font-feature-settings`を使った文字詰めを日本ではじめて広めた、ICS MEDIAの看板記事です。

### 入門サイトのアクセス数

ICS MEDIAでは、特定の技術を基礎から学べる入門サイトも運営しています。

-   『[Three.js入門サイト](https://ics.media/tutorial-three/)』58,600 PV（2025年の96,000 PVから約39%減）
-   『[CreateJS入門サイト](https://ics.media/tutorial-createjs/)』4,300 PV
-   『[Web3D Maniacs](https://ics.media/web3d-maniacs/)』670 PV

### 2026年のアクセス解析

2026年のアクセス数は約1,085,600 PV（前年比約36%減）でした。

このうち、今年公開した記事は約161,000 PV。全体の約15%にあたります。

![](https://ics.media/entry/261229/images/261229_ga_monthly.png)

過去3年間のアクセス数の推移です。

-   [2024年](https://ics.media/entry/241227/)　1,848,900 PV
-   [2025年](https://ics.media/entry/251229/)　1,708,400 PV
-   2026年　1,085,600 PV

#### Google検索からのアクセス

Google Search Consoleによると、Googleのウェブ検索でICS MEDIAが表示された回数は約1,097万回。検索結果から約48万回クリックされました。

クリック数の多かった検索キーワードの上位5件です。

検索キーワード

クリック数

表示回数

three.js

4,700回

70,700回

gsap

2,500回

27,300回

ics media

2,400回

3,500回

apng

1,700回

29,300回

textlint

1,600回

6,800回

「three.js とは」「three.js 入門」のように、ほかの語を組み合わせた検索も含めるとクリック数はさらに増えます。表の数字は目安としてご覧ください。

### ICS MEDIAの読者層

2026年のアクティブユーザー数は約488,400人でした。

#### 年齢と性別

年齢がわかっている読者のうち、もっとも多かったのは18〜24歳（54%）でした。[2020年](https://ics.media/entry/201229/)に最多だった25〜34歳の割合は、当時の51%から今年は29%に下がりました。

![](https://ics.media/entry/261229/images/261229_ga_age.png)

男女比は男性69%、女性31%。

![](https://ics.media/entry/261229/images/261229_ga_gender.png)

#### 国内ではどこから読まれているのか？

東京都だけで全読者の約4割を占めています。都道府県別の上位10件は次のとおりです。

![](https://ics.media/entry/261229/images/261229_ga_region.png)

1.  東京都　189,000人（38.7%）
2.  大阪府　43,400人（8.9%）
3.  神奈川県　31,900人（6.5%）
4.  愛知県　19,400人（4.0%）
5.  埼玉県　18,000人（3.7%）
6.  千葉県　17,600人（3.6%）
7.  北海道　17,300人（3.5%）
8.  福岡県　14,800人（3.0%）
9.  兵庫県　11,500人（2.4%）
10.  京都府　9,900人（2.0%）

ウェブ制作に携わる方が、東京をはじめとする大都市圏に集中していることの表れかもしれません。

### 英語版はどれだけ読まれたか？

2026年3月にICS MEDIAの[英語版](https://ics.media/en/)を開設しました。これまでに英訳した記事は、過去の記事も含めて108本。英語版のアクセス数は約23,900 PVで、年間PVの約2%にあたります。

英語版では3Dやアニメーションの記事が人気を集めました。

1.  [Getting started with Three.js on WebGPU](https://ics.media/en/entry/250501/) 980 PV
2.  [Hover animations for text links with HTML and CSS](https://ics.media/en/entry/240801/) 740 PV
3.  [Comparing JavaScript animation libraries](https://ics.media/en/entry/14973/) 670 PV
4.  [Creating a carousel UI with HTML and CSS without JavaScript](https://ics.media/en/entry/250516/) 610 PV
5.  [Getting started with Chrome DevTools for agents](https://ics.media/en/entry/260727/) 580 PV

![](https://ics.media/entry/261229/images/261229_ga_country.png)

海外からのアクティブユーザー数は約34,700人で、全体の約7%を占めました。英語版開設前の2025年（約13,000人）と比べて、約2.7倍に増えました。

国

2025年

2026年

アメリカ

3,400人

9,700人

シンガポール

430人

5,500人

中国

2,000人

4,500人

イギリス

310人

1,000人

ドイツ

350人

810人

▲2026年の上位5か国（日本を除く）

### Google検索のAIからのアクセス

Google Search Consoleによると、5月以降、Google検索の「AIによる概要」と「AIモード」にICS MEDIAへのリンクが約128万回表示され、約9,800回クリックされました。

![](https://ics.media/entry/261229/images/261229_ga_google_ai.png)

▲Google検索のAI機能での表示回数の推移（5〜12月）

### AIアシスタントからのアクセス

AIアシスタントからのアクセスは約3,300セッションで、全セッションの0.34%。このうち、ChatGPTとGeminiで9割以上を占めています。

![](https://ics.media/entry/261229/images/261229_ga_sources.png)

### SNSや技術情報サイトからのアクセス

-   X　40,500セッション
-   はてなブックマーク　15,700セッション
-   Facebook　2,800セッション
-   Qiita　2,100セッション

### ICS MEDIAの使い勝手を改善しました

ICS MEDIAでは、記事で紹介したウェブの技術をサイトの開発にも取り入れています。

-   **1月**
    -   記事内の画像をクリックして拡大表示
    -   サンプルコードのコピーボタン
    -   同じシリーズの前後の記事に移動できるナビゲーション
    -   各ブラウザーの対応状況を確認できる「Baseline」の表示
    -   記事ページに新着記事のバナー
    -   リンク先の記事をプレビューできるホバーカード
-   **2月**
    -   目次の[スクロールスパイ](https://ics.media/entry/260130/)をJavaScriptからCSSに変更
-   **3月**
    -   スマートフォンのヘッダーから開ける目次
    -   記事の全文検索
    -   サイトの多言語対応（[英語版](https://ics.media/en/)の公開）
-   **7月**
    -   [記事一覧](https://ics.media/entry/all/)のサムネイルにマウスを重ねると再生される動画プレビュー
-   **8月**
    -   記事の末尾にGoogleの「[優先するソース](https://google.com/preferences/source?q=ics.media)」への追加ボタン
-   **10月**
    -   [トップページ](https://ics.media/)にICSの登壇予定欄

1〜3月に追加した機能は、[Xに投稿した動画](https://x.com/clockmaker/status/2038787344749465861)でご覧いただけます。

#### AIエージェントへの対応

ICS MEDIAでは、AI向けの最適化（**AIO**、**AI SEO**）にも取り組んでいます。AIが記事を探して内容を読み取れるように、[サイトの索引](https://ics.media/llms.txt)を公開し、記事や入門サイトの本文をMarkdown形式でも配信しています。

AIエージェントにとってのサイトの使いやすさを診断するVercelの『[Is Agentic](https://is-agentic.com/scan/ics.media)』では、100点満点中85点でした。

![](https://ics.media/entry/261229/images/261229_is_agentic.png)

なかでも特徴的なのが、**WebMCP**への対応です。ブラウザー上のAIエージェントが、記事と入門サイトを横断検索したり、指定した期間に更新された記事を一覧にしたりできます。

### SNSでの発信

ICS MEDIAでは、FacebookやXで新着記事を紹介しています。今年は動画での発信にも挑戦し、YouTubeでカンファレンスの発表動画を公開しました。

YouTubeの年間視聴回数は、2025年の9,200回から2026年には26,700回と、約3倍に増えました。

![](https://ics.media/entry/261229/images/261229_youtube.jpg)

2026年12月時点のフォロワー数とチャンネル登録者数です。

-   [Facebook](https://www.facebook.com/icswebjp)　6,200人
-   [X](https://x.com/icsweb)　3,700人
-   [YouTube](https://www.youtube.com/@ics-media)　353人 → 486人
-   [Instagram](https://www.instagram.com/icsweb/)　52人

よかったら、ぜひフォローしてください！　[YouTubeのチャンネル登録](https://www.youtube.com/@ics-media?sub_confirmation=1)もお待ちしています。

### ウェブの技術を勉強する人は減ったのか？

ICS MEDIAへのアクセスの約4分の3は、検索エンジンからです。2026年の自然検索からの流入は約72万セッション（2025年の約114万セッションから約37%減）でした。

技術ブログの動向を調べているNorthwardさんの記事『[Zennに投稿された26.4万件の記事のデータから見る現在の技術ブログ](https://zenn.dev/northward/articles/zenn-data-report-2611)』によると、Zennの月間アクセス数は今年3月が約3,500万PV、9月が約2,500万PV（3月比約29%減）と推定されています。

ウェブ制作でわからないことがあれば、以前は検索して、いくつかの記事を読み比べたものです。今ではAIに質問すれば、その場でコードまで書いてくれます。ICS MEDIAもこうした**調べ方の変化**の影響を受けているのだと思います。

『Three.js入門サイト』へのアクセスは減りましたが、Three.js自体のダウンロード数は伸びています。公式Xによると、npmでの週間ダウンロード数は[2026年10月の2,400万回](https://x.com/threejs/status/2107331279440204124)から[12月には4,200万回](https://x.com/threejs/status/2129737166465142881)に増えました。

海外のオンライン講座『[Three.js Journey](https://threejs-journey.com/)』を運営するBruno Simonさんは、2026年6月に[講座の売り上げが急減したと報告しています](https://x.com/bruno_simon/status/2070108091970945151)。Three.jsを使う機会は増えても、自分でコードを書きながら使い方を学ぶ人は減っているのかもしれません。

ウェブの技術に関するアンケートや年末恒例のアドベントカレンダーも、2025年と2026年で比べてみました。

-   State of JSの回答数　[13,000件](https://2025.stateofjs.com/en-US/about/) → [2,600件](https://2026.stateofjs.com/en-US/about/)（約80%減）
-   Qiita Advent Calendar「Web技術」のカレンダー数　[57件](https://qiita.com/advent-calendar/2025/categories) → [38件](https://qiita.com/advent-calendar/2026/categories)（約33%減）

**ウェブがどんな仕組みで動いているのか、基礎から勉強しようとする人**が減ってきているのではないでしょうか。

### ICS MEDIAで大切にしていること

自分でコードを書いていると、思ったことを少しずつ実現できるようになります。**自分の表現力が増していくのを実感できる**のも、コードを書く楽しみのひとつだと思います。

新しい知識を得ると、それまで抱えていた課題が解決することもあります。私たちもウェブ制作の仕事を通じて、ウェブの技術が進化する恩恵をずっと感じてきました。

みなさんが制作で困ったときに、ICS MEDIAの記事を役立ててもらえたらと思います。読んでいて、**今まで考えもしなかったような発見**があってほしいと願っています。そのために私たちも技術を研究し、オリジナルのデモを作って記事で紹介してきました。

これだけアクセス数が減ると、ICS MEDIAとしても新しい取り組みを考える必要があるかもしれません。**自分たちで試して得た知見を読者のみなさんと共有すること**は、これからも大事にしたいと思います。

### 2027年もよろしくお願いします

今年もICS MEDIAをお読みいただきありがとうございました。来年もどうぞよろしくお願いします。よいお年を！