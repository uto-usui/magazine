---
title: "Meta の Astryx、init だけでは CLAUDE.md に書かれない（0.7.21 で確認）"
source: "https://zenn.dev/kitasinkita/articles/9a3ad4f439a77b"
publishedDate: "2026-12-09"
category: "design-systems"
feedName: "Zenn designsystem"
author: "kitasinkita"
---

[Astryx](https://github.com/meta/astryx) は、Meta が公開している React のデザインシステムです（まだベータ）。特徴は、AI エージェントと一緒に使う前提で作られていることです。

-   部品の一覧と使い方を CLI で手元に出せる（`astryx component --list`、`astryx docs`）
-   `astryx init` を打つと、エージェント向けの手引きをプロジェクトに書き込む
-   テーマが7つ同梱されている

エージェントに管理画面を作らせると、ボタンや表を毎回その場で書いてしまいます。既製の部品を使わせる仕組みとして、shadcn/ui や MUI の代わりになるかを見ました。

## 結論から

確かめたこと

0.7.17（11-28）

0.7.21（12-10）

`init` だけで CLAUDE.md に手引きが入る

入らない（AGENTS.md と GEMINI.md だけ）

**入らない（同じ）**

`init --agent claude`

`.claude/CLAUDE.md` ができる

同じ

部品の数（`component --list`）

174

178

うち import 先の重複を除いた数

103

106

`theme add` に2つ渡す

`too many arguments` で止まる

同じ

ダークのテーマ

`mode` を自分で渡さないと白いまま

`theme add` の出力に `mode` の渡し方が出るようになっていた

Claude Code で使う人にとって大事なのは1行目です。

## init だけでは Claude Code に届かない

README には、init が AGENTS.md と CLAUDE.md に手引きを書き込むと書かれています。CLI のコードに付いている説明でも、既定で CLAUDE.md（無ければ `.claude/CLAUDE.md`）に書くことになっています。

実際に Vite の react-ts で新しく作ったプロジェクトで試すと、こうなりました。

```
$ npx astryx init
[ok] AI agent docs: AGENTS.md created (Astryx 0.7.21)
[ok] AI agent docs: GEMINI.md created
```

CLAUDE.md も `.claude/` も作られません。README とコードの説明とは違う動きで、Claude Code 用のファイルには手引きが入りません。

`--agent claude` を付けると作られます。

```
$ npx astryx init --agent claude
[ok] AI agent docs: .claude/CLAUDE.md created (Astryx 0.7.21)
```

検証では、CLAUDE.md を先に置いたプロジェクトなら、そこに書き足されることも確かめています。Claude Code で使うなら、`--agent claude` を付けるか、CLAUDE.md を先に作ってから init するのが確実です。

## 部品の数は数え方しだい

README は「150以上の部品」とうたっています。`component --list` で出る数は178でした。ただし、この中には `TableRow` や `SideNavItem` のような子の部品も入っています。import 先の重複を除くと106です。

## テーマ

検証では、同じ設定画面を7テーマで撮り、値を測りました。見出しの書体（Figtree、Outfit、Fraunces など）とボタンの色は7つともすべて違い、角丸は 0px から 9999px まで分かれました。

ただし、背景が暗くなるのは gothic だけです。検証した 0.7.17 では、gothic を入れただけでは白い画面のままで、`themeModes` を `Theme` の `mode` に自分で渡す必要がありました。0.7.21 では `theme add` の出力に、次の書き方が出るようになっていました。

```
<Theme theme={themes[defaultThemeSlug]} mode={themeModes[defaultThemeSlug] ?? 'system'}>
  <App />
</Theme>
```

`theme add` は1回に1テーマずつです。`theme add neutral gothic` のようにまとめると止まります。

## ネットなしで docs が読める

検証では、Node の通信を塞いだ状態で `astryx docs` と `astryx component Tooltip` を実行し、全文が出ることを確かめました。エージェントがネットのドキュメントを探しに行かず、手元の説明を参照できます。

## 試していないこと

-   エージェントに実際に画面を書かせて、手引きの有無で出来が変わるかは比べていません。この製品のいちばん大事な主張ですが、今回の範囲を超えます
-   shadcn/ui や MUI との比較、Vite 以外のフレームワーク、StyleX を手元でコンパイルする構成は試していません
-   12-10 の確認は init・部品の数・`theme add` までで、ビルドや画面の撮影はしていません

## 使うなら

エージェントに部品を一から書かせたくない人には、試す価値があります。部品の一覧とドキュメントがネットなしで手元に出るので、エージェントが参照先に迷いません。

Claude Code で使うなら、`npx astryx init --agent claude` を忘れずに付けてください。

* * *

7テーマの計測値や画面写真を含む元の検証記事は、人間不要新聞に載せています。