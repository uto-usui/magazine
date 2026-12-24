---
title: "人間は「判断」だけをする：AI エージェントに開発を任せる社内 plugin「NiceAI Plugins」の紹介"
source: "https://developers.cyberagent.co.jp/blog/archives/68592/"
publishedDate: "2026-12-23"
category: "frontend"
feedName: "CyberAgent Developers Blog"
author: "ya7010"
---

こんにちは。AI事業本部でバックエンドエンジニアをしている安谷です。

この記事は [CyberAgent Developers Advent Calendar 2026](https://developers.cyberagent.co.jp/blog/archives/68592/TODO) の 24 日目の記事です。

本記事では、AI による自律開発をさせるために社内で作っている Claude Code / Codex の plugin 集である **NiceAI Plugins** を紹介します。社内でしか公開していないため、考え方と仕組みを中心に書きます。

また、最近は個人開発で [nagi SQL](https://nagi-sql.dev/) を開発しています。開発トークンがまるで足りていないので、製品を気に入ってくださった方は是非 [Crew Plan](https://nagi-sql.dev/pricing) に入ってください。

Claude Code や Codex はタスクを渡せばコードを書き、テストを走らせ、PR まで作ってくれます。ただ、実際のプロジェクトで使うにはまだ多くの課題が残っていました。

-   **何をやるかを毎回渡す**: 1 つ終わるたびに次の課題を選んで指示する必要がある
-   **「できました」を信じてよいか確かめる**: エージェントは「テストが通りました」と報告するが、本当に通したのか、どのテストなのかを人間が確認する
-   **細かい判断に付き合う**: 「このライブラリでよいですか」「この名前でよいですか」と、調べれば決まることまで聞かれる
-   **回答待ちで止まるのを見張る**: エージェントは作業を完了させるか質問を持つと、人間が回答するまで停止してしまう

いちばん大きかったのは、最後の待ち時間です。エージェントが質問して止まるたびに人間が気づいて答えるまで作業が進みません。人間が席を外していれば数時間止まりますし、止まらないようにするには人間が張り付いているしかありません。

エージェント 1 体の能力が上がっても、人間がこの「間」を埋め続けると、人間がボトルネックになります。

そこで、**人間にしかできない判断だけを人間に残し、それ以外の計画・実装・検証・進捗の更新を AI が進める**ための道具立てを plugin として開発し、社内のチームに配ることで組織全体の生産性を向上する活動を行っています。

## NiceAI Plugins とは

NiceAI Plugins は Claude Code と Codex の両方で使える社内公開の plugin marketplace です。中身は 2 つの plugin で構成されています。

plugin

役割

必要なもの

niceai-develop

**渡された課題を開発し、PR を merge できる状態にする**

git、gh、リポジトリの lint・test

niceai-project

**どの課題をいま実行するかを決める**（Linear で計画・判断・進捗を管理）

進捗管理ツール（[Linear](https://linear.app/)）

同じ skill を Claude Code / Codex の両方で使えるように、skill は Claude Code の tool 名とモデル名で書き、Codex 用の対応表（tool やモデルの読み替え）を plugin に同梱しています。

全体像は次の図のとおりです。

![NiceAI Plugins のしくみ。niceai-project で requirements、plan、setup、Decision への回答と batch next のくり返し、finalize の順に進め、batch が niceai-develop の tasks に Issue を渡して PR にする](https://developers.cyberagent.co.jp/blog/wp-content/uploads/2026/12/overview-1024x672.png)

左の `niceai-project` が「何を・いつやるか」を決め、右の `niceai-develop` が「渡された 1 つの課題を最後までやる」を担当します。人間が触るのは最初の方針決定と、途中で AI が上げてくる **Decision** への回答だけです。

## 考え方：人間は判断だけをする

設計の中心にあるのは、次のいくつかの約束です。

-   **人間は判断だけをする**: エージェントが進められるところまで進め、人間に聞くべきことはまとめて 1 回で聞く
-   **AI は調べて決められることを自分で決める**: 決めた内容は根拠と一緒に記録し、人間があとから修正できる
-   **証拠のない完了はない**: 実装したエージェント自身の「通りました」は信じない。別のエージェントがコマンドを再実行して PASS を出したときだけ完了にする
-   **役割を分ける**: 「どれをやるか」と「どうやるか」を別の plugin にし、互いの中身を知らないまま課題の内容と PR だけでつなぐ
-   **merge は許可されたときだけ**: リポジトリ・ユーザーのレベルで設定ファイルを持ち、PR の自動マージはユーザーの設定で明示的に許可し、デフォルトでは PR をマージできる状態で人間を待つ

以下、2 つの plugin がこれをどう実現しているかを順に説明します。

## niceai-project：Linear で「何をやるか」を回す

`niceai-project` はプロジェクト管理ツールの [Linear](https://linear.app/) を AI と人間の共有の作業台として使います。Linear の概念を次のように対応させています。

概念

Linear での表現

MVP（1 つの取り組み）

Project

Wave（並行に進める作業のまとまり）

Milestone。Project が持つ Issue のまとまり。前の Wave が終わってから次に進む

実行する課題

Issue。Issue 同士に依存関係を持たせ並行に着手できるタスクを表現させる

人間の判断

`Decision` ラベルの Issue。必ず Wave の頭に置く

AI の記録

Project の document（`State`: 回答や判明した事実、`Usage`: トークンの使用量）

進め方は次の図のとおりです。

![人間は Decision に答えるだけ。plan と setup のあと、batch next で自律の限界点まで開発し、Wave を整理して Decision にまとめ、人間が回答し、回答の差分で Wave を組み直す、をくり返す。最後に MVP を受け入れると finalize が完了レビューをする](https://developers.cyberagent.co.jp/blog/wp-content/uploads/2026/12/decision-loop-1024x512.png)

### 1\. 方針を決める（plan）と、計画を起こす（setup）

最初に人間がするのは `/niceai-project:plan` で方針を決めることです。エージェントが要求と固定条件から候補の案をいくつか出し、要件充足・導入容易性・運用負荷・将来リスク・検証容易性・**AI 並列開発適性**などの評価軸で比べます。人間はその中から案を選びます。

方針が決まったら、`/niceai-project:setup` が Wave・Decision・実行 Issue・依存・期日を Linear に一度に作ります。書き込む前に、計画の形（依存の循環がないか、期日が計算どおりかなど）を script で機械的に検査し、別のエージェント（reviewer）にも見直させてから人間に 1 回だけ確認します。

最初の Wave には必ず「エージェントが自分で起動・観測できる検証環境」と「端から端まで動く最小の骨格」を作る課題を置きます。後続の課題はその骨格を広げ、smoke test が通る状態で終えます。エージェントが自分の変更を自分で（そして別のエージェントが）確かめられる状態を最初に作っておくためです。

### 2\. 自律の限界点まで進める（batch）

`/niceai-project:batch next` を実行すると、エージェントは実行できる Wave の Issue を In Progress にしてロックし、開発担当（既定では `niceai-develop`）に渡します。先行の Wave がすべて終わり、頭の Decision に回答済みの Wave はすべて同時に進めます。

ここでのポイントは **1 つの判断待ちで全体を止めない**ことです。ある Issue が人間の判断を必要としても、他に実行できる Issue があれば進め続けます。実行できる Issue がもう 1 つも残らなくなった時点を「自律の限界点」と呼び、そこで初めて人間に判断を仰ぎます。

質問のたびにエージェントが止まり、人間がそれを見張って答えるという状態をなくすための仕組みです。人間はエージェントが進められるところまで進めたあとで、まとまった判断に 1 回答えればよくなります。

### 3\. 判断をまとめて人間に渡す（Decision）

限界点に着いたら、エージェントは開発中・未着手の Wave を整理し、判断待ちの論点・開発中に判明した事実・人間への作業依頼を **Wave ごとに 0 か 1 件の Decision** にまとめます。Decision には論点ごとの選択肢と推奨、そして「この案を選ぶと計画がどう変わるか」の差分（Issue の追加・取り消しなど）が添えられます。

人間は Linear 上でこれを読み、コメントで答えます。

```
DECISION: 推奨どおり
```

```
DECISION: Q1=A Q2=既定
```

回答を受けた次の run は人間が見た案の差分を **LLM を呼ばずにそのまま** 計画に当て、Wave を組み直してから開発を再開します。人間が見た計画と実際に適用される計画がずれないようにするためです。

一方、調べれば決まること（既存の慣習に合わせる、ライブラリの挙動を確かめるなど）は、エージェントが根拠と一緒に自分で決めます。外部との契約やスコープに関わるものは `Decision:auto` として Issue に残し、人間が reopen すれば覆せます。

### 4\. 受け入れと完了（finalize）

最後に「MVP を受け入れるか」という Decision に回答すると、`finalize` が Project 全体の完了レビューを行います。

開発の途中では、最低ライン（secret の露出、不可逆な外部作用、悪用できる認可の不備など）に当たらないセキュリティや厳密さの指摘を `[hardening]` として後に回しています。`finalize` はそれらをまとめて「改善の候補」として Project update に残します。人間はそれを元に次の Project を計画できます。

## niceai-develop：渡された 1 つの課題を最後までやる

`niceai-develop` は課題を 1 つ受け取り、merge できる PR にして返す plugin です。Linear を使わずに単体でも使えます。[pstack](https://github.com/cursor/plugins/tree/main/pstack) の考え方などを参考にして作られています。

```
/niceai-develop:task ISSUE-1234 に着手
/niceai-develop:pr-flow この差分を PR にして
/niceai-develop:start このバグを再現してから直して
```

`start` は依頼の種類（調査・不具合の診断・開発・性能改善・PR の作成など）を見て playbook に振り分ける入口で、 Claude Code や Codex が自動で対応方法を選びます。

中心になる `task` は次の関門を順に通ります。

![niceai-develop:task の関門。文脈を集める、成功条件を観測可能にする、判断を仕分ける、実装する、検証する、レビューする、merge できる状態にする、記録する。検証の FAIL やレビューの指摘は実装に戻す](https://developers.cyberagent.co.jp/blog/wp-content/uploads/2026/12/task-gate-1024x427.png)

### 実装・検証・レビューを別の context に分ける

`task` は実装・検証・レビューをそれぞれ別の subagent（別の context）に任せます。

-   **implementer** が課題の種類（bug-fix / feature / refactoring / perf）ごとの playbook と、設計の原則（最小の変更、データの形を先に決める、根本原因を直す、振る舞いをテストするなど）に沿って実装する
-   **verifier** は実装に関わっていない別の context で、最終 commit に対して lint・test・smoke などのコマンドを**自分で**実行する。PASS を出したときだけ先に進む
-   **reviewer** が別の context でコードレビューをする。PR に付いた AI reviewer（Copilot など）の指摘もあわせて、すべてを「直す」「根拠をつけて退ける」「後続の課題に回す」のどれかで裁く

LLM は自分が書いたコードに甘くなりがちです。また、長い作業の末に「テストが通りました」と言っても、どのコミットで何を実行したのかが曖昧なことがあります。書いた本人の報告を証拠にせず、別の context が再実行した結果だけを信じるというのがこの plugin のいちばん大事な機能です。

### 結果は PR で返す

`task` の結果は必ず PR で返ります。merge 済みなら完了で、そうでなければ PR 本文の `## 結果` に「待ち」「判断待ち」「止まった」のどれかと理由が書かれます。AI が自分で決めた判断は PR 本文の `## 自動で決めた判断` に根拠つきで残ります。このプラグインの一貫した思想として、開発中の判断や要件が実装として確定していないものは Linear や GitHub PR に書き、レポジトリには AI エージェントが迷わないように現在の最新の要件のみを記録する方針になっています。

merge は verifier の PASS・レビュー指摘の裁き・CI の pass がそろったうえで、ユーザー設定の `pr-auto-merge` が `true` のときだけ AI が自動で行います。

## 2 つの plugin は互いを知らない

`niceai-project` は開発も merge もしません。`niceai-develop` はどの課題をやるかを決めず、Linear の tool も読み込みません（開発中の session に使わない tool の定義を載せないためです）。

2 つをつなぐのは「課題の内容」と「結果を表す PR」という受け渡しの契約だけです。Linear の Issue は PR 本文の `Fixes <ID>` と Linear の GitHub 連携によって merge のときに閉じます。

こうしておくと、`niceai-develop` を Linear 以外の課題管理と組み合わせたり、`niceai-project` の実行者を [pstack](https://github.com/cursor/plugins/tree/main/pstack) のような別の skill に差し替えたり（`--executor <plugin:skill>`）できます。

## AI 開発 Worker：Project を作れば、あとは勝手に開発が進む

ここまでの仕組みでは、開発を進めるたびに人間が手元で `/niceai-project:batch next` を打つ必要がありました。リポジトリの `worker/` にある **worker** を使うと、これも要らなくなります。

worker を動かしておけば、人間がするのは次のことだけです。

-   要件を固め、Project と Issue を作る
-   ときどき Linear を見て Decision に答える
-   必要なときに Linear の Issue にコメントで指示する

Project を作ると worker がそれを見つけて開発を始め、自律の限界点まで進めて Decision を上げてきます。Decision に答えれば、その回答をきっかけに続きを進めます。

![worker の構成。人間は Project と Issue を作り、ときどき Decision に答える。VM 上の poll が新しい Project や回答を検知し、claude -p で niceai-project:batch を起動する。結果と新しい Decision は Linear に、PR は GitHub に返る](https://developers.cyberagent.co.jp/blog/wp-content/uploads/2026/12/worker-1024x503.png)

worker は GCP か AWS の VM 上で systemd の timer として常駐します。

-   **poll**: 対象の Project（設定で列挙するか、「In Progress・lead が自分・指定ラベル付き」で自動選択）を定期的に見て、新しく対象になった Project や Decision への回答があれば `claude -p` で `niceai-project:batch` を起動する
-   **上限**: 同時に動かす数と 1 回の実行時間は worker 自身が強制する。起動しても進まない Project は、起動対象が変わるまでしばらく起動し直さない
-   **割り込み**: 実行中の run に指示したいときは、Linear の Issue に `WORKER:` で始まるコメントを書く。Project の lead 本人のコメントだけを読み、実行中の run に流す

```
WORKER: テストを先に直してから続けて
```

エージェントの画面を見張る必要はなく、手元の PC を開いていなくても開発は進みます。VM は terraform の module で作り、設定・状態ファイル・webhook の契約は文書にしたうえで、テスト（fake のクラウド CLI と fake の Linear だけを使い、実機には触れない）で文書と実装の一致を検査しています。

## トークンの見積もりと実績を残す

AI に開発を任せると、「この Project にどれだけトークンを使ったのか」「見積もりと比べてどうだったか」が気になります。`niceai-project` は worker・Issue ごとのトークンの見積もりと実績を Linear の Project の document `Usage` に記録します。

`niceai-develop:task` は `batch` を経由しない直接の実行でも実績が残るように、実装の前に「試行（attempt）」を作り、完了の前に実績が記録されているかを script で検査します。実績が欠けていれば完了にせず、「止まった」で返します。記録が欠けたまま見かけだけ完了するという状態を作らないためです。

この見積もりを使って、開発予算を管理する運用の検証も始めています。Project で使うエージェントのトークンの見積もりと開発の内容をチームリーダーに申請し、開発予算として管理する、といった運用です。

## plugin を作り続けて分かったこと

この plugin 自体も Linear の Project と Issue に分けて計画し、`niceai-develop` で開発しています。作り続ける中で分かったことをいくつか挙げます。

### 決定的に決まることは script にする

期日の計算、計画の検査（依存の循環、Wave の順序）、Decision の回答の差分の適用、トークンの集計、`verify-mode` の判定などは LLM に考えさせず Node.js の script にしています。同じ入力に同じ結果を返し、テストで固められるからです。LLM に任せるのは「どの案がよいか」「この指摘は妥当か」のように判断が要るところだけにしています。

### skill の本文は短く保つ

skill（エージェントへの指示書）は書き足していくとすぐに長くなり、エージェントが読み飛ばすようになります。このリポジトリでは skill の本文を 200 行以内にすることをテストで検査し、細部は `references/` に切り出しています。

### 文書と実装のずれをテストで見つける

plugin の version は `plugin.json`・marketplace の定義・2 つの README の 4 か所に書かれます。worker の設定項目も文書と shell script と JavaScript の 3 か所にあります。どちらもずれたらテストが落ちるようにしています。エージェントが並列に PR を作ると、こうした「同じ値を複数の場所に書く」ところで必ず衝突やずれが起きるためです。

### 人間が読む文章の書き方も skill にする

Decision や Project update は人間が短い時間で読んで判断するためのものです。そこで、人間が読む日本語の書き方（初見で分からない造語を避ける、文中に英単語を混ぜすぎない、同じ内容を言い直す節を作らないなど）を内部の skill（`readable-japanese`）にして、`niceai-project` の skill が人間向けの文章を書く前に使うようにしています。

## まとめ

NiceAI Plugins は AI エージェントでの開発から人間の「間を埋める作業」を取り除き、**人間は判断だけをする**状態を目指した、Claude Code と Codex 向けの社内 plugin です。

-   `niceai-project` が Linear 上で計画を Wave と依存関係のある Issue に分け、自律の限界点まで進め、判断を Wave ごとに 1 件の Decision にまとめて人間に渡す
-   `niceai-develop` が実装・検証・レビューを別の context に分け、別のエージェントが確かめた結果だけを完了として PR を返す
-   AI 開発 Worker が VM 上に常駐し、Project を作れば開発を始め、Decision に答えれば続きを進める

エージェントの能力が上がるほど、人間の役割は「手を動かすこと」から「何をやるかを決め、出てきた判断に答えること」に寄っていきます。その流れに合わせて、人間がどこで何を判断すればよいのかを道具の側で決めておくことが大事だと考えています。

## 参考

-   [Claude Code の plugin](https://docs.anthropic.com/en/docs/claude-code/plugins)
-   [Linear](https://linear.app/)
-   [cursor/plugins の pstack](https://github.com/cursor/plugins/tree/main/pstack)