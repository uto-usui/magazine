---
title: "AIエージェントを全社で活用するために- Amazon Bedrock AgentCore による共通基盤の整備"
source: "https://tech.layerx.co.jp/entry/agentcore-mcp-platform"
publishedDate: "2026-12-17"
category: "engineering"
feedName: "LayerX エンジニアブログ"
author: "pirox07"
---

LayerX Fintech 事業部から[三井物産デジタル・アセットマネジメント](https://corp.mitsui-x.com/)(以下、MDM)に出向している piroshi です。

今回は、AI エージェントの活用を進める AI Product 室の取り組みを、コーポレートシステム室がインフラ整備や統制の面からサポートした話です。ChatGPTから自前の MCP Server を介して社内システムにアクセスできるよう、Amazon Bedrock AgentCore を利用して共通基盤を整備しました。

ざっくりお伝えすると、Amazon Bedrock AgentCore Gateway を接続のための共通エンドポイントとして用意し、社内 IdP である Microsoft Entra ID での認証、ワークロード単位での MCP Server 分離、利用者ごとの OAuth 権限委任を組み合わせた構成です。

MDM は、不動産などの実物資産を対象としたアセットマネジメント事業を展開する金融商品取引業者です。金融事業者としてシステムリスク管理や統制を効かせつつ、業務の効率化・DX を進めていくことが求められます。

全社での AI 活用のために ChatGPT Enterprise を導入しており、ローカル AI エージェントとして ChatGPT を全社に展開して、各部で SKILL の作成など活用を進めています。推進にあたっては、コーポレートシステム部の中で、社内 DX を担う「AI Product 室」と、システムリスク管理・インフラ管理・情シスを担う「コーポレートシステム室」が連携して取り組んでいます。

Google Drive や Notion、Slack などの主要 SaaS には、ChatGPT に用意されている[プラグイン](https://learn.chatgpt.com/docs/plugins)を通じてアクセスできます。一方で、プラグインが提供されていない接続先については、自前で仕組みを用意する必要があります。たとえば、内製の社内アプリから案件情報を取得したり、[バクラク](https://bakuraku.jp/)で社内稟議の下書きを作成させたいケースなどです。

そうした独自 MCP Server を用意していくときに、それぞれが個別に認証やクレデンシャル管理を抱えるようになると、接続先が増えるにつれて組織として管理・統制するのが難しくなります。単に「つながる」だけではなく、次の点も考える必要があります。

-   利用者が誰なのかをどう確認するか
-   MCP Server ごとのアクセス権をどう分けるか
-   接続先のシステムを誰の権限で操作するのか
-   AI エージェントにどこまでの操作を任せるのか
-   接続に使う認証情報をどう保管・更新するか

そこでコーポレートシステム室では、接続の入口と利用者認証を共通化して、組織として統制できる基盤を整えることにしました。また、限られたチームメンバーで運用していく中で、認証やクレデンシャル管理のように自前実装による脆弱性の混入を避けたい領域は、できるだけマネージドサービスに任せる方針です。

## 全社で使うための共通基盤

共通基盤は、既存の社内アセットとの親和性もあり AWS 上に構築し、Amazon Bedrock AgentCore を採用しました。今回利用しているのは次の 3 つの機能です。

機能

今回の役割

AgentCore Gateway

自社管理の MCP Server への共通の入口(接続の一元管理・トークン検証)

AgentCore Runtime

独自に構築した MCP Server の実行環境

AgentCore Identity

接続先 SaaS の利用者別 OAuth クレデンシャル管理

接続先の MCP Server はワークロード単位で分けており、AgentCore Gateway の裏にマイクロサービスが並ぶようなイメージです。

![](https://cdn-ak.f.st-hatena.com/images/fotolife/p/pirox07/20261216/20261216110033.jpg)

概要

入口の手前には Amazon CloudFront を置き、独自ドメインで公開しています。ただ、ChatGPT にカスタム MCP Server として AgentCore Gateway を登録する場合、独自ドメインをかぶせただけでは OAuth フローがそのままうまく進みません。デフォルトでは AgentCore Gateway が返す `WWW-Authenticate` ヘッダやメタデータに AWS 側のオリジンドメインが入ってしまい、独自ドメインとの不一致が起きるためです。さらに、MCP クライアントが送るパラメータと Microsoft Entra ID の間にも仕様差があります。そこで Lambda@Edge と CloudFront Functions を使い、メタデータ URL の独自ドメインへの書き換えやメタデータ応答、Entra ID 向け認可リクエストの補正を行うことで、独自ドメインのまま ChatGPT と Entra ID の間をつないでいます。

sequenceDiagram
    autonumber
    participant C as ChatGPT
    participant CF as CloudFront<br/>(Functions / Lambda@Edge)
    participant GW as AgentCore Gateway
    participant ID as Entra ID

    C->>CF: POST /mcp (未認証)
    CF->>GW: リクエスト転送
    GW-->>CF: 401 + WWW-Authenticate (オリジンドメイン)
    Note over CF: Lambda@Edge でメタデータ URL を<br/>独自ドメインへ書き換え・scope 補完
    CF-->>C: 401 + 補正済み WWW-Authenticate

    C->>CF: GET /.well-known/oauth-protected-resource/mcp
    CF-->>C: CloudFront Functions が独自ドメインのメタデータを応答
    C->>CF: GET /oauth/.well-known/openid-configuration
    CF-->>C: 認可先(独自ドメイン)・トークン取得先(Entra ID)を応答

    C->>CF: GET /oauth/authorize (ブラウザ経由)
    Note over CF: CloudFront Functions で resource 除去・<br/>Entra ID 用 scope 変換・client\_id 補完
    CF-->>C: 302 リダイレクト (Entra ID 認可エンドポイント)

    C->>ID: サインイン・同意 → 認可コード受信 → POST /token
    ID-->>C: Entra ID アクセストークン発行
    Note over C,ID: トークン交換は ChatGPT と Entra ID の直接通信

    C->>CF: POST /mcp + Bearer トークン
    CF->>GW: リクエスト転送
    Note over GW: Entra ID の JWT を検証
    GW-->>CF: MCP 応答
    CF-->>C: MCP 応答

AgentCore Gateway では、入口側と接続先側の認証を分けて扱います。

-   **ChatGPT → AgentCore Gateway**：利用者を確認するための認証です。Microsoft Entra ID の JWT を検証しています。
-   **AgentCore Gateway → 各 MCP Server**：システム間の接続を許可するための認証です。バクラク連携の MCP Server へは、AgentCore Gateway の service role を使った IAM の SigV4 署名で接続しています。

ここで実装上のポイントになるのが、後段の MCP Server へ「誰の操作なのか」を引き継ぐ部分です。AgentCore Gateway から AgentCore Runtime を IAM で呼び出すと、利用者の Entra ID トークンを元のヘッダのまま後段へ渡すことはできません。そこで AgentCore Gateway のインターセプタを使い、検証済みのトークンを専用ヘッダに移し替えて MCP Server 側へ渡し、MCP Server 側でも改めて検証する構成としました。内製アプリ向けにも、接続先の方式に合わせた認証情報の付与をインターセプタ側で吸収しています。

入口は共通化しつつ、その先は各システムの事情に合わせてつなぐ、という整理です。

## AI エージェントに「誰から委任された権限で、どこまで」操作させるか

ここからは、バクラクとの連携を例に、認証と操作権限の扱いを説明します。

ChatGPT から AgentCore Gateway、AgentCore Gateway から MCP Server、MCP Server からバクラクと、いくつかのシステムを経由して操作します。それぞれの接続で何を認証し、誰の権限を使うのかを 4 つのレイヤーに分けて整理しました。

1.  利用者の認証 — 操作をしているのは誰か(Entra ID)
2.  システム間の認証・認可 — AgentCore Gateway からその MCP Server を呼んでよいか(IAM)
3.  ユーザー権限の委任 — 接続先システムを誰の権限で操作するか(OAuth 3LO)
4.  エージェントに与える操作の範囲 — どの操作をツールとして提供するか

MCP Server をワークロード単位に分けておくことで、2 のシステム間の権限を管理しやすくなります。一つの MCP Server に異なる業務の機能を集約すると、その分必要なアクセス権も膨らんでいきますが、ワークロード単位に閉じておくことで影響範囲を抑えられます。

MCP Server からバクラクへの接続には、前述の Entra ID トークンは渡さず、利用者ごとに OAuth(3LO)の認可コードフローで同意を得ます。同意のあとも、発行された access token や refresh token の保管・更新が必要になりますが、この管理は AgentCore Identity に任せています。各 MCP Server が個別にクレデンシャル管理を抱えなくてよい構成にするとともに、運用担当者自身もユーザーの認証情報を直接扱わずに済む運用を目指しています。

誰の権限を使うかに加えて、4 の「エージェントに提供する操作」も絞っています。現状では、バクラク用 MCP Server で提供するツールを申請の下書き作成のみに限定し、実申請の送信は公開していません。OAuth の認可リクエストで要求する scope も、下書き作成に必要な範囲にとどめています。「どこまでをエージェントに任せるか」を、公開するツールと OAuth の権限の両方で決める、という形です。

sequenceDiagram
    autonumber
    participant C as ChatGPT
    participant GW as AgentCore Gateway<br/>(+ インターセプタ)
    participant MCP as バクラク MCP Server<br/>(AgentCore Runtime)
    participant AID as AgentCore Identity
    participant BK as バクラク

    C->>GW: tools/call + Entra ID トークン
    Note over GW: 1. Entra ID の JWT を検証(利用者認証)<br/>インターセプタで専用ヘッダへ移し替え
    GW->>MCP: 2. IAM(SigV4)で呼び出し + 専用ヘッダ
    Note over MCP: 専用ヘッダの JWT を再検証し利用者を特定

    MCP->>AID: 利用者に紐づくバクラク OAuth トークンを要求
    opt 初回のみ(未連携の場合)
        AID-->>MCP: 認可 URL を返却
        MCP-->>GW: 認可 URL を返却
        GW-->>C: 認可 URL を提示 → ブラウザで OAuth 3LO 同意・連携完了
        Note over C,AID: 連携完了後に同じツールを再実行
    end
    AID-->>MCP: 利用者のバクラクアクセストークンを返却

    MCP->>BK: 3. 本人のトークンで下書き作成 API を実行<br/>(4. 公開ツール・OAuth scope は下書き作成に必要な範囲に限定)
    BK-->>MCP: 下書き作成結果(DRAFT)
    MCP-->>GW: 実行結果を返却
    GW-->>C: 実行結果を返却

AI エージェントの利用を制限するだけではなく、業務で安全に使える仕組みを基盤側で整えておくことも統制の一部だと捉えています。

## 今後の展望

今後はユースケースの広がりに合わせて、どの機能を一つの MCP Server にまとめるかも考えていきたいところです。AWS の [Model Context Protocol strategies on AWS](https://docs.aws.amazon.com/prescriptive-guidance/latest/mcp-strategies/introduction.html) でも、ドメインや職務分掌に応じた分割の考え方や MCP ガバナンスの指針が整理されているので、こうしたガイドも参考にしていこうと思います。

あわせて、これから MCP Server や提供するツールがさらに増えていく段階を見据えると、基盤として次のような仕組みが必要になってくると考えています。

-   **ツール単位・条件単位で一貫して認可を判断する仕組み** 現在は入口で社内ユーザーを認証したうえで、操作の制限は接続先システム側の権限や公開ツールの絞り込みに委ねています。ただ、MCP Server やツールが増えていくと、「誰が・どのツールを・どの条件で使ってよいか」の制御が個別の接続先や MCP Server ごとに散らばり、横断的に管理しづらくなります。認可のルールと判断を共通ポリシーとして切り出し、入口や必要に応じて後段からも一貫して許可・拒否を判定できる仕組み(PEP / PDP の分離)が必要になると考えており、OpenID Foundation が進めている [AuthZEN](https://openid.net/wg/authzen/specifications/) や MCP 向けバインディングの [COAZ-MCP](https://openid.github.io/authzen/authzen-coaz-mcp-binding-1_0.html) といった標準化の動きにも注目しています。
-   **接続先・ツール・責任者を把握し続けられる仕組み** どの MCP Server がつながっていて、誰が管理責任を持ち、どのようなツールが公開されているかを一覧で把握し、追加・変更や定期的な見直しを回せるカタログ管理の仕組みも欠かせません。
-   **委任した操作を一貫して追跡できる仕組み** 「誰が・いつ・どのツールを使い・誰の権限で操作し・結果どうなったか」を後から追えるようにするには、基盤側のログだけでなく、各 MCP Server 側のアプリケーションログも含めた監査ログの設計・整備が必要になります。

これらは、AWS のマネージド機能や関連する標準仕様の動向も追いながら、これから検証・整備を進めていきたいテーマです。

## おわりに

今回、AI 活用を進める社内チームを支えるために、接続の入口や利用者認証、ユーザーごとの権限委任とクレデンシャル管理の共通パターンを用意できました。「接続」と「統制」を別々に考えるのではなく、最初から一緒に設計しておくことが大事だと感じています。

* * *

MDM のコーポレートシステム室では、SaaS を導入・管理するだけではなく、必要に応じて AWS 上の共通基盤を構築し、認証・認可やセキュリティモデルも含めて設計しています。今回の取り組みもその一例です。基盤づくりやセキュリティ、現場の変化を支える統制に関心のある方は、ぜひカジュアル面談へどうぞ 🙌

コーポレートエンジニア・DevOps・セキュリティマネージャーなどのポジションで仲間を募集しています！

-   [【Fintech】シニアコーポレートエンジニア / 株式会社LayerX](https://open.talentio.com/r/1/c/layerx/pages/130342)
-   [【Fintech】コーポレートエンジニア / 株式会社LayerX](https://open.talentio.com/r/1/c/layerx/pages/129316)
-   [【Fintech】DevOps / 株式会社LayerX](https://open.talentio.com/r/1/c/layerx/pages/87524)
-   [【Fintech】セキュリティマネージャー / 株式会社LayerX](https://open.talentio.com/r/1/c/layerx/pages/98655)

[jobs.layerx.co.jp](https://jobs.layerx.co.jp/opendoor/bb8263e946964a4b9bfac9f4e67cf353/)