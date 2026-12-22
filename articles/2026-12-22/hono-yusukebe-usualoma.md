---
title: "Hono メンテナの yusukebe さん・usualoma さんのスポンサーになりました"
source: "https://tech.layerx.co.jp/entry/hono-sponsorship"
publishedDate: "2026-12-21"
category: "engineering"
feedName: "LayerX エンジニアブログ"
author: "taketyan"
---

> **Note:** Full content could not be retrieved. [Read the original article](https://tech.layerx.co.jp/entry/hono-sponsorship)

コーポレートエンジニアリング室の [@yuya-takeyama](https://github.com/yuya-takeyama) です。年末はまた山手線を徒歩で一周したいなと考えています。

# Hono へのスポンサーについて

コーポレートエンジニアリング室では社内向けのアプリケーション開発において、できる限り使用技術を揃えるということを実践しています。AWS における構成や言語もそうですが、サーバーサイドの Web アプリケーションフレームワークも原則として Hono に統一しています。

使用技術を揃える・減らすことには様々なメリットがありますが、[サプライチェーンセキュリティに関する勉強会](https://flatt.connpass.com/event/395359/)の中でも以下のような話をしています:

![スライド「少ない技術の組み合わせで多くのことを実現する」。使用する言語、フレームワーク、ライブラリ、ツール、サービス、アーキテクチャと実装パターンを絞っている](https://cdn-ak.f.st-hatena.com/images/fotolife/t/taketyan/20261221/20261221125318.png)

[LayerX コーポレートエンジニアリング室におけるサプライチェーンセキュリティへの取り組み](https://speakerdeck.com/yuyatakeyama/supply-chain-security-at-layerx-corporate-engineering?slide=17)

使う技術が少なければ、脆弱性の情報を追う対象も更新の手間も減らせます。一方で、使っている技術ひとつひとつへの依存はそれだけ深くなります。私たちは複数のアプリケーションで Hono を利用しており、業務の一部は Hono に支えられていると言えます。そこで、日頃の感謝を込めて Hono の開発・メンテナンスを行う [yusukebe さん](https://github.com/sponsors/yusukebe)と [usualoma さん](https://github.com/sponsors/usualoma)のお 2 人のスポンサーになりました。

今回の支援は LayerX の OSS スポンサーシップ制度を利用したものです。同じ制度で、過去にも 2 名についてスポンサーを行い、現在も継続しています。

-   [pinact で実現する GitHub org 全体のサプライチェーンリスク対策 / そして感謝を伝えるOSSスポンサーシップへ](https://tech.layerx.co.jp/entry/github-supplychain-risk-and-sponsorship) (suzuki-shunsuke さん)
-   [fujiwara氏のGitHubスポンサーになりました](https://tech.layerx.co.jp/entry/2025/06/05/143125)

# コーポレートエンジニアリング室における Hono の利用について

コーポレートエンジニアリング室で開発する Web アプリケーションは、基本的に社内向けの公開となるためトラフィックは少ないです。そこで、コストを抑えるためにほとんどの場合サーバーサイドは [AWS Lambda](https://aws.amazon.com/lambda/) を選択しています。

典型的な構成は次のとおりです。CloudFront が画面の静的ファイルを S3 から返し、API へのリクエストは API Gateway を経由して Lambda 上の Hono アプリに渡します。

![CloudFront の Lambda@Edge で社員の認証・認可を行い、画面は S3 から、API は JWT Authorizer 付きの API Gateway 経由で Lambda 上の Hono アプリから返す SPA 構成](https://cdn-ak.f.st-hatena.com/images/fotolife/t/taketyan/20261221/20261221125322.png)

また、CloudFront に置いた Lambda@Edge で認証・認可を行います。社員は Microsoft Entra ID でサインインし、そのアプリへの権限を割り当てられた人だけがアクセスできます。

API Gateway では JWT Authorizer で Entra ID が発行したトークンを検証します。Lambda 上の Hono アプリは検証済みのトークンからロールなどを読み取り、割り当てられた権限によってできることを変えています。

最近は AI エージェントとして動作する機能を持ったアプリケーションも開発しており、その場合は [Amazon Bedrock AgentCore Runtime](https://docs.aws.amazon.com/bedrock-agentcore/latest/devguide/agents-tools-runtime.html) を利用しています。AgentCore Runtime 上のエージェントも、ざっくりいうと HTTP リクエストで入出力を行う Web アプリケーションです。そのため、ここでも Hono を使っています。

![SPA 構成に Lambda Durable Functions のワークフローと、AgentCore Runtime 上の Hono アプリを加えた構成](https://cdn-ak.f.st-hatena.com/images/fotolife/t/taketyan/20261221/20261221125326.png)

このようなアプリケーションでは、先ほどの構成に加えて [Lambda Durable Functions](https://docs.aws.amazon.com/lambda/latest/dg/durable-functions.html) でワークフローを制御し、AgentCore Runtime 上の Hono アプリケーションとして AI エージェントを実行します。

# 終わりに

2026 年、OSS を取り巻く状況は大きく変わりました。ある程度のソフトウェアはコーディングエージェントによって誰でも作れるようになり、OSS の必要性についても様々な議論がありました。

確かにそういったやり方が有効な範囲は急速に広がっています。ですが、Web アプリケーションフレームワークのような基本的な仕組みには脆弱性への対処など、長期的・継続的なメンテナンスが必要です。それらを各自が個別に行うのは困難ですし、人類全体の投資効率としても無駄が大きいと考えます。

来年も、自分たちで作るかどうかも含めて状況に応じた技術選定を行い、OSS を利用する場合にはこのような形で還元していきたいと思います。

yusukebe さん、usualoma さん、いつも Hono をありがとうございます！

* * *

ちなみに、今回スポンサーした yusukebe さんと、以前からスポンサーしている suzuki-shunsuke さんにもご登壇いただく「[AI Coding Meetup #4](https://layerx.connpass.com/event/413119/)」を今夜 19:00 から開催します。ご興味があればぜひご参加ください。