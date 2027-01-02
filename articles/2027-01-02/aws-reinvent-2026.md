---
title: "AWS re:Invent 2026 のキーノート会場で新モデルの評価を回してきた"
source: "https://tech.layerx.co.jp/entry/aws-reinvent-2026-report"
publishedDate: "2026-12-29"
category: "engineering"
feedName: "LayerX エンジニアブログ"
author: "yuu2634"
---

> **Note:** Full content could not be retrieved. [Read the original article](https://tech.layerx.co.jp/entry/aws-reinvent-2026-report)

バクラク事業部 Platform Engineering 部 SRE グループの [uehara](https://x.com/m_on_yu) です。

2026年11月30日から12月4日までラスベガスで開催された「AWS re:Invent 2026」に、LayerX から私を含めた5人のエンジニア ([@kanny](https://x.com/kani_b), [@tak](https://x.com/tak848), [@giwa](https://x.com/shun_tak), [@pon](https://x.com/po3rin)) で参加してきました。

![](https://cdn-ak.f.st-hatena.com/images/fotolife/y/yuu2634/20261229/20261229153645.jpg)

弊社では2025年にも re:Invent へ参加しております。以下のレポートもぜひご覧ください。 [tech.layerx.co.jp](https://tech.layerx.co.jp/entry/2026/04/01/180843)

## はじめに

AWS re:Invent は AWS が主催する世界最大級のテックカンファレンスで、今年は2,900以上のセッションが行われました。

Keynote や技術セッションの他に、実際に手を動かして学ぶワークショップや競技型のイベント、参加者同士でディスカッションする Chalk Talk など、さまざまな形式が存在します。

その中でも、ワークショップや競技イベント、Chalk Talk は現地でのみ参加可能です。昨年に引き続き、現地参加ならではの体験を重視して参加してきました。

## re:Invent 2026 の発表

re:Invent 2026 で発表された新機能やセッションについては、公式サイトよりオンデマンド視聴が可能です。 [aws.amazon.com](https://aws.amazon.com/jp/events/reinvent/)

また、日本語のまとめとして AWS Black Belt Online Seminar の [2026 年 AWS re:Invent 速報](https://pages.awscloud.com/blackbelt-online-seminar-reinvent-recap-2026.html) に資料と動画が公開されています。

今回は弊社メンバが現地参加したイベントや得られた学びについてご紹介します。

## Agentic AI Jam - sponsored by NVIDIA

tak、ponの2人で、初日にNVIDIAがスポンサーをしているAgentic AI Jamに参加しました。

過去、国内でGameDayに参加したことがあったのと、直近ISUCONで完全自律のAIエージェントが優勝を果たしていたのもあり、薄々順番に問題を解いていく形式になることと、点数を取るという意味ではいかにエージェントが高速に回れる環境を作るかの勝負になることは感じていました。

正直最初少しだけエージェントに頼り切ることに少し躊躇して、抑え気味にしていた面もあったんですが、会場のリーダーボードを見るとすごい勢いでスコアを上げているチームがあり、やっぱそういう会ね！とスロットルを上げたのを覚えています。

おかげで問題を先にAIにといてもらいつつ、解説のHTMLを作ってもらってひたすら勉強をする時間になっていました。来年以降の競技性はどうなるんだろうと思う節はあったものの、結果的によい学びの機会にもなりました。ブラウザ操作などのチューニング不足でTOP3を逃してしまったのですが、NVIDIAのリュック・タンブラーなどの景品をいただくこともできて良かったです！ (tak)

![](https://cdn-ak.f.st-hatena.com/images/fotolife/y/yuu2634/20261229/20261229152419.jpg)

![](https://cdn-ak.f.st-hatena.com/images/fotolife/y/yuu2634/20261229/20261229152540.png)

## DevOps and Modernization Jam

12月3日に行われた二人チーム制の競技イベントです。AWS 上に構築されたアプリケーションの改善に取り組むもので、AWS DevOps Agent や Kiro を用います。

uehara と tak の2名で参加し、AI エージェントの力も借りつつ全チーム中2位となりました。前述の Agentic AI Jam の経験も活かし、エージェントを高速に動かすためのハーネス調整や、二人の役割分担を事前に決めたうえで臨みました。

同点の場合は回答先着順となっており、1位とは47秒差と惜しい結果でしたが、ガラストロフィーと2位カードをいただけました。3位チームも日本人の方々で、終了後に互いの戦略について意見交換できたのも良い思い出です。 (uehara)

> AWS DevOps Jam 2位！  
> 1位と47秒差だったので悔しいなり [#awsreinvent](https://x.com/hashtag/awsreinvent?src=hash&ref_src=twsrc%5Etfw) [#reinvent](https://x.com/hashtag/reinvent?src=hash&ref_src=twsrc%5Etfw) [https://t.co/TKmbdA10Bw](https://t.co/TKmbdA10Bw) [pic.twitter.com/x4MYAXXK6R](https://t.co/x4MYAXXK6R)
> 
> — yuu26 / えむおん (@m\_on\_yu) [2026年12月3日](https://x.com/m_on_yu/status/2128582317061124353?ref_src=twsrc%5Etfw)

## 参加メンバの声

re:Invent 2026 へ現地参加したメンバより、得られた学びや体験についてまとめました。

### @kanny

(@kanny: CISO)

LayerX では2回目、人生通算では11回目となった re:Invent。

今年も GameDay, Jam, Workshop など手を動かすものを中心に置きつつ、 Chalk Talk など現地でしかなかなか聞くことのできないセッションや、普段お世話になっているサービス開発者の方とお話する機会に参加していました。

AI 関連技術もさることながら、きちんと Compute, Database に関するアップデートを増やしてくれているのはとても嬉しかったです。Nitro Sandboxes, EBS Adaptive Volumes (と Multi-AZ Zone Volumes), DuckDB 版 Athena, Database cluster groups (Aurora MySQL) などのアツいアップデートは現地で試したり話を聞きに行ったりと、忙しい5日間でしたがじっくりと"浸かって"この先のことを考えられる素晴らしい機会になりました。

やはり re:Invent は何回行っても良いです。

### @tak

(@tak: バクラク事業部 契約管理開発チーム)

実はre:Invent 2026参加のちょっと前にアメリカ旅行をしていて、観光でラスベガスも通っていたんですが、こんな広大な土地でカンファレンスなんてどこでどうやるんだろうと思っていました。

実際イベントが始まり、各ホテルのこんなところにこんなたくさんのホールがあるのかとやはり驚き、想像以上の移動時間・徒歩量に打ちひしがれながらも、様々な勉強・そしてアウトプットができました。

キーノートでは現地の熱量を感じつつ、開発からプロダクト組み込みまで広く業務で取り組んでいるエージェント開発と、AWSの方向性の一致を肌で感じて自信がつきました。

また、AWSが新規のオープンウェイトモデル「Amazon Ergo」を発表した後、横に並んでいた3人で、社内Background Agent基盤haroですぐにLLMのコスト・精度評価を回しはじめたのは印象的でした。手元での簡易評価では他モデルに及ばない結果となりましたが、Expoの会場に早速Amazon Ergoのブースができており、Agentic Codingに特化しているというモデルの強みを教えてもらったことで納得できたのは現地ならではの体験だなと思いました。

![](https://cdn-ak.f.st-hatena.com/images/fotolife/y/yuu2634/20261229/20261229154210.png)

[tech.layerx.co.jp](https://tech.layerx.co.jp/entry/why-we-built-our-background-agent)

ワークショップやChalk Talk、各セッションはEven G2の会話アシスト機能にも大活躍してもらいました。目の前に字幕が出てくるだけでなく、理解の助けになる蘊蓄を差し込んでくれることでより勉強になりました。ただ、これだけのパワーでは、相手の言っていることはある程度理解できても、直接的な会話はまだまだ難しいなと感じました。次以降も是非行ってみたいなという気持ちと、次はもっと英語で会話できるようになりたい！という気持ちが交わっています。

![](https://cdn-ak.f.st-hatena.com/images/fotolife/y/yuu2634/20261229/20261229154226.png)

終盤に、Red team CTFのワークショップに参加しました。特に景品があるわけではないのですが、CTFということでflagを入力するとリーダーボードに反映され、順位が出るようになっていました。手法としては古典的で、入力とデータが混ざり合うことによるinjectionや、ガードレールの不備、第三者の出力を信頼するサプライチェーンアタック、egress制御の欠如による情報漏洩などの古典的且つ基本的な物でした。ただ、モデルが賢くなって解決する物、全くそうでないものなど様々あり、様々な対策の重要性を改めて感じました。ちなみに、Red teamということで、これもJamと同様Claudeのモデルを使って臨みましたが速攻Opus4.8へfallbackしました。ですが、結構な参加人数がいたもののリーダーボード上でサクッと1位になれて良かったです。

> Red TeamingのCTFワークショップしれっと一位になっていたー  
> 知見まとめねばー [pic.twitter.com/tzPw9Hrbw8](https://t.co/tzPw9Hrbw8)
> 
> — TAK (@tak848) [2026年12月4日](https://x.com/tak848/status/2128654379519726000?ref_src=twsrc%5Etfw)

re:Invent参加募集があり、手をあげて本当によかったなと思います。今回ラスベガスで得た学びやモチベーションをフルに生かして今後も最高のプロダクトを作っていきたいと思います！！

### @giwa

(@giwa: バクラク事業部 インテリジェンス開発チーム)

私は今回のre:Invent 2026では、AWSの開発者やPMに相談事を持ち込んで直接会話できるMeetupsセッション、プロダクト展示ブース、ホワイトボードに図解を書きながら解説してくれるChalk Talkセッションを中心に参加しました。

正直なところ、新しい情報というよりは、自分の考えとの答え合わせになる場面が多かったです。それでも、似たような悩みを持って取り組んでいる人が自分だけではなく、AWSのようなグローバル企業にもいるのだと感じられたのは良かったです。友達も何人かできて、お互いの国に行くときは連絡しようと約束しました。

AWSのアップデート情報は日本にいてもキャッチアップできますが、現地に行ったからこそ得られた気付き・発見・思考の深掘りがありました。参加して本当に良かったです！

### @pon

(@pon: バクラク事業部 契約管理開発チーム)

私はre:Invent 2026初参加でした！インフラエンジニア、SREじゃなくても行かせてもらえたのはありがたかったです！ 現場ではAI/MLとGPUまわりを中心に、ワークショップやChalk Talk、展示ブースを回りました。

KeynoteではAmazon Ergoが発表された瞬間に社内でベンチマークを回し、その結果についてExpoで尋ねることができました。

> 発表された瞬間にAmazon Ergoで社内ベンチ回してみたんだが、日本語弱いのと揺れ大きくない？
> 
> — pon / Hiromu Nakamura (@po3rin) [2026年12月1日](https://x.com/po3rin/status/2127881220784857482?ref_src=twsrc%5Etfw)

> EXPOで質問したところ、コーディングやAgentic用途に特化させたらしい。ドキュメント理解は弱いと。
> 
> — pon / Hiromu Nakamura (@po3rin) [2026年12月2日](https://x.com/po3rin/status/2127921960629998013?ref_src=twsrc%5Etfw)

Trainium／Neuronのワークショップでは実際に手を動かしながら分散学習やNeuronの開発まわりを触り、Redditのモデル最適化のセッションでは実サービスでの推論最適化の話を聞きました。ECSでGPUを複数ワークロードで共有する話（fractional GPU / NVIDIA MPS）も、GPUの利用効率をどう上げるかという自分たちの課題に直結していて面白かったです。

セッション発表がみなさん非常にうまく、スライドのデザインや話のテンポなど真似したいなと思いました。あと、Agentic AI Jamにも参加してNVIDIAタンブラーやリュックなどの景品をもらいました。

広告など街全体がテック一色になっており、ありえない規模のテックイベントに驚きました。現地で参加することによってめちゃくちゃ開発欲が高まりました。これは現地の熱を浴びたからこそだと思います。

### @uehara

(@uehara: バクラク事業部 SRE)

re:Invent は今回が初参加でした。カンファレンスの規模やセッション数に圧倒されましたが、社内メンバとの情報交換や muse などのパーソナルエージェントも活用しつつ計画を立て、業務に関連する領域を中心に学びました。

Keynote で発表された新機能にその場で触れたり、Amazon ECS 開発担当の方と直接話す機会など、現地参加ならではの経験が数多くありました。初日の Developer Keynote を間近の席で見ることができたのも良い思い出です。

![](https://cdn-ak.f.st-hatena.com/images/fotolife/y/yuu2634/20261130/20261130184949.jpg)

発表された内容としては、Amazon Aurora PostgreSQL Database Branching や Database cluster groups などデータベース周りの新機能、AWS Lambda MicroVMs、AWS IAM for agents などに注目しています。

また、ECS Managed Instances やマルチテナントのアーキテクチャ事例など、インフラ領域の知見を幅広くチェックしてきました。今後のプロダクト開発に役立ちそうなものも複数あり、これから実際に検証や活用を進めていく予定です。

## おわりに

LayerX にはエンジニアの海外カンファレンス参加を支援する制度があり、5人のメンバで re:Invent 2026 へ参加しました。今年は「AI エージェントを本番環境やプロダクト内で実行して実務を担わせる」というテーマに沿った内容や事例が中心でした。

バクラク事業部では、バックオフィス向け AI エージェントサービスを開発しております。今回の re:Invent 参加によって得られた知見をもとに、プロダクトを通じて価値提供へ繋げていきます。

## We are hiring!

バクラク事業部の SRE グループでは、AWS の最新技術も活用しつつ、パフォーマンス改善や開発プラットフォームの整備を通じてプロダクトの価値提供に貢献しています。少しでもご興味のある方はぜひお話させてください！

[jobs.layerx.co.jp](https://jobs.layerx.co.jp/opendoor/0cc0b754363d428eaca0f2d9922c941c/) [open.talentio.com](https://open.talentio.com/r/1/c/layerx/pages/52741)