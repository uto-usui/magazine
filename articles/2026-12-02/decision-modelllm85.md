---
title: "Decision Model導入記：LLM監視システム性能を向上させながらコストを85%削減するまでの話"
source: "https://developers.cyberagent.co.jp/blog/archives/67482/"
publishedDate: "2026-12-01"
category: "frontend"
feedName: "CyberAgent Developers Blog"
author: "LEE YUNSU"
---

こんにちは。AIオペレーション室でバックエンドエンジニアをしているユンスです。

この記事は [CyberAgent Developers Advent Calendar 2026](https://adventar.org/calendars/12887) の2日目の記事です。

本記事では、ピグパーティのAIボイス監視システムにMicrosoft-Decision-1を導入し、AI判定全体のコストを85%削減した取り組みを紹介します。従来システムの課題から、モデルの選定・検証、本番導入後の結果までをお伝えします。システム設計の詳細は[前回の記事](https://developers.cyberagent.co.jp/blog/archives/65422/)をご覧ください。

## ピグパーティとは？

**ピグパーティ**は、アバターを通じてユーザー同士が交流するアバターSNSです。2015年のサービス開始以来、累計ユーザー数は1,000万人を超えています。テキストチャットのほかに、ユーザーがパーティでボイスチャットをオンにすると、参加者同士が音声で会話できる**ボイスパーティ**機能を提供しています。

![ピグパーティの画面](https://developers.cyberagent.co.jp/blog/wp-content/uploads/2026/11/decision-blog-0.png)

## AIボイス監視システム

安心してボイスチャットを楽しめるよう、音声をテキストに変換し、AIが3段階で違反の可能性を判定しています。1次判定では違反の疑いがある発話を広く抽出し、2次・3次判定で誤検知を減らします。最終的な違反の判断は監視チームが行います。

![図1. 3段階の判定パイプライン](https://developers.cyberagent.co.jp/blog/wp-content/uploads/2026/11/figure-1-caption.png)

AIを活用して監視が効率化された一方、判定コストと性能には改善の余地がありました。

## 課題：1次判定にコストが集中

従来の監視システムでは、1次判定にgpt-5-miniを採用していましたが、AI判定コスト全体の約96%を1次判定が占めており、そのうち87%が出力トークンの費用でした。

これは、発話ごとに判定結果だけでなく、違反の理由と該当箇所もJSONで生成していたためです。しかし、1次判定の役割は2次判定に送るかどうかを決めることです。違反判定理由は後段で改めて生成するため、ここで文章を生成する必要はありません。

![図2. 導入前のAI判定コストの内訳](https://developers.cyberagent.co.jp/blog/wp-content/uploads/2026/11/figure-2-caption.png)

## 仮説：文章生成を判定専用モデルに置き換える

1次判定は、文章を生成せずに違反の可能性を判定するモデルに置き換えることで、見逃しを抑えながらコストを削減できるのではないかと考えました。

### Decision Modelとは

LLMアプリケーションには、文章を生成する処理のほかにも、問い合わせの送信先や呼び出すツール、次のステップに進むかどうかなど、決められた選択肢から答えを選ぶ処理があります。従来はこうした判断にもLLMが使われてきましたが、「はい／いいえ」だけが必要な場合でも答えを文章として生成するため、応答時間や出力トークンのコストが発生します。今回の1次判定も同じ状況でした。

**Decision Model**は、こうした判断を担うためのモデルです。自由な文章を生成する代わりに、あらかじめ定義した選択肢を評価し、アプリケーションが使える構造化された値を返します。文章生成や深い推論を担うLLMと組み合わせて利用できます。

Microsoftは紹介記事で、Decision Modelの活用領域として次の4つを挙げています。[※1](#note-1)

> **Classification:** Assign inputs to defined categories, such as customer intents or feedback themes.  
> **Routing:** Select a model, tool, destination or workflow from a set of options.  
> **Evaluation and verification:** Assess responses or inputs against specified criteria.  
> **Workflow control:** Decide whether to continue, retry, stop or send a case for review.

利用事例として、AI言語学習サービスのSpeakはOpenAIのDecisions APIをLLMの代わりに使い、アクション間の待ち時間を1.4秒から0.13秒に短縮したと報じられています。[※2](#note-2) また、TypeSafe AIは、Jack & Jill社がDecision Model「Jev」を候補者スクリーニングに導入し、品質を維持しながらコストを88%削減した事例を公開しています。[※3](#note-3)

今回の監視システムでは、違反の有無や種類の**Classification**と、2次判定に送るかを決める**Workflow control**にあたります。文章による理由の生成は後段のLLMに任せます。

### Microsoft-Decision-1の選定

候補として選んだ[Microsoft-Decision-1](https://techcommunity.microsoft.com/blog/azure-ai-foundry-blog/introducing-microsoft-decision-1-in-microsoft-foundry-for-decision-and-classific/4562742)は、Microsoft Foundryで提供されているパブリックプレビューのDecision Modelです。テキストのみを対象とし画像入力が不要だったこと、低コストであること、既存のAzure環境の同じリソースにデプロイできることから選定しました。

例として、1次判定では対象テキストと次の2つの質問を渡します。

質問

形式

内容

`is_violation`

はい/いいえ

個人情報や連絡先の交換を誘う内容が含まれているか

`violation_type`

選択

個人情報 / 出会い / その他 / 該当なし

同じ量の1次判定を処理した場合の比較は次のとおりです。

![図3. 1次判定モデルの比較](https://developers.cyberagent.co.jp/blog/wp-content/uploads/2026/11/figure-3-caption.png)

1次判定モデル

1件あたりの入力トークン

1件あたりの出力

1件あたりのコスト

応答時間（中央値）

gpt-5-mini（導入前）

100%

判定と理由の文章

100%

約8.3秒

Decision-1

約11%

文章出力なし

約1.8%

約0.3秒

出力トークンへの課金がなくなったことに加え、プロンプトを短い質問に変更したことで、入力トークンも約1/9になりました。

## 検証：見逃しと後段の負荷を確認する

1次判定で除外された発話は、後段のAI判定や監視チームによる確認に進みません。そのため、モデルの変更によって実際の違反を見逃す可能性があります。一方、疑わしい発話を多く送れば、後段のモデルのコストや監視チームの負担が増える可能性があります。

![図4. 見逃しと後段の負荷](https://developers.cyberagent.co.jp/blog/wp-content/uploads/2026/11/figure-4-caption.png)

そこで、監視チームが実際にOK/NGを判定した991件の発話を使い、本番環境と同じ判定条件で検証しました。確認したのは、実際に違反と判断された発話を1次判定で検出できる割合と、2次判定に送る発話数です。

![図5. 事前検証の結果](https://developers.cyberagent.co.jp/blog/wp-content/uploads/2026/11/figure-5-caption.png)

実際の違反を検出できた割合はgpt-5-miniとほぼ同等で、2次判定に送る発話数は8%減少しました。この結果を受け、本番導入を決めました。

## 結果：AI判定全体のコストが85%減少

本番導入後、AI判定全体のコストは85%減少しました。

### コスト（Azure実績）

![図6. AI判定コストの比較](https://developers.cyberagent.co.jp/blog/wp-content/uploads/2026/11/figure-6-caption.png)

区間

導入前

導入後

変化

1次判定

95.5%

1.2%

−98.8%

2次判定

4.2%

12.8%

約3.1倍

3次判定

0.3%

1.2%

約3.7倍

AI判定合計

100%

15.2%

−85%

1次判定のコストは98.8%減少しました。一方、事前検証の結果とは異なり、本番では2次・3次判定のコストが約3倍に増加しました。それでも全体では85%削減できたため、Decision-1の運用を継続しています。

## 導入を検討するときのポイント

Decision Modelは、大量の入力を決められた選択肢に分類する処理や、後段に精密な判定・人の確認がある1次選別に適しています。判定理由がその場で必要な場合や、1回の判定が最終決定になる場合は、別の仕組みも含めた検討が必要です。

-   **自社データで検証する：** 実際のデータで見逃しと後段に送る量を確認します。Microsoftも実データによる評価と確信度の検証を推奨しています。[※4](#note-4)
-   **判定理由の扱いを決める：** 今回は後段のLLMが理由を生成します。
-   **プレビューの利用条件とSLAを確認する：** Decision-1はパブリックプレビューです。[Azureプレビューの利用条件](https://azure.microsoft.com/en-us/support/legal/preview-supplemental-terms/)と適用されるSLAを確認してください。今回の設計では、Decision-1のエラー時はgpt-5-miniへフォールバックするようにしました。

## まとめ

1次判定をDecision-1に置き換えた結果、1次判定コストを98.8%、AI判定全体のコストを85%削減しました。

今回の事例では、各段階に必要な出力を見直し、文章生成が不要な判定に専用モデルを使うことで、システム全体のコストを改善できました。

## 注釈・参考資料

-   ※1 [Microsoft-Decision-1の活用領域](https://techcommunity.microsoft.com/blog/azure-ai-foundry-blog/introducing-microsoft-decision-1-in-microsoft-foundry-for-decision-and-classific/4562742#community-4562742-toc-hId-2046227194) [↩](#ref-1)
-   ※2 [TechCrunch：Decision Modelに関する記事](https://techcrunch.com/2026/10/22/openai-makes-its-jev-competitor-widely-available-as-decision-model-competition-heats-up/) [↩](#ref-2)
-   ※3 [TypeSafe AI：Jack & Jillの事例](https://typesafe.ai/blog/jack-jill-jev-case-study) [↩](#ref-3)
-   ※4 [Microsoft-Decision-1の評価と確信度の検証](https://techcommunity.microsoft.com/blog/azure-ai-foundry-blog/introducing-microsoft-decision-1-in-microsoft-foundry-for-decision-and-classific/4562742#community-4562742-toc-hId-929334205) [↩](#ref-4)
-   [前回の記事：数十万時間の音声を現実的なコストでLLMを用いて24時間監視するまで](https://developers.cyberagent.co.jp/blog/archives/65422/)
-   [Azureプレビューの利用条件](https://azure.microsoft.com/en-us/support/legal/preview-supplemental-terms/)