---
title: "YAPC::Tokyo 2026を振り返る —— SmartHRの3人が選ぶ、印象に残ったトークと思い出"
source: "https://tech.smarthr.jp/entry/2026/12/23/142108"
publishedDate: "2026-12-23"
category: "design"
feedName: "SmartHR Tech Blog"
author: "natty254"
---

こんにちは！ SmartHRの[ydah](https://github.com/ydah)と[naitoh](https://github.com/naitoh)と[inao](https://github.com/inao)です。

2026年11月27日（金）から29日（日）まで東京ビッグサイトで開催された「[YAPC::Tokyo 2026](https://yapcjapan.org/2026tokyo/)」に参加しました。この記事では、ydahが会場の雰囲気を、ydahとnaitohが印象に残ったトークを、inaoが個人的な思い出を紹介し、最後にイベント全体を振り返ります。

![ホールの客席の後方から撮った写真。大型スクリーンにYAPC::Tokyo 2026のロゴと「全力で楽しんでください！！！！」という一文が映り、右の演台で登壇者が話している。手前には空席が並び、前方の席は参加者で埋まっている](https://cdn-ak.f.st-hatena.com/images/fotolife/s/smarthr/20261216/20261216185037.jpg)

YAPC::Tokyo 2026のメイン会場

## 目次

-   [目次](#目次)
-   [YAPC::Tokyo 2026とは](#YAPCTokyo-2026とは)
-   [会場の雰囲気](#会場の雰囲気)
-   [ydahの印象に残ったトークとLT](#ydahの印象に残ったトークとLT)
    -   [「mutsu - 令和の時代に JIT 搭載の Raku インタープリタを実装した話」（tokuhiromさん）](#mutsu---令和の時代に-JIT-搭載の-Raku-インタープリタを実装した話tokuhiromさん)
    -   [「すべてのものはパッチである」（fujiwaraさん）](#すべてのものはパッチであるfujiwaraさん)
    -   [「CPANへ信頼性高くリリースする現代的なサプライチェーンの実現」（Songmuさん）](#CPANへ信頼性高くリリースする現代的なサプライチェーンの実現Songmuさん)
    -   [「それでもなぜ書くのか」（moznionさん）](#それでもなぜ書くのかmoznionさん)
-   [naitohの印象に残ったトーク](#naitohの印象に残ったトーク)
    -   [「Security Advisory Patchwork」（koicさん）](#Security-Advisory-Patchworkkoicさん)
    -   [「作り、見守り、補修し、育て続ける ― これから先も必要なエンジニアリング技術」（shohei1913さん）](#作り見守り補修し育て続ける--これから先も必要なエンジニアリング技術shohei1913さん)
-   [inaoの思い出](#inaoの思い出)
    -   [前夜祭の「パールスター感謝祭」](#前夜祭のパールスター感謝祭)
    -   [踊り場の「Perl Hackers Hub」](#踊り場のPerl-Hackers-Hub)
    -   [ランチセッション](#ランチセッション)
    -   [itojumさんのLT](#itojumさんのLT)
    -   [fujiwaraさんのトーク](#fujiwaraさんのトーク)
    -   [lestrratさんのキーノート](#lestrratさんのキーノート)
    -   [懇親会での「サブテク入りたい」](#懇親会でのサブテク入りたい)
-   [感想](#感想)
    -   [最初で最後のYAPC::Japan（ydah）](#最初で最後のYAPCJapanydah)
    -   [YAPCのコミュニティ（naitoh）](#YAPCのコミュニティnaitoh)
    -   [YAPCに感謝（inao）](#YAPCに感謝inao)
-   [We Are Hiring!](#We-Are-Hiring)

## YAPC::Tokyo 2026とは

YAPC::Tokyo 2026は、一般社団法人Japan Perl Associationが主催する技術カンファレンスです。Perlを軸にしながらも、言語や分野を問わず、さまざまな技術について知見を共有し、交流できるイベントです。11月27日（金）の前夜祭と、28日（土）、29日（日）の本編をあわせて、会期は3日間でした。今回のテーマは「パッチワーク」で、YAPC::Japanとしては最後の開催です。

[yapcjapan.org](https://yapcjapan.org/2026tokyo/)

SmartHRの協賛や登壇については、イベントレポートの記事で紹介しています。

[tech.smarthr.jp](https://tech.smarthr.jp/entry/2026/12/10/161630/)

## 会場の雰囲気

会場の様子は、今回初めてYAPCに参加したydahがお届けします。

会場は東京ビッグサイトの会議棟でした。 ここでYAPCが開かれるのは、YAPC::Asia Tokyo 2015以来だそうです。

前夜祭では、Perlの歴史をたどるLT（Lightning Talks）やトークセッションに加えて、「パールスター感謝祭」というクイズ企画がありました。 会場中がクイズで盛り上がる中、私とinaoさんも回答の選択肢として登場するなどしました。 私のほうはというと、ビールってやつのせいですっかり楽しくなってしまい、クイズにはほとんど答えられませんでした。

本編の2日間は、3つのトラックでのトークに加えて、ハンズオンと「[踊り場](https://blog.yapcjapan.org/entry/2026/11/27/145000)」がありました。 踊り場は、テーマごとに参加者が集まり、自由に語り合う場です。 どの部屋もたくさんの人でにぎわっていて、廊下や懇親会の会場でもあちらこちらに話の輪ができていました。

![会議室の後方から撮った写真。スクリーンに「Perl Hackers Hub」のページが映り、前方で登壇者が話している。長机に並んだ参加者の多くはノートPCを開いている](https://cdn-ak.f.st-hatena.com/images/fotolife/s/smarthr/20261216/20261216185043.jpg)

踊り場での「Perl Hackers Hub」の様子

## ydahの印象に残ったトークとLT

まずはydahが、印象に残ったトークとLTを2つずつ紹介します。

### 「[mutsu - 令和の時代に JIT 搭載の Raku インタープリタを実装した話](https://fortee.jp/yapc-tokyo-2026/proposal/fa8f30dd-9d11-44d2-b174-9bff53d5e3c6)」（tokuhiromさん）

[64p.org](https://64p.org/talks/20261129-yapc-tokyo-mutsu/)

[tokuhirom](https://github.com/tokuhirom)さんの「mutsu - 令和の時代に JIT 搭載の Raku インタープリタを実装した話」は、AIを活用して、Perlの姉妹言語であるRakuの処理系「mutsu」をRustで実装したというお話でした。 既存の処理系Rakudoで起動時間を測ったところ、空のスクリプトを実行するだけの `raku -e ''` にも0.1秒以上かかったそうです。 これがmutsuを作るきっかけの一つです。 起動にこれだけ時間がかかるのはRakuの言語仕様によるものなのか、処理系の実装次第でもっと短くできるのか。 それで実際に処理系をもう一つ作ってみるわけです。

個人的に面白かったのが、開発の途中で何度か指標を変えたというお話です。 当初はRakuのテストスイートであるRoastで、テストが通るファイルの数を増やすことを目標にしていました。 するとAIが通しやすいテストばかりを選ぶようになり、とうとうAIエージェントへの指示を書くファイル `AGENTS.md` に「つまみ食い禁止」と書くことになったそうです。

そもそもRoastのテストがいくら通っても、実際に使いたいプログラムが動くとは限りません。 そこで、Rakudoと実行時間を比べたり、公開されているRakuのモジュールのテストがどれだけ通るかを調べたりするようになったそうです。 何をもって処理系の完成度を測るのか、実際に作りながら試行錯誤されてきた過程を聴けたのがよかったです。

### 「[すべてのものはパッチである](https://fortee.jp/yapc-tokyo-2026/proposal/364b54ba-a56c-42b5-9b55-ea57cc03a8c1)」（fujiwaraさん）

[speakerdeck.com](https://speakerdeck.com/fujiwara3/yapc-tokyo2026)

[fujiwara](https://github.com/fujiwara)さんの「すべてのものはパッチである」では、これまでに作ってこられた「隙間家具OSS（Open Source Software）」のお話を聴きました。 ソフトウェアやサービスの間にある隙間にぴったり収まるものを作っても、サービスのほうが進化して、ある日隙間ごとなくなってしまうことがあります。

一方で、ツールの設計が別のツールに受け継がれていくというお話もありました。 たとえば、Amazon Elastic Container Service（Amazon ECS）へのデプロイツールである[ecspresso](https://github.com/kayac/ecspresso)は、タスク定義とサービスだけを管理します。 この「どこまでをツールの仕事にするか」という切り分け方が、AWS Batch向けのbatchaやCloud Run向けのclrndにも受け継がれているそうです。

個人的に非常に好きだったのが、ここで家系ラーメンの話が出てきたところです。 自分がほしくてツールを作ったら、それに影響を受けた人たちがそれぞれツールを作り始め、いつの間にやら自分の作ったものが「○○系」の元祖になっているわけです。 自分の書いたコードが使われるのもうれしいですが、こういう形で自分の作ったものが広がっていくのもOSSの面白いところだなと思いました。

### 「[CPANへ信頼性高くリリースする現代的なサプライチェーンの実現](https://fortee.jp/yapc-tokyo-2026/proposal/1561d4bf-2e10-4b86-855e-1ed526a7809d)」（Songmuさん）

[www.docswell.com](https://www.docswell.com/s/Songmu/KVJDGX-minilla-modern-release)

[Songmu](https://github.com/Songmu)さんのLT「CPANへ信頼性高くリリースする現代的なサプライチェーンの実現」は、[Minilla](https://github.com/tokuhirom/Minilla)に手を入れて、GitHub ActionsからCPANにモジュールをリリースできるようにしたというお話でした。 MinillaはPerlのモジュールの開発やリリースを支援するツールで、CPAN（Comprehensive Perl Archive Network）はそのモジュールの公開先です。

私は普段Perlを書かないので、そもそもCPANにどうやってリリースするのかというところから興味津々で聴いていました。 これまでのMinillaでは、リリースの途中でバージョン番号やメタデータを更新していたそうです。 これだと、リリース直前のコミットをチェックアウトしても、ビルドに使ったファイルとは中身が違うわけです。

今回追加した `minil prepare` を使うと、ビルドの前にバージョン番号やメタデータを更新できます。 あとは変更をコミットして、そのコミットからビルドするだけです。 これまでのリリース方法も引き続き使えるようにしているのがいいなと思いました。

Perlのモジュールのリリース方法を聴いていたはずが、いつの間にか「普段自分が使っているRubyのgemはどうやってリリースされているんだろう？」と気になっていました。

### 「[それでもなぜ書くのか](https://fortee.jp/yapc-tokyo-2026/proposal/58d2ecaf-6a8e-4e15-8ecf-ea367716336e)」（moznionさん）

[speakerdeck.com](https://speakerdeck.com/moznion/yapc2026lt)

[moznion](https://github.com/moznion)さんの「それでもなぜ書くのか」は、今回のYAPCで私が非常に好きだったLTです。

AIを使って各々がほしいものを作れるのだから、わざわざ自分が作ったものを公開する必要はないのではないかという話があります。 とはいえ、作るのは楽しいですし、作ったからには人に見せたいですし、なんなら自慢もしたいわけです。 そこから、そもそも何のために技術カンファレンスに集まっているのかという話につながっていくのがよかったです。

さて、そんな話をしていたmoznionさんが、その場でプライベートリポジトリを公開しようとしたところ、パスキー認証に阻まれてしまいました。 そうこうしているうちに、オチまでたどり着けずにLTが終わってしまいました。 （公開された発表資料をあとで読んだところ、この先は、私たちがコードを書いて公開し続ける限り、YAPCが復活するかもしれないという話につながっていました。）

私も最後まで聴きたかったのですが、あの場で何が起きたかをこうして人に話したくなっているあたり、やっぱりライブとして見ている良さだよなと思いました。

## naitohの印象に残ったトーク

続いて、naitohが印象に残ったトークを2つ紹介します。

### 「[Security Advisory Patchwork](https://fortee.jp/yapc-tokyo-2026/proposal/6124fd8b-cb78-44df-8f85-5b2a4a09f96b)」（koicさん）

[speakerdeck.com](https://speakerdeck.com/koic/security-advisory-patchwork)

RuboCopや、MCP（Model Context Protocol）のRuby SDKのメンテナーである[koic](https://x.com/koic)さんの「Security Advisory Patchwork」は、GitHub Security Advisories（以下、GHSA）についてのお話でした。 GHSAは、OSSの脆弱性を、報告の受け付けから修正、公開まで、GitHub上で扱う仕組みです。 私もRubyのXMLライブラリである[ruby/rexml](https://github.com/ruby/rexml)のメンテナーをしていて、GHSAを扱ったことがあるので、気になって聴講しました。

このセッションでは、koicさんが実際に脆弱性の報告に取り組むなかで得た知見が紹介されました。 たとえば、報告を受け始めたころは、報告者の言うことを真に受けすぎて過度に心配したものの、実際には脆弱性に当たらなかったこともあったそうです。

また、セッションでは、クリアコードの[Watson](https://x.com/watson1978)さんがまとめた[GHSAの対応手順](https://www.clear-code.com/blog/2026/10/30/fluentd-security-advisory-workflow.html)も紹介されていました。 この手順には、GitHubの一時的なプライベートフォーク（temporary private fork）を使って、非公開で作業を進めるやり方が書かれていて、勉強になりました。 私もこの手順を使ってみたいと思います。

セッションでも触れられていましたが、GHSAに届いた報告は、まずトリアージから始まります。 それが本当にセキュリティの問題なのか、普通のバグとして扱ってよいのかを見極める作業です。 セキュリティの問題に当たる場合は、非公開で進める必要があり、相談できる相手も限られるので、作業の難易度が一気に上がります。 報告が多いと、メンテナーとしては疲労がたまります。

私の場合は、同じruby/rexmlのメンテナーでクリアコードの[須藤](https://github.com/kou)さんに相談でき、脆弱性対応のノウハウも教えていただきました。 そのおかげでこなせていますが、相談相手がいないと、孤独で厳しい作業になります。

私がメンテナーになった2024年末は、AIがあまり当てにならなかったので修正も大変でした。 今はAIに相談できるので、修正作業はかなり楽になりました。

ただ、AIにセキュリティレビューを頼むと、悪用を防ぐための安全機能（セーフガード）が働いて、攻撃に使える内容だと判断されることがあります。 そうなると、回答を断られたり、途中で止められたりします。 性能が一段階控えめで、サイバー攻撃などに悪用されたときの被害のリスクが相対的に低いモデルに、切り替えられることもあります。 そのため、ローカルで動くLLM（Large Language Model）がほしいと感じています。

### 「[作り、見守り、補修し、育て続ける ― これから先も必要なエンジニアリング技術](https://fortee.jp/yapc-tokyo-2026/proposal/da6e11fd-f1cb-4cb5-9bda-fe5926b3a333)」（shohei1913さん）

[speakerdeck.com](https://speakerdeck.com/shoheimitani/timeless-engineering-skills-for-the-future)

SmartBankのVP of Engineeringである[shohei1913](https://x.com/shohei1913)さんの「作り、見守り、補修し、育て続ける ― これから先も必要なエンジニアリング技術」は、プロダクトの急成長を支え、長く運用し続けるために重要な技術についてのお話でした。

スタートアップにとってスピードは生命線なので、攻めと守りのバランス感覚が重要だそうです。 その例として、スピードと、法令・規則上の要件を両立させるための技術的な意思決定が紹介されていました。 PCI DSS（Payment Card Industry Data Security Standard、クレジットカード情報を扱う事業者向けのセキュリティ基準）に準拠する環境かどうかで、AWS（Amazon Web Services）のアカウントを分ける設計です。 私にはない発想でした。 環境をアカウントのレベルで完全に分離すると、境界が明確になります。 そのため、PCI DSSに準拠しない側で設定を誤っても、準拠した環境への影響を極小化できるというのは、なるほどと思いました。

また、YAGNI（You Aren't Gonna Need It、必要になるまで作らない）の原則にのっとって、「自分たちの状況に見合った技術選択」を続けているそうです。 本当に困るまではシンプルな構成を保ち続け、そのうえで、必要になったときに移行しやすいかも検討しておくという考え方です。 この考え方は、AI時代になっても、スピードを保つために重要だと思いました。

長く使われるソフトウェアを作り、育て続けるための営みは、「住まいを廃墟化させない営み」とたとえられていました。 その中で、システム全体の複雑度が高くなるほど、メンテナンスも難しくなるという話もありました。 複雑度が高いと、システムを理解するための認知負荷も増えるので、認知負荷を下げる努力は続けていく必要があると感じています。

最後に、「ビジネスを可能にする」ために、これから先も必要なエンジニアリング技術として、次の3つの力と、それぞれの中身を挙げていました。

-   問題を定義する力
    -   変化を見極める
-   解決をAIに置き換えていく力
    -   生産性を最大化させる
-   解決策と課題のバランスを測る力
    -   利益を最大化させる

私は2026年9月にSmartHRに入社したばかりで、プロダクトへの理解もキャッチアップの途中です。 「問題を定義する力」を高められるように頑張っていきたいです。

## inaoの思い出

ここからはinaoがお届けします！  
ここまでの2人とは違って、ごく個人的な思い出を、写真を中心に振り返ります。

最初は、「[YAPC::Tokyo 2026レポート —— 登壇に踊り場にランチセッション、“Glue”でつないだパッチワークな2.5日間](https://tech.smarthr.jp/entry/2026/12/10/161630)」でも紹介した前夜祭、踊り場、ランチセッション、LTの思い出です。 そのあとに、レポートでは触れていないトークや懇親会の思い出を振り返ります。

### 前夜祭の「パールスター感謝祭」

前夜祭の「[パールスター感謝祭](https://tech.smarthr.jp/entry/2026/12/10/161630#%E5%89%8D%E5%A4%9C%E7%A5%AD)」では、前述のレポートで紹介したように、私が投稿した問題も採用されて、ydahさんといっしょに回答の選択肢になるなどしました。 加えて、私が前職で編集を担当していた雑誌「[WEB+DB PRESS](https://gihyo.jp/magazine/wdpress)」が回答の選択肢になった問題も出て、うれしかったです。

![スクリーンに「第2ピリオド 第6問 御神体は？」というクイズと、「プログラミングPerl」「続・初めてのPerl」「WEB+DB PRESS」「初めてのPerl」の4つの選択肢が映っている。右手前で司会の3人が笑い、手前には参加者の後ろ姿が並んでいる](https://cdn-ak.f.st-hatena.com/images/fotolife/s/smarthr/20261210/20261210133512.jpg)

回答の選択肢の一つにWEB+DB PRESSが！

ちなみに私は、11問正解で69位でした。 コード系の問題がわからないわりには、がんばれたほうだと思います。 自分が出した問題は、写真を撮るのに夢中で回答が間に合いませんでした。

### 踊り場の「Perl Hackers Hub」

踊り場の「[Perl Hackers Hub](https://tech.smarthr.jp/entry/2026/12/10/161630#Perl-Hackers-Hubinao)」は前述した「WEB+DB PRESS」の連載「Perl Hackers Hub」にちなんだ企画で、私がオーナーを務めました。連載の著者さんを中心に、たくさんの方々がお集まりくださり、うれしかったです。

![前方の机から客席に向けて撮った自撮りの写真。手前の机に4人が座り、後ろの席の参加者がカメラのほうを向いて笑っている](https://cdn-ak.f.st-hatena.com/images/fotolife/s/smarthr/20261210/20261210133521.jpg)

踊り場企画のスタート時にパシャリ！

後日、[YAPC::Tokyo 2026事後勉強会](https://smarthr.connpass.com/event/412070/)で聴いた[Pasta-K](https://x.com/pastak)さんの「YAPC::Tokyo 2026で生み落としたコンテンツたちの狙いと今後」もおもしろかったです（p.105、111、145あたりに私関連の舞台裏も登場します）。

[speakerdeck.com](https://speakerdeck.com/pastak/yapcjapan-smarthr)

### ランチセッション

[ランチセッション](https://tech.smarthr.jp/entry/2026/12/10/161630#%E3%83%A9%E3%83%B3%E3%83%81%E3%82%BB%E3%83%83%E3%82%B7%E3%83%A7%E3%83%B3)では、僭越ながらドラ係を務めました。

![名札に「inao」と書いた人がドラとばちを持って立ち、その右で発表者のitojumさんが演台の前でマイクを持って話している](https://cdn-ak.f.st-hatena.com/images/fotolife/s/smarthr/20261210/20261210142239.jpg)

「SmartHR新卒エンジニアのあるある言いたい」を発表するitojumさんと、ドラをたたくinao

[pndcat](https://x.com/pndcat)さんは私も登場するLT「[SmartHRのエンジニアのおもしろさ、その裏側](https://tech.smarthr.jp/entry/2026/12/10/161630#SmartHR%E3%81%AE%E3%82%A8%E3%83%B3%E3%82%B8%E3%83%8B%E3%82%A2%E3%81%AE%E3%81%8A%E3%82%82%E3%81%97%E3%82%8D%E3%81%95%E3%81%9D%E3%81%AE%E8%A3%8F%E5%81%B4pndcat)」をしてくれて、恥ずかしながらもうれしかったです。

![ホールのスクリーンに「SmartHRのエンジニアにしかないおもしろさ」と題したスライドが映っている。「編集者のいなおさんがいること！」という項目に、「SmartHRのDevRel」「前職はWEB+DB PRESSの編集長」「去年のYAPCゲストスピーカー」と続き、inaoの写真が載っている。スクリーンの右下でドラを持ったinaoが椅子に座ってスライドを見上げ、右の演台で登壇者が話している](https://cdn-ak.f.st-hatena.com/images/fotolife/s/smarthr/20261216/20261216172631.jpg)

「SmartHRのエンジニアのおもしろさ、その裏側」を発表するpndcatさん

### itojumさんのLT

itojumさんのLT「[技術書典に初同人誌を出してみた報告会](https://tech.smarthr.jp/entry/2026/12/10/161630#%E6%8A%80%E8%A1%93%E6%9B%B8%E5%85%B8%E3%81%AB%E5%88%9D%E5%90%8C%E4%BA%BA%E8%AA%8C%E3%82%92%E5%87%BA%E3%81%97%E3%81%A6%E3%81%BF%E3%81%9F%E5%A0%B1%E5%91%8A%E4%BC%9Aitojum)」では、私がアドバイザリーボードの一人を務めた本を書くハッカソンイベントの[Bookathon](https://tech.smarthr.jp/entry/2026/08/10/110305)を紹介してくれていました。

![ホールのスクリーンに「Bookathon Vol.2」と題したスライドが映っている。本を書くハッカソンイベント「Bookathon Vol.2」の告知ページが載っている。右奥の演台で登壇者が話している](https://cdn-ak.f.st-hatena.com/images/fotolife/s/smarthr/20261210/20261210133550.jpg)

itojumさんのLTでBookathonが！

### fujiwaraさんのトーク

ここからは、前述したレポートでは触れていないfujiwaraさんのトーク、lestrratさんのキーノート、懇親会の思い出です。

[藤原俊一郎](https://x.com/fujiwara)さん（fujiwara）のトーク「[すべてのものはパッチである](https://fortee.jp/yapc-tokyo-2026/proposal/364b54ba-a56c-42b5-9b55-ea57cc03a8c1)」では、「WEB+DB PRESSは命の恩人」とまでおっしゃってくださり、ありがたすぎました。

![ホールのスクリーンに「2000年ごろ」と題したスライドが映っている。「こんな仕事のしかたをしていては死ぬな」という一文と、WEB+DB PRESS Vol.108（2018年）の表紙と記事のページが載っている。右の演台で登壇者が話している](https://cdn-ak.f.st-hatena.com/images/fotolife/s/smarthr/20261210/20261210133538.jpg)

fujiwaraさんのトークでWEB+DB PRESSが！

### lestrratさんのキーノート

[牧大輔](https://x.com/lestrrat)さん（lestrrat）のキーノート「[キャリアについてひとつだけ伝えるなら](https://fortee.jp/yapc-tokyo-2026/proposal/be20e703-ab4b-42a4-9065-b8b17e4dcdf3)」でも、「WEB+DB PRESS」や「[Perl徹底攻略](https://gihyo.jp/book/2013/978-4-7741-5864-8)」が登場しました。

![ホールのスクリーンに、WEB+DB PRESS、Go言語の本、Perlの本など、技術書や雑誌の表紙が重ねて映っている。右の演台で登壇者が話している](https://cdn-ak.f.st-hatena.com/images/fotolife/s/smarthr/20261210/20261210133609.jpg)

lestrratさんのキーノートでWEB+DB PRESSとPerl徹底攻略が！

また、SmartHR Tech Blogの「[教えて先輩！ 牧大輔さんインタビュー](https://tech.smarthr.jp/entry/2024/08/21/104734)」も紹介してくださいました。

![ホールのスクリーンに、SmartHR Tech Blogの記事「教えて先輩！牧大輔さんインタビュー ——【後編】ポストコロナの新しい技術イベント、YouTubeで銀の盾」が映っている。右の演台で登壇者がスマートフォンを手に話している](https://cdn-ak.f.st-hatena.com/images/fotolife/s/smarthr/20261210/20261210133627.jpg)

lestrratさんのキーノートでSmartHR Tech Blogが！

### 懇親会での「サブテク入りたい」

懇親会では、Larry Wallさんなど錚々たるメンバーといっしょに「サブテク入りたい」と色紙に書かせていただき、最終日のクロージングでも紹介されて光栄でした。 Larry Wallさんは、お話のされ方がとってもおだやかで、お人柄を感じました。

![スクリーンに、金屏風の前で「サブテク入りたい」と書いた色紙を持って並ぶ人たちの集合写真が映っている。右下にYAPC::Tokyo 2026のロゴがある](https://cdn-ak.f.st-hatena.com/images/fotolife/s/smarthr/20261210/20261210133636.jpg)

最終日のクロージングで「サブテク入りたい」の写真が！

[kiyo-shit.hatenablog.com](https://kiyo-shit.hatenablog.com/entry/2026/11/30/122518)

## 感想

最後に、ydahとnaitohとinaoが、それぞれイベント全体を振り返ります。

### 最初で最後のYAPC::Japan（ydah）

今回が私にとって最初で最後のYAPC::Japanとなりました。

個人的にとてもうれしかったのは、Larry Wallさんにお会いできたことです。 お会いできただけでも十分にうれしいのですが、ちゃんとお話もでき、『Programming Perl』にサインまでいただいてしまいました。

![『Programming Perl』の扉のページ。ピンク色の「There's More Than One Way To Do It!」の下に、黒いペンでLarry Wallさんのサインが書かれている。左下にはラクダのスタンプがある](https://cdn-ak.f.st-hatena.com/images/fotolife/s/smarthr/20261223/20261223142109.png)

サインしてもらった

本編1日目のまつもとゆきひろさんとLarry Wallさんの対談をはじめ、普段Rubyのコミュニティにいる私にとって、PerlとRubyのつながりを感じる機会が多い3日間でした。 私自身も本編2日目にはRubyコミッターのお二人をお招きして、踊り場でパーサーについて語り合う「Parser蠱毒」という企画をやっていました。 （結局どこに行ってもパーサーの話をしていますね。） 普段Rubyのカンファレンスではお会いする機会のない方々も交えて、ああでもないこうでもないとパーサーの話を楽しめて、とても充実した時間を過ごせました。

さて、今回のYAPCでいろいろな発表を聴いて、私も作ってみたくなったものがあります。 プレゼンテーションツールです。 （そこなのかという話はありますが……。）

私が発表を見た方のうち何人かは[Peitho](https://mizzy.org/blog/2026/07/03/1/)を、tokuhiromさんはmutsuの発表で[presen5](https://64p.org/talks/20261129-yapc-tokyo-mutsu/)を使っていました。 最初はどうやってスライドを表示しているのだろうかと気になっていたのですが、そのうちに私も自分で作ったツールで発表してみたくなってきました。 ということで、今はRubyでプレゼンテーションツールを作っています。

こうして振り返ってみると、初参加にもかかわらず、前夜祭、トーク、踊り場、ランチセッションとずいぶんいろいろなところに顔を出しました。 20年にわたってYAPCをつないできてくださったみなさん、運営スタッフのみなさん、スポンサーのみなさん、登壇者のみなさん、参加者のみなさん、本当にありがとうございました！ またどこかでお会いしましょう！

### YAPCのコミュニティ（naitoh）

私にとっても、今回が最初で最後のYAPC::Japanとなりました。

普段の私はRubyのコミュニティによく参加しているので、YAPCのコミュニティはアウェイなのかなと考えていました。 ところが、そんなことはまったくなく、技術全般にわたって濃い内容のトークが盛りだくさんで、大変面白かったです。

今回は、[riywo](https://x.com/riywo)さんのハンズオン「[Transformer をあなたの言語で ― 60分で書く LLM 推論、 Transformer 道場](https://fortee.jp/yapc-tokyo-2026/proposal/f906a131-006c-4cfd-9c3c-e04013310f2d)」に参加しました。 LLMのもとになっているTransformerというモデルの推論を、60分で実装するハンズオンです。 私は、Ruby用のデータ処理ツールを提供するプロジェクトの[Red Data Tools](https://red-data-tools.github.io/ja/)で活動しているので、Transformerの推論エンジンをRubyで書きたくなりました。 お正月休みにトライしたいです。

現在の運営体制による、従来の規模と内容でのYAPC::Japanの開催は、今回が最後です。 運営スタッフのみなさん、本当にお疲れさまでした。 私自身、Redmineの勉強会である[redmine.tokyo](https://redmine.tokyo/)のスタッフを15年ほど続けています。 その経験からも、これだけの規模のカンファレンスを長く続けるには、多大な労力と時間が必要だったのだろうと思います。 感謝の念に堪えません。 あらためて、運営スタッフのみなさん、スポンサーのみなさん、登壇者のみなさん、参加者のみなさん、YAPCのコミュニティのみなさん、ありがとうございました！

### YAPCに感謝（inao）

ゲストとしてお招きいただいた[YAPC::Fukuoka 2025](https://yapcjapan.org/2025fukuoka/)でのトーク「[ある編集者のこれまでとこれから —— 開発者コミュニティと歩んだ四半世紀](https://fortee.jp/yapc-fukuoka-2025/proposal/1a8f9acd-4729-407c-997c-f08d4eddb894)」でも言ったのですが、私は[YAPC::Asia Tokyo](https://japan.perlassociation.org/entry/yapc#YAPCAsia-Tokyo)の初回から参加しており、前職、現職ともにたいへんお世話になっています。

[tech.smarthr.jp](https://tech.smarthr.jp/entry/2025/11/25/134453#%E3%82%B2%E3%82%B9%E3%83%88%E3%83%88%E3%83%BC%E3%82%AF%E3%81%82%E3%82%8B%E7%B7%A8%E9%9B%86%E8%80%85%E3%81%AE%E3%81%93%E3%82%8C%E3%81%BE%E3%81%A7%E3%81%A8%E3%81%93%E3%82%8C%E3%81%8B%E3%82%89--%E9%96%8B%E7%99%BA%E8%80%85%E3%82%B3%E3%83%9F%E3%83%A5%E3%83%8B%E3%83%86%E3%82%A3%E3%81%A8%E6%AD%A9%E3%82%93%E3%81%A0%E5%9B%9B%E5%8D%8A%E4%B8%96%E7%B4%80inao)

[speakerdeck.com](https://speakerdeck.com/inao/yapc-fukuoka-2025?slide=21)

ここまで見てきたように、最後のYAPC::Japanでも直接、間接にさまざまなことに関わらせていただきました。 そして、現職の仕事はもちろん、2023年に休刊した「WEB+DB PRESS」に触れてくださる方が多くいました。 それらを受けて、今後も、これまでお世話になった方々に恥ずかしくない仕事をしていきたいという思いを新たにしました。

私も、そしてきっとたくさんのPerl Mongerも、スポンサーLTでの[kazeburo](https://x.com/kazeburo)さんと同じく、YAPC::AsiaとYAPC::Japanに関わったすべての方へ感謝しています。

![ホールのスクリーンに、大きな「感謝」の文字と「YAPC::Asia / YAPC::Japan に関わった全ての方へ」という一文が映っている。右の演台で登壇者が話している](https://cdn-ak.f.st-hatena.com/images/fotolife/s/smarthr/20261210/20261210133648.jpg)

YAPC::AsiaとYAPC::Japanに関わったすべての方へ「感謝」（kazeburoさんの[スポンサーLT](https://speakerdeck.com/kazeburo/yapctokyo2026-sakurainternet-lt)より）

## We Are Hiring!

SmartHRでは、PerlやRubyをはじめとする技術のコミュニティやOSSの活動を楽しみながら、一緒にプロダクトを作っていく仲間を募集中です！

少しでも興味を持っていただけたら、カジュアル面談でざっくばらんにお話ししましょう！

[recruit.smarthr.co.jp](https://recruit.smarthr.co.jp/engineer/)

![YAPC::Tokyo 2026のロゴとスポンサーのロゴが並んだパネルの前で、17人が3列になり、ピースや親指を立てるポーズをとっている](https://cdn-ak.f.st-hatena.com/images/fotolife/s/smarthr/20261204/20261204164902.jpg)

現地に参加したSmartHRのメンバーで集合写真

撮影：inao, natty