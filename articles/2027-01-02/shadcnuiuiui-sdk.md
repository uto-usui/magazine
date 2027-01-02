---
title: "shadcn/uiが採用した新しいヘッドレスUIライブラリ「UI SDK」とは"
source: "https://zenn.dev/katsumata/articles/ui-sdk-with-shadcn-ui"
publishedDate: "2026-12-29"
category: "design-systems"
feedName: "Zenn designsystem"
author: "Katsumata"
---

## はじめに

UI SDKは、Vercel Labsが2026年11月に公開したヘッドレスUIライブラリです。  
コンポーネントの状態管理とアクセシビリティ対応（キーボード操作、フォーカス管理、aria属性）を提供します。  
さらに、画面上のコンポーネントをAIエージェントに読ませ、操作させるための仕組みも備えています。  
2026年12月にはshadcn/uiのプリミティブ（コンポーネントの状態管理とアクセシビリティ対応を担うライブラリ）として選べるようになりました。  
Vue向けのNuxt UIも、v5でUI SDKへ移行する方針を固めました。  
まだベータ版ですが、複数のUIライブラリが採用を進めているので、今のうちに把握しておく価値があります。

この記事では、UI SDKの機能を[公式ドキュメント](https://ui-sdk.dev/docs)に沿って説明します。  
あわせて、筆者が作った顧客管理のプロトタイプで、実際に動いた例と動かなかった例を紹介します。

![プロトタイプの操作。AIに「株式会社ミナトを顧客に登録して」と頼むと、会社名が入力され、ユーザーの承認のあとで登録される](https://static.zenn.studio/user-upload/deployed-images/40c0827cb4e4b81244700821.gif?sha=3d8b3255e4843587021f344e5246a4280844d1e5)

UI SDK（[公式サイト](https://ui-sdk.dev/)、[GitHub](https://github.com/vercel-labs/ui)）は、SelectやDialogといったコンポーネントの状態管理やインタラクション、アクセシビリティ対応に必要な実装を提供するヘッドレスUIライブラリです。  
開閉、選択、キーボード操作、フォーカス管理を担い、スタイルは持ちません。  
React、Vue、Svelte、Solid、Angular、Web Componentsに対応します。

[公式ドキュメントのCore](https://ui-sdk.dev/docs/core)によると、UI SDKは3つの要素で構成されます。

![UI SDKの3つの要素 · Behavior、Primitive、Framework Adapter](https://static.zenn.studio/user-upload/deployed-images/21ed0e7a73285dd3a5b838cd.png?sha=0273414730234d31cba426c4b6ea913c69f45845)

要素

役割

Behavior

フォーカス移動、選択、ポップアップなど、操作の単位ごとの実装。`@ui-sdk/core`の関数で、100以上ある

Primitive

状態（state）、操作（api）、部品（parts）を1つにまとめたコンポーネントの定義。`definePrimitive`でBehaviorを組み合わせて作る

Framework Adapter

Primitiveを各フレームワークの要素として描画する。`@ui-sdk/react`など

`@ui-sdk/react`には55種類のコンポーネントがあります。  
Date Picker、Number Input、Password Input、Treeなど、shadcn/uiにないコンポーネントも含みます。

現在はベータ版（0.1.0-beta.24）で、更新でAPIが変わる可能性があります。

## shadcn/uiとの組み合わせ

2026年12月3日のshadcn 4.24.0で、Base UI、Radix UI、React Ariaに続く4つめのプリミティブとしてUI SDKが加わりました（[PR #12942](https://github.com/shadcn-ui/ui/pull/12942)、[Changelog](https://ui.shadcn.com/docs/changelog)）。  
shadcn/uiのサイトでは、UI SDKの選択肢にBetaのラベルが付いています。  
プロジェクトを初期化するときに、次のコマンドでUI SDKを選びます。

```
npx shadcn@latest init --base ui-sdk
```

### プリミティブ層だけがUI SDKに替わる

以下はshadcn/uiとUI SDKの関係です。

![2つの層の分担 · プリミティブ層とセマンティック層（筆者の整理）](https://static.zenn.studio/user-upload/deployed-images/3ff10207f9586df24082ee7e.png?sha=9ba8f71bc11b6025c279f56540bd7b7d2aba090b)

スタイルはshadcn/uiのまま、プリミティブ層だけがUI SDKに替わります。  
`components/ui/checkbox.tsx`を開くと、`@ui-sdk/react/checkbox`を読み込んでshadcn/uiのクラスを付けているだけです。

```
import { Checkbox as CheckboxPrimitive, CheckboxIndicator } from "@ui-sdk/react/checkbox"

function Checkbox({ className, ...props }) {
  return (
    <CheckboxPrimitive className={cn("peer size-4 rounded-[4px] border ...", className)} {...props}>
      <CheckboxIndicator>
        <CheckIcon />
      </CheckboxIndicator>
    </CheckboxPrimitive>
  )
}
```

## AI向けのアクセシビリティ

UI SDKは、コンポーネントの名前、現在の値、実行できる操作を、AIエージェントにデータとして渡します。  
AIエージェントは画面の画像やHTMLを解析せず、このデータを読んでコンポーネントを直接操作します。  
この仕組みがAgent Bridgeです。  
ブラウザで`createAgent`を1回呼ぶと、ページ上のUI SDKのコンポーネントが登録されます（[Get Started](https://ui-sdk.dev/docs/agents/connect-an-agent)）。

できることは、読ませる、操作させる、制限するの3つに分かれます。

### 読ませる

`snapshot`は、登録されたコンポーネントの一覧を返します。  
各コンポーネントについて、識別子（`ref`）、種類、名前（`label`）、現在の値、実行できる操作（`actions`）が入ります。

```
{
  "ref": "c1",
  "component": "input",
  "label": "顧客名",
  "value": "株式会社アトラス",
  "actions": ["setValue", "clear"]
}
```

`query`は、Selectの選択肢のような、コンポーネントの中身を調べます。

`label`は、`<label>`要素やaria属性から決まるアクセシブルネームです。  
スクリーンリーダーが読み上げる名前を、AIエージェントも識別に使います。  
同じ名前のコンポーネントが複数ある場合、`label`だけでは操作対象を特定できず、操作は失敗します。  
その場合は、`snapshot`が返す`ref`で対象を指定します。

![スクリーンリーダーとAIエージェントに届くもの · アクセシブルネームと、AIエージェント向けの指定](https://static.zenn.studio/user-upload/deployed-images/ba0a6fbd838f7a6c3e20618f.png?sha=3a9e1c0dfa243f4d9d4b616e29164cf2c0c26c12)

スクリーンリーダーとAIエージェントに共通する情報には、名前のほかに、コンポーネントの種類、現在の値、状態があります。  
違うのは、情報の取得と操作の方法です。  
スクリーンリーダーはブラウザのアクセシビリティツリーから情報を取得して読み上げ、操作はユーザーがキーボードで行います。  
AIエージェントは`snapshot`のデータを読み、`act`で操作します。  
後で述べる承認や非公開の指定は、AIエージェント向けに別に行います。

### 操作させる

`act`は、入力、選択、ボタンを押すといった操作を順に実行します。  
対象は`ref`か`label`で指定し、複数の操作を1回にまとめられます。

```
await agent.act({
  steps: [
    { ref: "顧客名", action: "setValue", args: ["株式会社アトラス"] },
    { ref: "都道府県", action: "setValue", args: ["大阪府"] },
  ],
})
```

閉じたタブやアコーディオンの中にあるコンポーネントは、`act`が開いて探します。  
途中の操作が失敗するとそこで止まり、それより前の操作は適用されたままです。

操作できるのは、UI SDKのPrimitiveで描画されたコンポーネントだけです。  
素の`<a href>`やNext.jsの`Link`は`snapshot`に入らないので、AIエージェントにたどらせたいリンクは、UI SDKのButtonの`render`に`Link`を渡して描画します。

### 制限する

どこまでAIエージェントに任せるかは、アプリケーション側で決めます（[Permissions](https://ui-sdk.dev/docs/agents/connect-an-agent/permissions)）。

決めたいこと

使うもの

操作ごとに許可するか拒否するか

`createAgent`の`allow`コールバック

実行の前にユーザーの承認が要るコンポーネント

`data-agent-confirm`属性

AIエージェントに公開しない領域

`data-agent-hidden`属性

AIエージェントは入力できるが、値は読めない欄

`data-agent-secret`属性

`data-agent-confirm`属性には、そのコンポーネントが何をするかを説明する文を書きます。

```
<Button type="submit" data-agent-confirm="入力した内容で顧客を登録します">
  登録
</Button>
```

`allow`を指定しない場合、この属性の付いたコンポーネントへの操作は拒否されます。  
`allow`を指定すると、操作の実行前に`allow`が呼ばれ、この文が渡されます。  
アプリケーションは`allow`の中で確認ダイアログを出し、ユーザーの答えを返します。  
`allow`が無条件に`true`を返す場合、ユーザーの承認なしに操作が実行されます。  
WebMCP経由では、`createAgent`の`allow`とは別に、`registerTools`にも`allow`を渡します。

`data-agent-secret`属性を付けた欄は、AIエージェントが入力はできますが、入っている値は`"[redacted]"`としか読めません。  
パスワード、カード番号、ワンタイムコードの欄は、属性を付けなくても同じ扱いです。

### 公式ベンチマーク

[公式のベンチマーク](https://ui-sdk.dev/docs/agents#benchmark)では、プロジェクト設定画面を編集して保存するタスクを、Base UIで作った同じ画面と比べています。  
Base UIの画面はAIエージェントがブラウザツール（アクセシビリティツリーを読んでクリックと入力）で操作し、UI SDKの画面はAgent Bridgeで操作します。  
Reactでは、Base UIの17回のツール呼び出し・291.1kトークン・56秒に対し、UI SDKは2回・21.8kトークン・13秒でした。  
エージェントはClaude Code上のSonnetで、各3回の中央値です。  
UI SDKの画面をブラウザツールで操作した場合は、他のライブラリと同程度の結果だったと報告されています。  
このベンチマークが示しているのは、UI SDKの描画性能ではなく、Agent BridgeによるUI操作の効率です。  
Vercel Labs自身が1つの画面と1つのタスクで測った結果で、筆者は再実行していません。

## AIでUIを操作する2つのパターン

AIエージェントがAgent Bridgeを呼ぶ経路は2つあります。  
アプリ内のAIから呼ぶAI SDK経由と、外部のAI製品から呼ぶWebMCP経由です。  
どちらも、最後は`createAgent`で画面を操作します。

![Agent Bridgeを呼ぶ2つの経路 · AI SDK経由とWebMCP経由](https://static.zenn.studio/user-upload/deployed-images/4e2ee3360c00d70a2f6fa0cf.png?sha=8f75e5467ec44569084a89bbe8cd6e007594839f)

AI SDK経由

WebMCP経由

AIの接続

アプリのサーバーからLLMのAPIを呼ぶ

外部のAI製品（ChatGPTのデスクトップアプリなど）がブラウザから呼ぶ

AIへの指示

アプリのシステムプロンプトで書ける

書けない（AIが受け取るのはツールの名前・説明・入力スキーマだけ）

ツール

`snapshot`・`act`・`query`に、アプリ独自のツールを足せる

`registerTools`が`snapshot`・`act`・`query`を登録する。WebMCPの仕様ではアプリ独自のツールも登録できる（プロトタイプでは未実施）

設定

AI SDKで、ツールの呼び出しをブラウザに送る

`registerTools(agent, { allow })`を1回呼ぶ

AI SDK経由は、公式ドキュメントの[Run the Model on Your Server](https://ui-sdk.dev/docs/agents/connect-an-agent/run-on-your-server)の構成です。  
サーバーはUI SDKの`agentTools`をAI SDKの`streamText`に渡し、LLMがツールを呼ぶと、ブラウザが`agent`の対応するメソッドを実行して結果を返します。

WebMCPは、Webページが自分のツールをブラウザに登録し、AIエージェントに使わせる仕様です（[W3C WebML Community Groupの提案](https://github.com/webmachinelearning/webmcp)）。  
MCPのサーバーや通信は使いません。  
2026年12月の時点ではChromeとEdgeで試験的に提供されており、SafariのWebKitは反対の立場です。  
UI SDKの[`registerTools`](https://ui-sdk.dev/docs/agents/connect-an-agent/webmcp)は、この仕様で3つのツールを登録する関数です。

## プロトタイプで試した結果

業務アプリの画面でAgent Bridgeがどこまで使えるかを確かめるために、UI SDKとshadcn/uiで架空の顧客管理のプロトタイプを作りました。  
顧客の一覧・登録・編集、予定の登録、売上の集計を、画面の右のチャットからAIエージェントに頼めます。  
たとえば「株式会社ミナトを顧客に登録して」と頼むと、AIエージェントが入力欄を埋め、「登録」を押す前に承認ダイアログを出し、ユーザーが許可すると保存します。

![顧客の登録の画面と、右のAIのパネル。「株式会社ミナトを顧客に登録して」と頼むと、会社名が入力され、登録ボタンを押す前に承認を求める表示が出ている](https://static.zenn.studio/user-upload/deployed-images/384e20f2ad87fbfdb0aaa8c2.png?sha=277e20629bce30934b283d7bc3add0bdc5502193)

役割

使ったもの

コンポーネントの状態管理、アクセシビリティ対応、Agent Bridge

@ui-sdk/react 0.1.0-beta.24

スタイル

shadcn/ui（`--base ui-sdk`）

AIとの通信

AI SDK 7.1.0、@ai-sdk/react 4.0.195

モデル

openai/gpt-5-mini（AI Gateway経由）

フレームワーク

Next.js 16.4.6、React 19.3.1

試したこと

AI SDK経由

WebMCP経由

日本語の依頼から入力欄を探して値を入れ、Selectで都道府県を選ぶ

できた

できた（4つの欄）

閉じたTabsの中の入力欄に入力する

できた

未確認

「株式会社」の付かない顧客名を指摘してから入力する

できた（システムプロンプトの指示による）

対象外

「登録」の前に承認ダイアログを出し、許可で保存、拒否で停止

できた

できなかった

「12月の売上を表にして」で表と図を返し、CSVとPDFで保存

できた（AI SDKで定義したアプリ独自のツール）

対象外

AI SDK経由では、入力から承認、保存までをチャットだけで進められました。

WebMCP経由では、ChatGPTのデスクトップアプリから、画面を読む、選択肢を調べる、4つの欄に入力するまでは動きました。  
承認の付いた「登録」は、ユーザーの答えを待つ間にChatGPTの側でタイムアウトになり、登録されませんでした。  
今回の検証環境（ChatGPTのデスクトップアプリ、2026年12月）で確認した事象で、他のWebMCPクライアントでも同じかは確かめていません。  
筆者は、承認を省くのではなく、承認処理とツールの応答を分ける設計が要ると考えています。  
この設計はまだ実装していません。

## 他のヘッドレスUIとの違い

### React以外でも使える

shadcn/uiで選べるRadix UI、Base UI、React Ariaは、React専用です。  
複数のフレームワークに対応した[Ark UI](https://ark-ui.com/)も、AngularとWeb Componentsには対応していません。  
UI SDKは6つすべてで使えます。

React

Vue

Svelte

Solid

Angular

Web Components

Radix UI・Base UI・React Aria

○

－

－

－

－

－

Ark UI

○

○

○

○

－

－

UI SDK

○

○

○

○

○

○

UI SDKでは、状態管理とアクセシビリティ対応の実装が`@ui-sdk/core`に1度書かれていて、各フレームワークのパッケージはそれを使ってコンポーネントを描画します。

### 独自の構造のコンポーネントにも使える

![Radix UI・Base UIとUI SDKの違い · 独自のコンポーネントを作る場合](https://static.zenn.studio/user-upload/deployed-images/d2dab08b1c141bbedae41167.png?sha=6f70f7e1e10889987e3177d72ecc21c2cea85b12)

Radix UIやBase UIは、DialogやSelectのように、ライブラリが決めたコンポーネントごとに状態管理とアクセシビリティ対応を提供します。  
パーツの構成もライブラリが決めているので、この状態管理とアクセシビリティ対応を使えるのは、ライブラリが決めた構造の中だけです。  
カンバンやタイムラインのようにライブラリが提供していないコンポーネントは、キーボード操作、フォーカス管理、aria属性を自分で書くことになります。  
Ark UIでは、[Zag.jsのステートマシン](https://ark-ui.com/docs/guides/custom-machine)を自分で書けば、Ark UIと同じ仕組みで組み込めます。

UI SDKは、コンポーネントに組み立てる前の実装を、`@ui-sdk/core`の関数（Behavior）として公開しています。  
フォーカス移動、選択、ポップアップ、ドラッグ＆ドロップなどがあり、[`definePrimitive`](https://ui-sdk.dev/docs/core/kernel/define-a-primitive)で、自分で決めた構造のコンポーネントに組み合わせられます。  
[公式ドキュメントのCore](https://ui-sdk.dev/docs/core)も、既製のコンポーネントにない例として、カンバンボードやタイムラインを挙げています。

公式ドキュメントの[Compose Behaviors](https://ui-sdk.dev/docs/core/compose-behaviors)は、星で評価を付けるRatingを例にしています。  
次のコードはその抜粋です。

```
import { createChange, definePrimitive } from "@ui-sdk/core"

const rating = definePrimitive({
  name: "rating",
  // options、state、syncは省略
  api: (context) => {
    const change = createChange(context)
    return {
      rate: (value, event) => change("value", value, { reason: "item-press", event }),
    }
  },
  slots: (slot) => ({
    root: slot({ /* 省略 */ }),
    star: slot({
      role: "radio",
      press: ({ api, key }, event) => api.rate(Number(key), event),
      // 省略
    }),
  }),
  agent: { actions: ["rate"] },
})
```

`root`と`star`というパーツの名前と構成は、作る側が決めています。  
各パーツのロール、フォーカスの方式、押したときの動作も定義の中で宣言し、足りないものはTypeScriptのエラーで分かります。  
Reactでは、`createParts`でこの定義からコンポーネントを作ります。

```
import { createParts } from "@ui-sdk/react/primitive"

const { Root: Rating, Star: RatingStar } = createParts(rating, { root: "div", star: "button" })
```

定義は`@ui-sdk/core`だけで書くので、React以外のFramework Adapterでも描画できます。  
公式ドキュメントに載っているコード例はReactのものです。

こうして定義したコンポーネントは、AIエージェントからも操作できます。  
AIエージェントが呼べる操作は、定義の`agent`キーで指定します。  
上の例では`snapshot`に`actions: ["rate"]`と出て、使う側がツール定義を書き足す必要はありません。  
`agent`キーは実験的（experimental）な機能です（[The Agent Key](https://ui-sdk.dev/docs/agents/connect-an-agent/your-components)）。

スタイルは、shadcn/uiのクラスとデザイントークンで付けられます。  
shadcn/uiのコンポーネントと同じデザイントークンを使い、AIエージェントからも操作できる独自のコンポーネントになります。

## 今後の展望

![プリミティブ層がUI SDKの場合のshadcn/ui（筆者の予想）](https://static.zenn.studio/user-upload/deployed-images/ad1ed896ec464a3e4c5f65d1.png?sha=456cbde8e9412936add320fdc1571697475d25a4)

UI SDKがプリミティブ層になることで、shadcn/uiがReact限定でなくなる可能性が高まります。  
プリミティブ層がReact専用のライブラリである間は、他のフレームワークへの移植で、状態管理とアクセシビリティ対応を担うライブラリから選び直す必要がありました。  
UI SDKは各フレームワークで同じ状態管理とアクセシビリティ対応を提供するので、セマンティック層のクラスはそのまま使えます。  
実際に、shadcn/uiのSolid移植のsolid-uiは[PR #247](https://github.com/stefan-karger/solid-ui/pull/247)でUI SDKに対応しました（2026年12月3日マージ）。  
Vue移植のshadcn-vueにも、UI SDK対応の要望（[issue #2050](https://github.com/unovue/shadcn-vue/issues/2050)）がBacklogにあります。

UI SDKを採用する動きは、shadcn/ui以外にもあります。  
Vue向けのNuxt UIは、v5でReka UIからUI SDKへ移行する方針を[Discussion #7534](https://github.com/nuxt/ui/discussions/7534)で固め、[draft PR #7621](https://github.com/nuxt/ui/pull/7621)で作業を進めています。

## まとめ

UI SDKは、コンポーネントの状態管理とアクセシビリティ対応を提供し、そのコンポーネントをAIエージェントに読ませ、操作させ、必要な範囲で制限できるヘッドレスUIライブラリです。  
アプリ内のAIからも、WebMCP経由で外部のAI製品からも操作でき、React以外のフレームワークと独自のコンポーネントにも適用できます。  
shadcn/uiのプリミティブに加わり、Nuxt UI v5も移行を進めています。  
ベータ版なので本番への採用は慎重に判断する段階ですが、shadcn/uiを使うチームは、今のうちに`--base ui-sdk`で試しておく価値があります。

## 参考リンク

2026年12月28日時点で、次のページと同梱ドキュメント（`node_modules/@ui-sdk/react/docs/`、0.1.0-beta.24）で確かめました。

-   [UI SDK（公式サイト）](https://ui-sdk.dev/)
-   [UI SDK: Agents（公式ドキュメント）](https://ui-sdk.dev/docs/agents)
-   [vercel-labs/ui（GitHub）](https://github.com/vercel-labs/ui)
-   [Introducing UI SDK（Vercelブログ、2026年11月12日）](https://vercel.com/blog/introducing-ui-sdk)
-   [Making the web agent-native with WebMCP（Vercelブログ、2026年12月15日）](https://vercel.com/blog/making-the-web-agent-native-with-webmcp)
-   [shadcn/ui: UI SDKの追加（PR #12942）](https://github.com/shadcn-ui/ui/pull/12942)
-   [shadcn/ui Changelog](https://ui.shadcn.com/docs/changelog)
-   [WebMCP（W3C WebML Community Group）](https://github.com/webmachinelearning/webmcp)
-   [Nuxt UI v5: UI SDK adoption（Discussion #7534）](https://github.com/nuxt/ui/discussions/7534)
-   [Nuxt UI: draft PR #7621](https://github.com/nuxt/ui/pull/7621)
-   [solid-ui PR #247](https://github.com/stefan-karger/solid-ui/pull/247)
-   [shadcn-vue issue #2050](https://github.com/unovue/shadcn-vue/issues/2050)
-   [Ark UI: Custom Machines](https://ark-ui.com/docs/guides/custom-machine)