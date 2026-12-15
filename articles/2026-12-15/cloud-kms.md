---
title: "Cloud KMS で実現する、アプリとセキュアブラウザの認証認可の仕組み"
source: "https://developers.cyberagent.co.jp/blog/archives/68336/"
publishedDate: "2026-12-14"
category: "frontend"
feedName: "CyberAgent Developers Blog"
author: "Yamato Soma"
---

## はじめに

この記事は [CyberAgent 26th Fresh Engineer’s Advent Calendar 2026](https://adventar.org/calendars/13146) の 15 日目の記事です。

こんにちは、株式会社WinTicket でサーバーサイドを担当している相馬大和です。

ネイティブアプリの開発で、**処理の一部をアプリ外のブラウザで行いたい** 場面があります。  
そのとき直面する問題が、「アプリでログインしているユーザーの状態を、ブラウザ側にどう引き継ぐか」という問題です。

この記事では、アプリからセキュアブラウザへ **認証、認可を安全に引き継ぐための方法** を、Cloud KMS を使った実装例とあわせて紹介します。

-   引き継ぎの全体像：使い捨てトークンと、署名付きの認可トークン
-   署名方式の選び方：対称鍵か、非対称鍵か
-   Cloud KMS を使うときの、検証まわりの実装のコツ

* * *

## セキュアブラウザとは

ここでいうセキュアブラウザとは、iOS の SFSafariViewController や Android の Custom Tabs のように、**アプリから開くが、中身は OS やブラウザアプリが管理するブラウザ** のことです。

アプリ内の WebView と比較すると、セキュアブラウザには次の性質があります。

-   アプリから中身（入力内容や Cookie）を参照したり、JavaScript を注入したりできない
-   ブラウザのアドレスバーが表示され、ユーザーが接続先を確認しやすい

そのため、機密性の高い入力を扱う画面では、セキュリティ要件として WebView ではなくこちらを使うことが求められます。OAuth 2.0 のネイティブアプリ向けベストプラクティスである [RFC 8252](https://datatracker.ietf.org/doc/html/rfc8252#section-8.12) でも、認可リクエストに埋め込みの WebView を使ってはならない（MUST NOT）とされています。Google も 2021 年から、WebView 経由の OAuth ログインをブロックしています。

一方、この性質により、**アプリのログイン状態はセキュアブラウザに引き継がれません**。アプリが持っているアクセストークンも Cookie も、ブラウザ側からは見えないからです。

ブラウザで開いたページが表示するだけなら問題ありませんが、**そのページから自社の API を呼びたい** となると、「誰が、何をしてよいのか」をサーバーが判断する手段が必要になります。

* * *

## 実現方法と、その問題

### アプリのアクセストークンを URL に付けて開く

一番簡単なのは `https://example.com/page?token=<アプリのアクセストークン>` のように開くことですが、これは避けるべきです。

-   URL はアクセスログ、ブラウザの履歴など **さまざまな場所に残る**
-   アプリのアクセストークンは、そのユーザーとして **ほぼ何でもできる** 権限を持っている

漏れる経路が多いうえに、漏洩した際の被害が大きい組み合わせです。

### ブラウザ側でもう一度ログインさせる

安全ではありますが、アプリでログイン済みなのにもう一度ログインを求めることになり、UX を損ないます。外部の認証基盤を使っている場合は、実装も複雑になる傾向があります。

* * *

## ブラウザに渡すのは、限定された認可

どちらの方法もうまくいかないのは、「アプリのログイン状態を、そのままブラウザに持ち込もう」としているからです。

多くの場合、ブラウザ側で本当に必要なのは、次のような **限定された認可** です。

> **このユーザーが、この内容で、この操作を、今から一定の時間だけ実行してよい**

認証（本人であること）と認可（その操作をしてよいこと）を分けて考えると、ブラウザに渡すものの権限と寿命を最小限に絞れます。

* * *

## 使い捨てトークンを認可トークンに交換する

認証認可の引き継ぎは、次の 2 段階で行います。

![アプリからセキュアブラウザへ認可を引き継ぐシーケンス図](https://developers.cyberagent.co.jp/blog/wp-content/uploads/2026/12/sequence.png)

### 段階 1：使い捨てトークン（OTT）で「本人であること」を引き継ぐ

-   アプリ側で、ログイン状態に加えて **本人の再確認**（パスコードや生体認証など）を行ってから発行する
-   **一度しか使えない**、**短命な**ランダムな値にする
-   OTT は URL に載せてブラウザに渡すことになるので、**漏れても被害が小さい** ことが大事
-   使用済みにする操作は、同時に 2 回使われないよう **原子的に** 行う
-   ブラウザに届いた OTT が、**その端末の持ち主が発行したものとは限らない** 前提で扱う（攻撃者が自分の OTT を付けたリンクを踏ませるケースがあるため、重要な操作の前にはユーザーとの紐付けを確かめる）

### 段階 2：OTT を「署名付きの認可トークン」に交換する

ブラウザが OTT をサーバーに提示したら、サーバーは OTT を消費し、代わりに **認可トークン** を発行します。  
本記事では、セキュアブラウザに渡す、**特定の操作だけを数分間許可するアクセストークン** を「認可トークン」と呼びます。

認可トークンには、認可の判断に必要な情報をすべて入れておきます。

```
{
  "sub": "user-123", // 誰が
  "action": "…", // 何を（操作の種類や内容）
  "iat": 1700000000, // いつ発行したか
  "exp": 1700000300, // いつまで有効か
}
```

この中身に **サーバーが署名** しておけば、次の 2 点を検証できます。

-   改ざんされていないこと
-   自分たちが発行したものであること

そのため、**サーバー側にセッションを保存する必要がなくなります。**

* * *

## 認可トークンは Cookie で運ぶ

OTT と違い、認可トークンは数分間使い回すものです。URL に載せるとログやリファラに残るので、**サーバーが `Set-Cookie` で配る** のがおすすめです。以降はブラウザが自動で送ってくれます。

属性は最小限に絞ります。

-   \_\_Host- 接頭辞（Path=/、Domain 指定なし）：ほかのサブドメインから同名の Cookie を植え付けられるのを、ブラウザが拒否する
-   HttpOnly：JavaScript から読めない（XSS 対策）
-   Secure：HTTPS でのみ送信
-   SameSite=Lax：クロスサイトからの POST では送られない（CSRF 対策）
-   Max-Age：トークン内の有効期限と一致させる

* * *

認可トークンに署名する鍵は、**アプリのアクセストークンに使っている鍵とは別** にします。

-   アクセストークンの鍵が漏れても、認可トークンは偽造できない
-   認可の鍵を変えても、ログインには影響しない

さらに、署名鍵は Cloud KMS のような鍵管理サービスに置き、**秘密鍵がアプリのプロセスに出てこない** ようにします。サーバーは署名を依頼し、署名を受け取るだけです。

* * *

## 対称鍵か、非対称鍵か

認可トークンの改ざんを検知する方式には、次の 2 つがあります。

-   **対称鍵（HMAC）**：発行と検証に同じ鍵を使う（厳密には MAC ですが、JWT の HS256 のように署名と呼ばれることも多いです）
-   **非対称鍵（ECDSA などの署名）**：秘密鍵で署名し、公開鍵で検証する。検証に使う公開鍵は、公開してよい鍵です

「改ざん検知と発行元の証明だけが欲しいなら、HMAC で十分では？」という意見はもっともで、実際 **セキュリティ要件だけを見ると両者は同点** です。

### セキュリティ要件で比べる

特性

HMAC

ECDSA 署名

今回の要件

完全性（改ざん検知）

○

○

**必須**

発行元の証明

○

○

**必須**

否認防止

✗

○

不要（発行も検証も同じサーバー）

発行者と検証者の権限分離

✗

○

不要（同じサービス）

必須の 2 つはどちらも満たせます。差が出るのは要件外の項目だけです。

### 運用面で比べる

同点なら、運用面で比べます。HMAC にも、鍵を KMS の中に置くか、アプリ側で持つかの 2 通りがあります。

項目

HMAC（鍵を KMS 内に置く）

HMAC（鍵をアプリが持つ）

ECDSA 署名（鍵を KMS 内に置く）

検証のたびの KMS 呼び出し

毎回（ネットワーク往復）

なし

なし（公開鍵をキャッシュ）

検証の速さ

遅い（ミリ秒単位）

**最速**

速い（数十マイクロ秒程度）

KMS 障害時の検証

止まる

続けられる

続けられる

秘密鍵がアプリのプロセスに出るか

出ない

**出る**

出ない

認可トークンは、発行 1 回に対して検証が何回も走ります。検証のたびに KMS を呼ぶ構成だと、KMS の遅延が毎回のレスポンスに乗り、KMS が落ちれば機能全体が止まります。

速さだけなら、鍵をアプリが持つ HMAC が優勢です。ただしその場合、秘密鍵がアプリのメモリに載り、漏れたときに認可トークンを偽造されてしまいます。

**秘密鍵は KMS の外に出さない** ことと、**検証では KMS を呼ばない** ことを両立できるのは、非対称署名です。

* * *

## Go での実装例

### トークンの形式

JWT ライブラリを使ってもよいのですが、KMS で署名するならシンプルな形式で十分です。

```
base64url(payload) "." base64url(signature)
```

payload は認可情報の JSON、signature はそれに対する署名です。どちらも base64url にすることで、Cookie にそのまま入れられる文字列になります。区切りの . は base64url では使われない文字なので、2 つに分けられます。

署名の対象は、トークンに載せる base64url の文字列そのものにします（JWT も同じ方式です）。

署名の検証は、署名したときとまったく同じバイト列を SHA-256 にかけないと成立しません。ところが JSON は、キーの順番や空白が違っても同じ意味になります。もし JSON の中身に署名すると、検証側で組み立て直したときに書き方がずれて、正しいトークンでも検証に失敗しかねません。

運んでいる文字列そのものに署名しておけば、検証側は届いた文字列をそのまま SHA-256 にかけて照合するだけで済みます。payload が書き換えられれば値が変わるので、署名と一致せず、改ざんも検知できます。

### KMS は interface で受け取る

```
type Signer interface {
    Sign(ctx context.Context, digest []byte) ([]byte, error)
    PublicKeyPEM(ctx context.Context) (string, error)
}
```

署名と検証の処理は、payload をただのバイト列として扱い、中身は見ません。有効期限のチェックなどは、呼び出し側で行います。また、KMS を interface で受け取っておくと、テストではメモリ上で作った ECDSA 鍵に差し替えられます。

### 発行と検証

```
const kmsCallTimeout = 2 * time.Second

func (a *authorizer) Issue(ctx context.Context, payload []byte) (string, error) {
    payloadEncoded := base64.RawURLEncoding.EncodeToString(payload)

    // Cloud KMS の非対称署名 API は digest を受け取る仕様なので、SHA-256 にしてから渡す
    digest := sha256.Sum256([]byte(payloadEncoded))

    ctx, cancel := context.WithTimeout(ctx, kmsCallTimeout)
    defer cancel()
    sig, err := a.signer.Sign(ctx, digest[:])
    if err != nil {
        return "", fmt.Errorf("sign payload: %w", err)
    }
    return payloadEncoded + "." + base64.RawURLEncoding.EncodeToString(sig), nil
}
```

```
func (a *authorizer) Verify(ctx context.Context, token string) ([]byte, error) {
    parts := strings.Split(token, ".")
    if len(parts) != 2 {
        return nil, ErrInvalidToken
    }
    sig, err := base64.RawURLEncoding.DecodeString(parts[1])
    if err != nil {
        return nil, ErrInvalidToken
    }

    pub, err := a.publicKey(ctx)
    if err != nil {
        return nil, fmt.Errorf("load public key: %w", err)
    }
    digest := sha256.Sum256([]byte(parts[0]))
    if !ecdsa.VerifyASN1(pub, digest[:], sig) {
        return nil, ErrInvalidSig
    }

    // 署名を確かめてから中身を読む
    payload, err := base64.RawURLEncoding.DecodeString(parts[0])
    if err != nil {
        return nil, ErrInvalidToken
    }
    return payload, nil
}
```

### 公開鍵のキャッシュ

検証のたびに KMS を呼ばないために、公開鍵はプロセス内にキャッシュします。同じ鍵バージョンの公開鍵は変わらないので、TTL は付けていません。

```
func (a *authorizer) publicKey(ctx context.Context) (*ecdsa.PublicKey, error) {
    // fast path：キャッシュがあれば読み取りロックだけで返す
    a.mu.RLock()
    if a.pubKey != nil {
        pub := a.pubKey
        a.mu.RUnlock()
        return pub, nil
    }
    a.mu.RUnlock()

    // slow path：書き込みロックを取って KMS から取得
    a.mu.Lock()
    defer a.mu.Unlock()
    if a.pubKey != nil { // double-check
        return a.pubKey, nil
    }

    ctx, cancel := context.WithTimeout(ctx, kmsCallTimeout)
    defer cancel()
    pemStr, err := a.signer.PublicKeyPEM(ctx)
    if err != nil {
        return nil, err // 失敗はキャッシュしない
    }
    block, _ := pem.Decode([]byte(pemStr))
    if block == nil {
        return nil, errors.New("pem decode failed")
    }
    pub, err := x509.ParsePKIXPublicKey(block.Bytes)
    if err != nil {
        return nil, err
    }
    ecPub, ok := pub.(*ecdsa.PublicKey)
    if !ok {
        return nil, errors.New("public key is not ecdsa")
    }
    // 鍵の設定ミスを早期に検出する
    if ecPub.Curve != elliptic.P256() {
        return nil, fmt.Errorf("unexpected curve %s", ecPub.Curve.Params().Name)
    }
    a.pubKey = ecPub // 成功したときだけキャッシュ
    return ecPub, nil
}
```

キャッシュで気をつけたいのは、KMS の障害を検証に持ち込まないことです。ポイントは 2 つあります。

#### 起動時には取りに行かない

起動時に公開鍵を取得すると、KMS が落ちているだけでサーバーごと起動できなくなります。そこで今回は、初回の検証時に短いタイムアウト付きで取りに行き、KMS 障害の影響をこの機能だけにとどめています。

ただし、どちらが良いかはケースによります。鍵の設定ミスを起動時に検知したい場合は、起動時に取得して、失敗したら起動を止めるほうが向いています。

#### 成功したときだけキャッシュする

「一度だけ取得する」なら `sync.Once` が手軽ですが、これは失敗しても「実行済み」扱いになり、二度と取り直しません。KMS の一時的な障害でたまたま初回の取得に失敗すると、そのプロセスは再起動するまで検証できなくなります。

そこで、取得に成功したときだけキャッシュに保存し、失敗したときは空のままにしておきます。こうすれば、次のリクエストがもう一度取りに行くので、障害が直れば自然に回復します。

## まとめ

アプリからセキュアブラウザへは、ログイン状態をそのまま渡さず、操作と期限を絞った認可トークンを渡すようにしました。署名には Cloud KMS の非対称鍵を使っているので、秘密鍵は KMS から出ず、検証も公開鍵だけで完結します。

同じケースで実装するときの参考になれば幸いです。

### 参考

-   [RFC 8252: OAuth 2.0 for Native Apps](https://datatracker.ietf.org/doc/html/rfc8252)
-   [Upcoming security changes to Google’s OAuth 2.0 authorization endpoint in embedded webviews | Google for Developers Blog](https://developers.googleblog.com/2021/06/upcoming-security-changes-to-googles-oauth-2.0-authorization-endpoint.html)
-   [Cloud KMS: Creating and validating digital signatures](https://cloud.google.com/kms/docs/create-validate-signatures)
-   [Cloud KMS: Verifying end-to-end data integrity](https://cloud.google.com/kms/docs/data-integrity-guidelines)