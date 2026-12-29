---
title: "Elyx・Figma・pen.devを比較する。Sketch創業者が再定義するデザインツールのあり方"
source: "https://zenn.dev/mei999/articles/elyx-storybook"
publishedDate: "2026-12-24"
category: "design-systems"
feedName: "Zenn designsystem"
author: "めい"
---

Sketch の共同創業者 Pieter Omvlee と Emanuel Sá が、2026 年 12 月 17 日に [Elyx 1.0 を公開しました](https://elyx.design/updates/launch)。  
新しいデザインツールで最初に開いたのは、ボタンの定義ファイルです。

`mediumDanger = frame : medium {`

ボタンが別のボタンを継承してる。  
デザインツールでこんなコードを読むことになるとは思っていませんでした。

Elyx では[画面や部品の定義を `.elyx` というテキストファイルに保存します](https://elyx.design/docs/get-started/what-is-elyx)。  
普段コードレビューに使っている `git diff` で、デザインの変更もどこまで追えるのか気になりました。

比較相手に選んだのは、同じくデザインを Git で管理できる pen.dev（旧 Pencil）と普段使っている Figma です。  
Elyx の付属サンプルと pen.dev で自作したボタンで、通常時と押下時の角の半径を 4px にそろえてみました。

保存したファイルの Git 差分を取ったのは Elyx だけです。  
pen.dev では MCP 経由で取得した JSON を読み、Figma では公式ヘルプの例で通常時と押下時の切り替え方を確認しました。

作業

Elyx

Figma

pen.dev

デザインを編集する

デスクトップアプリ、テキストエディタ

ブラウザ、デスクトップアプリ

VS Code・Cursor 拡張、デスクトップアプリ

変更を共有する

`.elyx` を Git で管理、リンク共有

クラウド上で同時編集、コメント

JSON 形式の `.pen` を Git で管理、リンク共有

部品を再利用する

フレームを継承し、子要素を上書き

バリアントとプロパティを選択

元の部品を ID で参照し、子要素を上書き

外部の AI に編集を頼む

ファイルを直接編集し、CLI で検証

公式 MCP サーバーを通じて操作

MCP や CLI を通じて操作

実装へ渡す

CSS、トークン JSON、PNG を出力

Dev Mode で仕様を確認し、Code Connect で実装と対応づける

HTML・CSS や Tailwind を出力

### Figma の共同編集

Figma で画面を詰めているとき、相手のカーソルが見えるのはやっぱり便利です。  
PM やデザイナーと同じプロトタイプを触りながら、気になった箇所をその場で指せます。

一方、実装を前のコミットに戻しても Figma の画面は当時の状態に戻りません。  
後で見比べられるように、プルリクエストには実装時に見ていたバージョンへのリンクを残しておきたいです。

### pen.dev と IDE の統合

pen.dev では既存の Web ページを取り込んで、VS Code や Cursor の中でレイアウトを編集できます。  
たとえばカードを横に 3 枚並べるとタイトルがどこで折り返すか、コードを開いたまま試せます。

配置を変えたら[エージェントにコードの修正を頼みます](https://docs.pen.dev/design-and-code/design-to-code)。  
自分ならまず、既存の Card コンポーネントを再利用しているかを差分で確認します。

### Elyx の CLI と React 連携

Elyx では `git diff` で変更箇所を読んでから、`elyx render` で通常時と押下時のボタンを別々に書き出しました。  
ボタン単体で描画できるので、プルリクエストに変更前後の画像を添えるときにも使えそうです。

既存の React コンポーネントはキャンバスに置けます。  
一方、[Elyx から書き出せるのは CSS、トークンの JSON、PNG](https://elyx.design/docs/editor/exporting-designs) です。  
描いた画面を React で実装する部分は、自分で書くかエージェントに頼むことになります。

## 料金と AI の利用制限

個人向けプランを月払いで比べてみました（2026 年 12 月 24 日時点）。

ツール

1 席あたりの月額

エージェントを使う場合の確認先

[Elyx](https://elyx.design/)

[Pro €20（税別）](https://elyx.design/#pricing)

[外部モデルの契約と接続方法](https://elyx.design/docs/ai/agents)

[Figma](https://www.figma.com/)

[Professional の Full 席 $20](https://www.figma.com/pricing/)

[MCP サーバー](https://developers.figma.com/docs/figma-mcp-server/)と[席種別の利用上限](https://developers.figma.com/docs/figma-mcp-server/rate-limits-access/)

[pen.dev](https://pen.dev/)

[Pro $20](https://pen.dev/pricing)

[接続手順](https://docs.pen.dev/getting-started/installation)と料金表の利用日数

チームで Figma の Full 席を使い続けながら pen.dev Pro を追加すると、月額は合わせて $40 です。  
併用するなら無料枠でどこまで試せるのか、特に普段使っている AI エージェントをつないだときの制限が気になります。

-   Elyx の CLI は無料で、今回のボタンも無料で描画できました。Claude Code や Codex を使う場合は各サービスの契約や料金が別途適用されます。
-   Figma は席の種類によって MCP の読み取り上限が変わります。AI 生成用のクレジットとは別枠なので、どちらの上限に達したかを確認する必要があります。
-   pen.dev の無料プランでエージェントを使えるのは **月 5 日** までです。自分の API キーや MCP を使った日も数えるので、月曜から金曜まで毎日少しずつ使うと 1 週間で使い切ります。

Elyx の[変更履歴](https://elyx.design/changelog)によると、リリース直後に共有機能の利用条件が変わっています。  
[利用規約の第 5 条](https://elyx.design/terms)でも、開発計画にある機能の提供は保証していません。  
目当ての機能が Coming soon なら、使えるようになってから課金でよさそうです。

## ボタンの定義と変更範囲

### Figma のバリアントとプロパティ

Figma の公式ヘルプにあるボタンの例です。

![Figma のボタンのバリアント名が Variant、Size、State、Icon の選択肢に対応する図](https://static.zenn.studio/user-upload/deployed-images/c242990fc4f516cae26b2c23.png?sha=ce8940d82bfe81c9fc97dd76f10f24105fed0d7d)  
_[Figma 公式ヘルプ「Create and use variants」](https://help.figma.com/hc/en-us/articles/360056440594-Create-and-use-variants)より。_

右側のパネルで Size を Large に固定したまま、State だけを Default から Pressed に切り替えられます。

### `.pen` の参照と上書き

![pen.dev 公式の例。round-button を参照し、descendants で子のラベルを Cancel に変更している](https://static.zenn.studio/user-upload/deployed-images/61d79a64542e3abcc1a45502.png?sha=437aee0766045ce4ac4f2738a8f97235332f5c26)  
_[pen.dev 公式「The .pen Format」](https://docs.pen.dev/for-developers/the-pen-format)の上書き例。_

公式の例では `ref` で `round-button` を参照し、`descendants` で `label` の文言を「Cancel」に変えています。  
この ID なら、どの部品のどこを変えたのかすぐ分かります。

pen.dev は ID や参照を直接書き換えるより、[アプリや MCP、CLI を使った編集を勧めています](https://docs.pen.dev/for-developers/the-pen-format)。

そこで pen.dev のデスクトップ版を開いて、MCP 経由でボタンを 3 つ作ってみました。  
元の部品は Primary です。  
そのインスタンスを 2 つ作り、色と文字だけを変えて押下時の Pressed と赤い Danger にしました。

Danger を MCP の `Get` で読んだ結果がこれです。

```
{
  "id": "b95FO4",
  "type": "ref",
  "ref": "CX5AG",
  "fill": "#DB2639",
  "descendants": {
    "vns04": { "content": "Danger" }
  }
}
```

`CX5AG` が Primary の ID で、`vns04` はその中のラベルの ID です。  
公式の例では `round-button` という ID だけで参照先が分かりましたが、今回の JSON は元の部品と見比べてようやく読めました。

### pen.dev で角の半径を変更した結果

通常時と押下時の Primary だけ角の半径を 4px にして、Danger は丸いまま残したい。  
まず pen.dev の MCP で元の Primary の半径を変えました。  
`base` には Primary の ID `CX5AG` が入っています。

```
Update(base, { cornerRadius: 4 })
```

![変更前、Primary を変更した直後、Danger だけ戻した後。中段では3つとも角が小さくなっている](https://static.zenn.studio/user-upload/deployed-images/3b4487cc1415ce4dacf0c78a.png?sha=06b1275c5764fddcf18deaeca7da6936e042e7df)  
_pen.dev で各段階のボタンを書き出して並べたもの。Pressed は押下時の見た目を表すインスタンスです。_

中段では Pressed と一緒に Danger まで変わっています。  
上の JSON で Danger が上書きしているのは塗りとラベルだけで、角の半径には Primary の値をそのまま使っていました。

下段では Danger にだけ元の半径を指定しました。

```
Update(danger, { cornerRadius: 28 })
```

もう一度 `Get` で確認すると、Danger に `"cornerRadius": 28` が加わっていました。  
これで狙いどおりの形になりました。  
次に全ボタンの角を変えるときは、Danger で上書きした値 `28` を忘れないようにしたいです。

### Elyx のボタンを差し替えたときの Git 差分

Elyx 1.0.3 の付属サンプルでは、角の半径を変える前にログインフォームからボタンを参照する仕組みを調べました。  
Primary を Danger に差し替えたときの `git diff -U1` の出力です。

```
diff --git a/design/blocks/authForm.elyx b/design/blocks/authForm.elyx
index 134e461..8a4e86a 100644
--- a/design/blocks/authForm.elyx
+++ b/design/blocks/authForm.elyx
@@ -54,3 +54,3 @@ content = frame {
 
-  signInButton = frame : Button.mediumPrimary {
+  signInButton = frame : Button.mediumDanger {
     width: 100%,
```

![左が元の黒いボタン、右が赤い Danger に切り替えたボタン。どちらも Sign in と表示される](https://static.zenn.studio/user-upload/deployed-images/9a5bd01e85abc83f94589a48.png?sha=e994804c4adac7404e4d1dcbb9e3bd2dfd60c7e3)  
_左は変更前、右は変更後。どちらも同じフォームを Elyx CLI で描画した。_

赤くなったのはボタンだけで、「Sign in」の文字も幅も変わっていません。  
変更した 1 行には色も文字も幅も出てきません。

### フォーム側で指定する幅とラベル

変更前の `design/blocks/authForm.elyx` からボタンの定義を抜き出しました。

```
  signInButton = frame : Button.mediumPrimary {
    width: 100%,

    mediumLabel {
      contents: strings.actions.signIn
    }
  }
```

幅の `100%` も「Sign in」の文字列もフォーム側で指定しています。  
1 行目の参照先を差し替えても、その下の指定は残ります。  
フォームから `mediumLabel` の文言を変える書き方は、公式の `.pen` の例で `label` を上書きしたのとそっくりです。

### `.elyx` のバリアントと継承

`design/controls/button.elyx` を開くと、import のすぐ下にバリアントの一覧があります。

```
@variants(
  mediumPrimary,
  mediumDanger,
  mediumPressed,
  mediumPrimaryPressed,
  mediumDangerPressed,
  mediumIcon,
  mediumClose,
  mediumPrimaryRounded,
  mediumPlainIcon
)
export medium = frame {
```

基本形の `medium` に対して、押下時のボタンや閉じるボタンなど 9 つの派生形があります。  
名前を見て、`mediumPrimaryPressed` は `mediumPrimary` を継承しているものだと思っていました。  
実際の宣言を並べてみます。

```
mediumPrimary = frame : medium {
mediumDanger = frame : medium {
mediumPrimaryPressed = frame : medium {
```

3 つとも直接 `medium` を継承していました。  
これなら `mediumPrimary` だけを変更しても、押下時のボタンには反映されないはずです。

### Elyx で角の半径を変更した結果

`mediumPrimary` にだけ `corner-radius: 4px,` を追加しました。  
pen.dev と同じように、通常時と押下時の Primary に加えて、形を変えたくない Danger も並べました。

![上段は変更前。中段は通常時だけ角が小さくなり、下段では押下時もそろう。右列の Danger は変わらない](https://static.zenn.studio/user-upload/deployed-images/eea7d0b1c6475a050b2d8619.png?sha=6f0466fbde7a36e780c07ebee482b388a9203bd9)  
_左から通常時の Primary、押下時の Primary、比較用の Danger。中央の列は押下用の定義を直接描画しました。_

中段では Primary の両端が押下時だけ丸いままです。  
`elyx tree` で継承後の `cornerRadius` を見ると、通常時は `4.0`、押下時はトークン `radius.full` の値 `999.0` でした。

共通の親 `medium` で半径を変えると、今度は Danger にも影響します。  
そこで押下時の定義にも同じ 1 行を追加しました。  
上段と下段の差分は次の 2 行です。

```
diff --git a/design/controls/button.elyx b/design/controls/button.elyx
index c6ffbd9..e045584 100644
--- a/design/controls/button.elyx
+++ b/design/controls/button.elyx
@@ -65,2 +65,3 @@ export medium = frame {
 mediumPrimary = frame : medium {
+  corner-radius: 4px,
   left: 1132px,
@@ -110,2 +111,3 @@ mediumPressed = frame : medium {
 mediumPrimaryPressed = frame : medium {
+  corner-radius: 4px,
   left: 1132px,
```

これで通常時と押下時は両方 `4.0`、Danger は `999.0` のままです。

押下時の形が違う中段でも `elyx diagnostics` はエラー 0 件、警告 0 件でした。  
通常時と押下時で角がそろっているかは画像を並べて確認しました。

プルリクエストにはこの 3 列を全部載せたいです。  
ログイン画面だけでは押下時の修正漏れが見えず、Primary だけでは Danger まで変わっても気づけません。

### 部品の参照関係と変更範囲

通常時の Primary だけを編集した時点で、どのボタンの角が変わったかを比べます。

変更した部品

通常時

押下時

Danger

pen.dev で作った Primary

変わった

変わった

変わってしまった

Elyx のサンプルの `mediumPrimary`

変わった

変わらなかった

そのまま

pen.dev では自分で Pressed と Danger の両方から Primary を参照するように作りました。  
Elyx のサンプルでは 3 つとも `medium` を直接継承しているので、通常時の Primary を変えてもほかの 2 つには影響しません。  
今回の結果だけで製品ごとの挙動の違いとは言えません。

ツールを比較するつもりが途中から自分の部品の作り方をレビューしていました。  
次に pen.dev で作るなら、通常時と押下時で共有したい指定を Primary にまとめて、Danger は別の部品にします。

## Elyx のバリアントと Storybook の Story

`@variants` の一覧を見て思い出したのが、Storybook の `Button.stories.tsx` です。

たとえば、架空の React ボタンでこんな Story を書いたとします。

```
export const Primary = {
  args: { tone: 'primary', children: 'Sign in' },
}

export const Danger = {
  args: { tone: 'danger', children: 'Sign in' },
}
```

[Storybook の args](https://storybook.js.org/docs/writing-stories/args) を変えると、同じコンポーネントに違う値を渡して描画できます。  
部品の作者がどの状態に名前を付けて残したか、ファイルを開けば分かるところが Elyx の例と似ています。

### 押下状態の再現

上の 2 件はどちらも通常時の例です。

CSS の `:active` で形が変わるボタンなら、Story に `Pressed` と名前をつけても押下状態にはなりません。  
実際に押すか、押下状態を再現する仕組みが必要です。

Elyx のサンプルでは `mediumPrimaryPressed` を指定するだけで押下時のデザインを描画できるので、先ほどの 3 列の画像を作るのは楽でした。  
実際のアプリでボタンを押したときも同じ形になるかは、今回の画像からは分かりません。

### Danger の色の定義

Danger の赤をどこで指定しているか調べるなら、上の Story では `tone` を受け取る React コンポーネントを見に行きます。  
Elyx のサンプルでは `mediumDanger` の中に指定がありました。

```
  border[0].color: colors.palette.red50,
  fill[0].linear-gradient.stops[0].color: colors.gradients.dangerTop,
  fill[0].linear-gradient.stops[1].color: colors.gradients.dangerBottom,
```

枠線とグラデーションの両端に、それぞれ別のカラートークンを指定しています。

ボタン一つ追いかけてみると、状態の一覧を読むときは Storybook、ラベルを上書きするときは pen.dev、画面に置いたボタンの見た目を切り替えるときは Figma を思い出しました。

コードを書く身としては、`mediumPrimaryPressed` の継承元までテキストでたどれるのが楽しいところです。

## ダークモードとトークンの継承

変更前のサンプルに戻して、今度は CLI に `--context appearance=dark` をつけてみます。

![左はライト表示で黒いボタン、右はダーク表示で白いボタン。ロゴのグラデーションは共通](https://static.zenn.studio/user-upload/deployed-images/28ebda0f57ad131458bca53e.png?sha=3dd3e4fd1b1eb79c8ffa6b1094b114c779dc5d0e)  
_同じファイルを既定の設定と `--context appearance=dark` で描画。_

黒いボタンが白くなりました。  
入力欄も背景も変わっていますが、上の丸いロゴは同じ色のままです。

`tokens/colors.dark.elyx` の冒頭を、コメントを省いて抜き出しました。

```
import "tokens/colors.elyx" as colors

@context(appearance="dark")
file {}

export darkTheme = tokens : colors.theme {
  base: rgb(8.61%, 8.61%, 8.61%),
```

ボタンの定義にあった `:` がここでも出てきます。  
`darkTheme` は `colors.theme` を継承し、ダーク表示で変えたい色を上書きしています。

「ボタンの色を変えたい」という依頼だけでも、このサンプルには 3 か所の修正候補があります。

-   **この画面だけ**なら、フォームで選ぶボタンを変える。
-   **Danger 全体**なら、通常時と押下時の両方の定義を見る。
-   **ダーク表示の配色全体**なら、色のトークンとその参照先を見る。

Elyx の検証を手元で再現する

Elyx 1.0.3 で検証しました。  
次のコマンドで作業用フォルダを作り、付属サンプルのログインフォームをライトとダークの両方で描画できます。

```
elyx --create elyx-demo --sample-project
cd elyx-demo
elyx tree design/blocks/authForm.elyx --depth full
elyx render design/blocks/authForm.elyx --scale 2 --no-annotations -o light.png
elyx render design/blocks/authForm.elyx --scale 2 --no-annotations --context appearance=dark -o dark.png
```

赤いログインボタンを描画したときは `design/blocks/authForm.elyx` のコピーに最初の Git 差分を適用しました。

角の半径を検証するには、サンプルのルートで次のコマンドを 3 回実行します。  
`stage` の値は変更前が `before`、通常時だけ変更した段階が `first`、押下時も変更した段階が `fixed` です。

```
stage=before
file=design/controls/button.elyx
elyx diagnostics "$file"
for ref in mediumPrimary mediumPrimaryPressed mediumDanger; do
  elyx tree "$file" --ref "$ref" > "$stage-$ref.json"
  elyx render "$file" --ref "$ref" --scale 4 --no-annotations -o "$stage-$ref.png"
done
```

## どれを選ぶか

チームで画面を決めるなら、今のところ Figma を使い続けます。  
既存の Web ページを取り込んで実装の横でレイアウトを試すなら pen.dev を選びます。  
個人開発で次にやってみたいのは、Elyx でデザインと実装を同じプルリクエストに出すことです。

Figma から移行するなら、まずボタン一組で試します。  
[Elyx に取り込むとバリアントが分かれる場合がある](https://elyx.design/docs/get-started/importing-from-figma)ので、見た目に加えて通常時と押下時の関係をどこまで引き継げるかも確認したいです。

Figma は AI をキャンバスへ、pen.dev はキャンバスを IDE へ、そして Elyx はデザインをテキストへ持ち込んだ。

デザインファイルを Git で管理できて、差分が読めて、Claude Code や Codex が直接編集できる。しかも既存の React コンポーネントまでキャンバスに置ける。

いや、これめちゃくちゃおもろくないですか？

Sketch を作った人たちが、AI 時代にもう一度デザインツールを作ったら、独自言語まで作っちゃった。

こういうの大好きです。