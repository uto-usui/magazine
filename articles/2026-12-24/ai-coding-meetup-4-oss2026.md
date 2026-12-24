---
title: "AI Coding Meetup #4 — OSSメンテナと話す2026年の変化とこれからを開催しました"
source: "https://tech.layerx.co.jp/entry/ai-coding-meetup-4-oss-maintainers"
publishedDate: "2026-12-24"
category: "engineering"
feedName: "LayerX エンジニアブログ"
author: "serimaryo"
---

> **Note:** Full content could not be retrieved. [Read the original article](https://tech.layerx.co.jp/entry/ai-coding-meetup-4-oss-maintainers)

こんにちは。すべての経済活動を、デジタル化したい CTO 室の [@serima](https://x.com/serima) です。

12月21日（月）、LayerX では「AI Coding Meetup #4 OSSメンテナと話す2026年の変化とこれから」を開催しました。

積雪の予報が出ており開催が危ぶまれましたが、無事に登壇者・参加者のみなさんと、AI 時代の OSS の開発・利用・保守についてじっくり話す時間を取ることができました。

[layerx.connpass.com](https://layerx.connpass.com/event/413119/)

## 開催の背景

AI Coding Meetup は「AI Coding × チーム開発 × 組織での実践」をテーマにした LayerX のイベントシリーズです。

2025年10月の第3回では、AI Coding Agent によって開発スピードが上がるなかで、プロダクトのコード品質をどう保つかを議論しました。

第4回で OSS に焦点を当てたのには、2026年の OSS コミュニティの変化があります。AI が生成した低品質なコードや提案が大量に届く AI Slop への対応として、Pull Request の受け付けを停止したり、貢献の受け入れ方を見直したりする動きがありました。

直近では、Go チームが「[Go Contributions in the LLM Era](https://go.dev/blog/llm-era)」というブログを公開しています。 LLM によって変更提案の総数は直近3カ月で前年同期の2倍以上に増え、カジュアルな貢献は3倍になる一方で、その採択率は30%に下がっている、と。 そのうえで、提出者が自分で変更をレビューし、1行ずつ説明できること、AI ツールを co-author にしないことなどを貢献者に求めています。LLM で誰でももっともらしいコードを出せるようになったからこそ、問いは「何を出すか」から「なぜ出すのか」に移り、その判断がこれまで以上に重要になった、という指摘です。

AI で実装しやすくなった今、何を作り、どこまで提供するのか。利用者からの要望をどこまで受け入れ、何を見送るのか。個人で OSS を作る立場と、多くの開発者が関わる OSS を保守する立場の両方から、2026年に何が変わったのかを振り返り、2027年の開発現場を考える。そんな場にしたいと考えました。

オープニングでは「なぜこのイベントをやろうと思ったのか？」として、次のような話をしました。

-   AI で作りやすくなった今、「何を作り、何を受け入れるか」を考えたい
-   OSS メンテナーの実体験から、品質や設計思想を守る判断を学びたい
-   その知見を、日々のプロダクト開発やチームの意思決定に活かしたい
-   ここに集ったみなさんとのディスカッションを通じて、OSS そのものについても OSS コミュニティについても考えるきっかけになるとうれしい

また、LayerX の OSS スポンサーシップ制度の紹介もしました。この制度は昨年5月から運用しており、現在4名の OSS メンテナーをスポンサーしています。イベント当日に公開した「Hono メンテナの yusukebe さん・usualoma さんのスポンサーになりました」のブログにも触れさせていただきました。

[tech.layerx.co.jp](https://tech.layerx.co.jp/entry/hono-sponsorship)

## 登壇者

-   **Yusuke Wada（[@yusukebe](https://x.com/yusukebe)）** — Cloudflare, Inc. / Developer Advocate。Hono の作者・メンテナー。
-   **Shunsuke Suzuki（[@szkdash](https://x.com/szkdash)）** — OSS Maintainer。aqua、pinact、tfcmt などの CLI を開発。
-   **Masaaki Goshima（[@goccy54](https://x.com/goccy54)）** — LayerX Enabling Team / Software Engineer。2012年から OSS を開発し、30を超えるリポジトリをメンテナンス。
-   **Takuma Shibuya（[@sivchari](https://x.com/sivchari)）** — LayerX Enabling Team / Software Engineer。モデレーターを担当。Go Conference 主催、Kubernetes SIGs / Argo CD メンテナー。

## 当日の内容

19:00 に sivchari さんのオープニングでスタートし、パネルトークでは、次のようなテーマをもとに話が盛り上がりました。

-   なんで OSS やってるの？
-   2026年、OSS 開発は何が変わった？
-   AI が書いた PR、どこまでレビューするか
-   OSS 開発、ゼロからはじめるとしたら？
-   メンテナが嬉しい issue / PR とは
-   それでも、なぜ OSS をやるのか

当日の模様をアーカイブとして公開しました。登壇者の皆さん同士の雰囲気もぜひお楽しみください。

[www.youtube.com](https://www.youtube.com/live/97Kq9f9rCDA?si=-lk8EEgOC6I5hKs0)

## 参加者の声

登壇者を除く31名の方にご参加いただき、アンケートの平均満足度は5点満点中4.6を超えました。参加者のみなさんからは、次のような声が寄せられています。

-   大きな OSS のメンテナーのリアルな苦労話を聞けて、開発意欲を刺激された
-   多角的な視点から意見が交換されていて、自分の業務に落とし込める内容が多かった
-   普段使っている OSS の作者や、OSS で活動している人の考え・雰囲気に触れられて楽しかった
-   AI をめぐる状況が変わっても、OSS の魂は続くのだと感じられた
-   2026年を振り返り、2027年も面白がりながら、必要とされる存在でいたいと思った

また、X でもポジティブな感想ポストを複数いただきました。

> 「AI Coding Meetup #4 OSSメンテナと話す2026年の変化とこれから」に一個人として参加しました。とてもニッチで狭く濃い話ができて、とても満ち足りた時間になりました。ありがとうございました！[#aicoding](https://x.com/hashtag/aicoding?src=hash&ref_src=twsrc%5Etfw)
> 
> — Takuto Wada (@t\_wada) [2026年12月21日](https://x.com/t_wada/status/2135003697440850131?ref_src=twsrc%5Etfw)

> [#aicoding](https://x.com/hashtag/aicoding?src=hash&ref_src=twsrc%5Etfw) twada さんのプライベートリポジトリの具体の話もめちゃくちゃ気になってたので懇親会で話聞けて最高だった
> 
> — まっちまー / Fumiaki MATSUSHIMA (@mtsmfm) [2026年12月21日](https://x.com/mtsmfm/status/2135002147498705111?ref_src=twsrc%5Etfw)

## 登壇者の感想ポスト

> こちらのイベントで対談してきましたー！ここでしか話せない話題で楽しかったと思います！2027年、OSSでおもろいことしたいですね！
> 
> AI Coding Meetup #4 OSSメンテナと話す2026年の変化とこれから [https://t.co/WB3xbrkU2p](https://t.co/WB3xbrkU2p) #aicoding
> 
> — Yusuke Wada（@yusukebe） [https://x.com/yusukebe/status/2135016482233106816](https://x.com/yusukebe/status/2135016482233106816)

* * *

> 「AI Coding Meetup #4 OSSメンテナと話す2026年の変化とこれから」で登壇しました。 著名な OSS をメンテしてきた方々のリアルな話が聞けて面白かったですし、皆さんの来年の野望が聞けてとても楽しみです。 自分も負けじと OSS やっていきます。 ありがとうございました！ #aicoding
> 
> — Shunsuke Suzuki（@szkdash） [https://x.com/szkdash/status/2135010157964996619](https://x.com/szkdash/status/2135010157964996619)

* * *

> 昨日は 「AI Coding Meetup #4 OSSメンテナと話す2026年の変化とこれから」にご参加いただいき、ありがとうございました！
> 
> モデレーター初めてでうまくできていたかはわかりませんが、色々な実体験をパネルディスカッション、懇親会で聞けてとても楽しかったです！ #aicoding
> 
> — Takuma Shibuya（@sivchari） [https://x.com/sivchari/status/2135219765392359485](https://x.com/sivchari/status/2135219765392359485)

* * *

> 本日OSS開発に関するイベントで登壇をさせて頂きました！自分の体験談でイベントに貢献できるか不安だったのですが、終わってみればとても盛り上がり、来てくださった方々に面白かったと言っていただける会になり良かったです。普段お話しできない方々と話せて幸せでした…！ #aicoding — Masaaki Goshima（@goccy54） [https://x.com/goccy54/status/2135028522020479170](https://x.com/goccy54/status/2135028522020479170)

## おわりに

来年は、2026年を超える変化が OSS コミュニティに待ち構えているかもしれません。

良い意味で変化を楽しみながら、OSS 活動がサステナブルに運営できるよう微力ながら応援していきたいと考えています。また、ご登壇いただいたみなさんの「野望」の実現も楽しみにしています！ （野望の内容については、ぜひアーカイブ動画をご覧ください！）

![](https://cdn-ak.f.st-hatena.com/images/fotolife/s/serimaryo/20261224/20261224100131.jpg)

ご参加いただいたみなさん、ご登壇いただいたみなさん、本当にありがとうございました！