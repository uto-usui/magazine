---
title: "AI による動作検証のための Semantics(identifier: ) 導入のすゝめ"
source: "https://developers.cyberagent.co.jp/blog/archives/68491/"
publishedDate: "2026-12-21"
category: "frontend"
feedName: "CyberAgent Developers Blog"
author: "wataru"
---

## はじめに

こんにちは。26 新卒入社でモバイルアプリのエンジニアをしている髙橋です。

この記事は [CyberAgent 26th Fresh Engineer’s Advent Calendar 2026](https://adventar.org/calendars/13146) の 22 日目の記事です。

ジャンプTOON の開発チームでは、日々の開発に AI を積極的に取り入れています。その取り組みの一つとして、今回は AI による動作検証のために Semantics(identifier: ) を導入した話を紹介します。

> この記事のまとめ
> 
> -   ジャンプTOON は Flutter 製で、iOS / Android とタブレットに対応しており、手動の動作検証は工数が大きい
> -   iOS と Android の実機やシミュレータ・エミュレータを操作できるツールには、mobilecli、mobile-mcp、e2e がある
> -   AI による動作検証では、OS のアクセシビリティツリー (AX) を基本とし、AX で判断できない場合に限ってスクリーンショットを使う
> -   操作対象と遷移先の画面を AX で特定できるように `Semantics(identifier: )` を付け、初回の導入で 616 件の識別子を定義した
> -   iPhone 17 Pro シミュレータで日時変更を、確認手段だけ変えて各 3 回実行した。AX 条件の総 token は約 3.9 万で、画像条件の約 36% だった。所要時間は 57 秒と 62 秒で差が小さかった

## 手動の動作検証に時間がかかる

ジャンプTOON は Flutter で作られており、iOS と Android の両方でリリースしています。タブレットサイズにも対応しているため、1 つの変更を確認するだけでも組み合わせが増えます。

-   OS: iOS / Android
-   画面サイズ: タブレット、一般的なスマートフォン、iPhone SE 3 のような小さい端末。サイズごとにデザインが異なる場合がある
-   ビルド: 実装後の挙動確認は基本的に debug ビルドでシミュレータやエミュレータで行うが、過去バージョンの挙動を確認してバージョン互換性を見たいときは、TestFlight や Firebase App Distribution で配られた release ビルドを使うため、実機で操作することになる

これらの組み合わせを手作業で確認するには時間がかかります。検証の負担を減らすため、AI がシミュレータ、エミュレータ、実機を同じ手順で操作できるツールが必要でした。

## 端末を操作するツール

iOS と Android の実機やシミュレータ・エミュレータを 1 つのツールで操作できる選択肢として、以下があります。どのツールを使うにせよ、AI が画面を正しく認識できることが前提です。

-   [mobile-mcp](https://github.com/mobile-next/mobile-mcp)
-   [mobilecli](https://github.com/mobile-next/mobilecli)
-   [e2e](https://github.com/e2e-inc/e2e)

AI が画面を認識する方法は、大きく 3 つあります。

方法

取れるもの

弱点

スクリーンショット

見た目そのもの

画像の読み取りと、操作座標・遷移結果の判断が必要

Flutter の semantics ツリー (VM service 経由)

label / identifier / 座標

VM service への接続が必要。release ビルドの実機では使えない

OS のアクセシビリティツリー (AX)

OS に申告された要素

名前などの手がかりが少ない要素は特定しにくい

アクセシビリティツリーは、画面上の要素の名前や役割、できる操作を、親子関係がわかる形で OS がまとめたデータです。たとえば iOS の VoiceOver は、この情報を使って「検索、ボタン」と読み上げ、ユーザーがそのボタンを操作できるようにします。端末操作ツールも同じ情報を参照できるので、AI は画面にどんな要素があるかをテキストで確認できます。 [Flutter のスクリーンリーダーの解説](https://docs.flutter.dev/ui/accessibility/assistive-technologies#screen-readers)

ジャンプTOON の動作確認では、画面の状態や操作対象をまず AX で確認します。スクリーンショットは token の消費が大きくなりそうなので、なるべく使わずに済ませたいと考えたためです。AX で判断できない場合に限り、スクリーンショットを使う方針にしています。

AX を採用したのは、開発中の debug ビルドに加え、TestFlight や Firebase App Distribution からインストールした release ビルドも同じ手順で操作したかったからです。たとえば、旧バージョンの挙動を、配布されたアプリで確認したいことがあります。OS が提供する AX は、release ビルドでも端末から取得できます。

### AX で操作対象を特定できない場合

当時、動作検証に使っていた mobilecli は、名前の手がかりがない要素や、`label` があっても `Other` などの対象外の型にあたる要素を、AX の一覧から除外していました。たとえば、ホームの検索アイコンは `label` も `identifier` も空だったため、一覧に出ませんでした。お知らせアイコンや広告の閉じるボタンも一覧からは特定できず、AI はスクリーンショットで位置を確認して、座標でタップしていました。

しかも座標は端末ごとに違います。検索アイコンは、シミュレータ (iPhone 17 Pro) では `(0.791, 0.103)`、実機 (iPhone 12) では `(0.784, 0.089)` でした。

AX を使った検証には、端末や表示文言が変わっても、操作対象と遷移先を同じ手順で特定できる手がかりが必要でした。

## Semantics(identifier: ) を付ける

検証手順では、操作する要素も遷移先も、文言や座標に頼らず識別子で指定するルールにそろえました。そのために、画面全体を包む Widget やボタン、入力欄に、`Semantics` の `identifier` で識別子を付けました。Flutter が識別子を OS に渡すので、検証では AX に含まれる識別子で要素を探せます。読み上げに使う `label` の文言が変わっても、検証手順では同じ識別子を使えます。

「結果」で取り上げる「現在日時変更」を例にすると、AI は開発者メニューの AX で `DeveloperCurrentDateTimeDebugItem` を探してタップします。タップ後の AX に `CurrentDateTimeDebugManualEntryTextField` が出れば、日時変更画面が開き、手入力欄が表示されたと判断できます。同じように、スクロールで目的の要素に到達したか、タスクの完了を示す要素が出たかも、AX の識別子で確認できます。

### 付けると何が変わるか

開発者メニューの「現在日時変更」は、もともと `TextButton` の中に `Text` を置いていました。現在の実装では、その `Text` を `Semantics` で包んで識別子を渡し、ボタン全体を `MergeSemantics` で包んでいます。

// 導入前
TextButton(
  onPressed: () => context.router.push(const CurrentDateTimeDebugRoute()),
  child: const Text('現在日時変更'),
),

// 現在の実装
MergeSemantics(
  child: TextButton(
    onPressed: () => context.router.push(const CurrentDateTimeDebugRoute()),
    child: Semantics(
      identifier: SemanticsIds.developerCurrentDateTimeDebugItem,
      child: const Text('現在日時変更'),
    ),
  ),
),

iPhone 17 Pro シミュレータで、識別子の導入前後のビルドから取得した AX の抜粋です。

\# 導入前 (2.16.0)
Button  '現在日時変更'

# 導入後
Button  '現在日時変更'  id=DeveloperCurrentDateTimeDebugItem

導入後も、役割は `Button` のままで、label も変わりません。そこに `id` が加わるので、AI は文言や座標に頼らず、識別子でこのボタンを指定できます。

Flutter は `identifier` を、iOS では `accessibilityIdentifier`、Android では `resource-id` として OS に渡します。Android 12 エミュレータの debug ビルドでも、iOS と同じ識別子で操作できることを確認しました。 [Flutter の identifier の API リファレンス](https://api.flutter.dev/flutter/semantics/SemanticsProperties/identifier.html)

### 付ける対象と命名

初回の導入では `SemanticsIds` に 616 件の識別子を定義しました。これだけの数を手作業で命名し、各 Widget に組み込むのは大変です。対象と命名ルールを決めておけば、識別子の候補出しやコードへの組み込みを AI に任せやすくなり、導入の負担を減らせます。

-   対象は、画面のルート、タップできる要素、入力欄、ダイアログやモーダルのルート、スクロール対象になるリストなど
-   命名は PascalCase で `<画面・機能名><要素名><種別>`。例は `HomeSearchButton`。種別の接尾辞は `Screen` / `Destination` / `Button` / `Dialog` / `Modal` / `TextField` / `Tile` など
-   label や l10n の文字列は identifier に使わない。文言の変更に引きずられないようにするため

固定の要素は定数で、リストの各行のようにデータに応じて増える要素は生成関数で定義し、どちらも `SemanticsIds` にまとめています。

繰り返し要素の identifier にはデータの ID を埋め込みます。検索結果のタイルには作品 ID、話リストのタイルには作品 ID と話 ID を使います。表示順の index や閲覧状態に依存しないので、並び替えや読了後も同じ identifier で同じ話を指定できます。同じ作品が複数のフィードに出る場合は、フィード ID や種別、公開日なども組み合わせます。

abstract final class SemanticsIds {
  // ルート (ボトムナビ)

  /// ボトムナビの「ホーム」タブ。タップでホーム画面に切り替える
  static const homeDestination = 'HomeDestination';

  // 話リスト

  /// 作品詳細・ビューワの話リストの各話タイル
  static String seriesEpisodeTile({
    required String seriesId,
    required int episodeId,
  }) => 'SeriesEpisode\_${seriesId}\_${episodeId}Tile';
}

直書き、未使用、説明の漏れ、定義の重複、命名違反を検出する検査スクリプトを、静的解析から呼んでいます。AI が識別子を探すときも、`SemanticsIds` のファイルで固定の値や生成時に必要な ID を確認できます。

### 実装でハマった点

`Semantics(identifier: )` でラップするだけのつもりが、いくつか落とし穴がありました。Flutter の semantics が子をまとめる仕組みを、widget test で semantics ツリーを出力して確かめながら進めました。

-   `InkWell` や `GestureDetector` でタップを受ける要素は、タップを受ける Widget を `Semantics(container: true, identifier: )` で包む
-   Material のボタンは、ボタンの `child` (`IconButton` では `icon`) に `Semantics(identifier: )` を置き、ボタン全体を `MergeSemantics` で包むと、identifier・label・tap が 1 つの node にそろう。包まないと、identifier の付いた子と、tap を受ける親の 2 つの node に分かれ、AX 上は子が `StaticText` に見える。子に別のボタンなど独立して操作する要素がある場合は、ボタン全体を `MergeSemantics` で包むのを避ける。両方の操作が 1 つの node にまとまり、VoiceOver や AX を使ったテストで内側の要素を個別に操作できなくなるため
-   Flutter 標準の `Semantics` では、`container: true` または `identifier` を指定すると、その要素用のノードができる。タップしない要素を包んだときに、中の `Text` の label がそのノードにまとまることがある。子の label を別のノードにするには `explicitChildNodes: true` を指定する。ジャンプTOON では、`container: true` と `explicitChildNodes: true` の組み合わせを `IndependentSemanticsContainer` にまとめ、ダイアログやリストなどで使っている。関連 API（[container](https://api.flutter.dev/flutter/widgets/Semantics/container.html)、[explicitChildNodes](https://api.flutter.dev/flutter/widgets/Semantics/explicitChildNodes.html)）
-   SnackBar の本文は identifier を付けると独立した node になるため、本文の `Semantics` に `liveRegion: true` も指定して読み上げを維持する

## 結果

### AX と画像で token と時間を比べた

同じ操作を、画面の確認手段だけ変えて比べました。タスクは「現在日時変更」です。日時を入力して保存し、再入場しても保持され、クリアすると空に戻ることを確認します。

「現在日時変更」は、アプリが参照する日時だけを変えるデバッグ機能です。1 日 1 回の利用制限や期間限定キャンペーンなど、日時に応じて変わる挙動を、実際に時間が経つのを待たずに確認できるため、デバッグでよく使います。

![開発者メニューから空の日時入力フォームを開き、日時を入力して保存すると、画面下部に「現在日時を変更しました」と表示される](https://developers.cyberagent.co.jp/blog/wp-content/uploads/2026/12/adventcalendar-2026-datetime-flow.png)

開発者メニューから日時を入力し、保存の確認メッセージが表示されるまでの流れ（画面はイメージ）

#### 計測条件

-   操作は両条件とも同じ共有スクリプトで行う。スクリプトは画面の中身を出力しない
-   違うのは確認の手段だけ。AX 条件では端末から取得した AX の一覧を、画像条件ではスクリーンショットを AI が読む
-   試行ごとに独立した Claude Code (Sonnet 5.5) のセッションを起動し、会話履歴は引き継がない
-   各 3 回、順番は AX、画像、画像、AX、AX、画像。使った手段の違反は、実行ログの検査で 0 件だった

指標 (3 回の平均)

AX

画像

全ての確認に成功

3 / 3

3 / 3

総 token (入力 + 出力)

約 3.9 万 (3.85〜3.99 万)

約 11.0 万 (8.5〜13.2 万)

ターン数

5

13

コスト

$0.023

$0.096

所要時間

57 秒 (55〜59 秒)

62 秒 (58〜65 秒)

うちスクリプトの実行

42.5 秒

40.3 秒

うちモデルの待ち時間ほか

14.6 秒

22.0 秒

#### 結果の補足

-   iPhone 17 Pro シミュレータで、Sonnet 5.5 を使って「現在日時変更」を各 3 回試した。操作を同じスクリプトに固定し、確認手段だけを変えた結果、AX 条件の総 token は約 3.9 万で、画像条件の約 36% だった。3 回の範囲は重ならず、コストは画像条件の約 4 分の 1 だった。探索的に操作する場合の差は計測していない。入力の大半は会話履歴のキャッシュ読み取りなので、ターン数が減るほど効く。画像条件は、確認のたびに撮影と読み取りが入る分だけターンが増えた。
-   識別子を付けると、それまで一覧に出なかった要素も表示されるため、AX 一覧の要素数や文字数は増える。今回の約 3.9 万 token は、識別子を付けた状態での計測値
-   時間の差は小さい。どちらも 40 秒ほどはスクリプトの起動・遷移待ちで、モデル側の差は約 7 秒だった。速度が優れるとまでは言えない

## 導入のすゝめ

これから `Semantics(identifier: )` を入れるなら、次の順番をおすすめします。

1.  実際に使うツールの AX 出力を確認し、操作対象や遷移先を文言や座標に頼らず特定できるかを調べる
2.  識別子を付ける対象と命名ルールを決め、チームで共有する。たとえば、画面のルートには `<X>Screen`、ボトムナビには `<X>Destination` を使う
3.  識別子の定数と生成関数を 1 か所にまとめ、検査スクリプトで直書きと定義の重複を検出する
4.  共通 Widget に `semanticIdentifier` の引数を足して通す。個別の画面に散らさない
5.  画面のルート、ボトムナビ、主要な CTA から始め、操作できる要素へ広げる

## 今後の展望

将来的にはリリース前の定型の通しテストや、実装後の QA 項目の動作検証のほぼ全てを AI に任せたいです。

今回追加した `identifier` は、自動検証で要素を指定するための値です。今後は、検索や目次などのアイコンボタンに `label` で読み上げ名を足し、VoiceOver でもボタンとしての役割が伝わるようにして、作品や話を探しやすくできないか検討したいです。

## おわりに

新しい画面やボタンを追加するたびに識別子を付け、UI を作り替えるときも命名をそろえるには手間がかかります。ただ、識別子があれば、AI は端末が変わっても同じ名前で操作し、目的の画面が開いたかまで確かめられます。

日々の動作検証を AI に任せて、人が操作をやり直したり結果を確認し直したりする手間を減らせるなら、識別子を整えておく価値は十分にあると感じています。

最後までお読みいただき、ありがとうございました！