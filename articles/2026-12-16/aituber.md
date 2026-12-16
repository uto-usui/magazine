---
title: "フルデュプレックスなモデルでAITuber同士の掛け合い動画を作ってみよう"
source: "https://developers.cyberagent.co.jp/blog/archives/68429/"
publishedDate: "2026-12-15"
category: "frontend"
feedName: "CyberAgent Developers Blog"
author: "ohira_yoshiki"
---

## はじめに

[CyberAgent Developers Advent Calendar 2026](https://adventar.org/calendars/12887) 16日目の記事です。  
CyberAgent AI lab Agent Developmentチームの大平です！  
主に対話システム関連の研究開発をしています。  
AIの発展著しい昨今ですが、対話システム界隈では「実用的な日本語Full-duplexはまだか！？」という話をよく耳にします。

今日は良い機会なので、Full duplex モデルを使って簡単なデモを作ってみて、その過程でFull-duplexモデルの良いところ悪いところ、周辺技術などリアルな肌感を得てみようという試みです！  
話は聞いたことあるけど触ったことないという人向けに書いていきます！

### フルデュプレックスとは何か

従来の音声ボットの多くは、ASR（音声認識）→ テキスト LLM → TTS（音声合成）を直列につなぐ半二重（half-duplex）寄りの構成です。相手が話し終わるのを待ってから返事を作ります。トランシーバーや、古い IVR に近い感覚です。

フルデュプレックスは、聞きながら喋れる双方向の音声対話です。割り込み（barge-in）、相槌（backchannel）、発話の重なりを、ターン境界の外で扱おうとします。人間の会話では発話の重なりが会話時間の 1〜2 割程度ある、という古典的な観察もあります（Çetin & Shriberg 2006 など）。

研究のオープンモデルでは [Moshi](https://kyutai.org/blog/2024-07-03-meet-moshi/)（Kyutai, 2024）、[PersonaPlex](https://research.nvidia.com/labs/adlr/personaplex/)（NVIDIA）、日本語の [J-Moshi](https://nu-dialogue.github.io/j-moshi/)（名古屋大）などがあり、音声を連続ストリームとして生成し、役割・声の条件付けや日本語対応が進んでいます。クラウド側では OpenAI Realtime / GPT-Live や Gemini Live のように、WebRTC・WebSocket・SIP 経由で電話やブラウザ向けの低遅延対話を API として出す流れがあります。

### ざっくり経緯

1.  **〜2020s 前半**: 実用はほぼ ASR–LLM–TTS。
2.  **2022 前後**: Meta の [dGSLM](https://speechbot.github.io/dgslm/) などが、テキストなしで二チャンネル雑談を生成。間は近づくけど中身はまだ弱い、と論文側も書いている。
3.  **2024**: [Moshi](https://arxiv.org/abs/2410.00037) がリアルタイム full-duplex spoken LLM として話題に（理論 160ms・実測およそ 200ms 級）。
4.  **2025**: 日本語初の系統として [J-Moshi](https://www.nagoya-u.ac.jp/researchinfo/result/2025/02/-ai-j-moshi.html) 公開。雑談寄りで指示追従は弱い、と作者も明記しています。
5.  **2025〜2026**: Realtime / Gemini Live が電話・サポートデモの土台に。PersonaPlex は役割テキスト＋声でキャラを縛れる。

デモで電話っぽく喋れる段階から、役割付き・回線付き・多言語へ部品が増えている、というのがいまの地図です。

### まずは音を聴いてみる

ひとまずいろいろ聴き比べてみましょう。

**英語**

PersonaPlex（[NVIDIA](https://research.nvidia.com/labs/adlr/personaplex/)。L=ユーザー / R=モデル）

[https://research.nvidia.com/labs/adlr/files/personaplex/backchannel.mp3](https://research.nvidia.com/labs/adlr/files/personaplex/backchannel.mp3)

引用：[PersonaPlex 公式ページ](https://research.nvidia.com/labs/adlr/personaplex/)（NVIDIA）のサンプル音声「Natural Backchanneling」

OpenAI Advanced Voice / Live（[元動画](https://www.youtube.com/watch?v=Mckd-FhJlp0)）

引用：[Learning a new language with ChatGPT Advanced Voice Mode](https://www.youtube.com/watch?v=Mckd-FhJlp0)（OpenAI / YouTube）

**日本語**

OpenAI ChatGPT Voice / GPT-Live — ひまり・りんどう（[OpenAI Japan](https://www.youtube.com/watch?v=T73nn-VmQwc)）

引用：[ChatGPT Voice に新しい声が仲間入り！](https://www.youtube.com/watch?v=T73nn-VmQwc)（OpenAI Japan / YouTube）

OpenAI ChatGPT Voice — 電話みたいに話す（[同](https://www.youtube.com/watch?v=6pIQtQ00S6k)）

引用：[いつもの電話で話すみたいに ChatGPTに話しかけて](https://www.youtube.com/watch?v=6pIQtQ00S6k)（OpenAI Japan / YouTube）

J-Moshi（[公式](https://nu-dialogue.github.io/j-moshi/)）

[https://nu-dialogue.github.io/j-moshi/static/video/oh-1-title.mp4](https://nu-dialogue.github.io/j-moshi/static/video/oh-1-title.mp4)

引用：[J-Moshi 公式ページ](https://nu-dialogue.github.io/j-moshi/)（名古屋大学 東中研究室）のデモ動画

どう思われましたかね！？

個人的にはPersonaPlexは流石だなという印象です。本当に人が話しているように思える。日本語だとJ-Moshiが同じ感じに聞こえます。OpenAIはこれはこれで自然なんですが、なんというか、AIアシスタントとしての自然さのイメージに近い。自然さの方向性がちょっと違いますよね。

業務用途（受付、案内、ナビ）とかならOpenAI方面の自然さで良い気もするのですが、Youtuberなどのエンタメ方面に寄るなら、あの息遣いや生々しさ、リアリティを求めるならJ-Moshi系って感じですかね。

ただ、それなら PersonaPlex と J-Moshi を使えばいい、とはなりません。実際には指示追従、長時間の対話、ツール呼び出しや発話指示といった外部からの制御も要ります。そこを並べるとこうなります。

要件

OpenAI Live 系

PersonaPlex

J-Moshi

自然さの方向

AI アシスタントとして自然

人として自然

人として自然

日本語

◯ 日本語専用の声あり

× 英語のみ

◯

指示追従

◯

△ 開始時の役割プロンプト＋声サンプルで縛る

× 作者も「指示に従った応答はできない」と明記

長時間の対話

◯ セッション上限 60 分

△ 役割と声は保持されるが、会話の記憶は直近約 2.5 分

△ Moshi 系の短いコンテキスト

ツール呼び出し

◯

× モデルに機能なし

×

途中からの発話指示

◯

× 公式にはなし（DualMind の inject は外付け）

×

ライセンス

商用 API

重みは公開

CC BY-NC（商用は要確認）

根拠: [PersonaPlex 論文](https://arxiv.org/abs/2602.06053) / [PersonaPlex README](https://github.com/NVIDIA/personaplex) / [Oracle の PersonaPlex×LiveKit 試作](https://blogs.oracle.com/cloud-infrastructure/healthcare-agent-nvidia-personaplex-livekit) / [J-Moshi](https://github.com/nu-dialogue/j-moshi) / [OpenAI Realtime](https://developers.openai.com/api/docs/guides/voice-sip)

ToolCallが世に出てきた時にも思ったのですが、OpenAIの中の人はエンジニア的な思想というか、社会実装を念頭においた機能開発をされている印象です。エンジニアの立場で「これが一番欲しい！」と思ったものを真っ先に公開してくれるのはいつもOpenAIですね。

[https://openai.com/ja-JP/index/continuous-voice-interaction-with-gpt-live/](https://openai.com/ja-JP/index/continuous-voice-interaction-with-gpt-live/)

上の記事も面白いです。現状の技術で使えるレベルにまで到達させるアーキテクチャの最適解という感じがしてちょっと美しさまで感じます。今回もFull-duplexモデルを使って現場で使えそうな形にいち早く仕上げてこられましたね。

そういえば、AITuber で有名な「AIしずく」さんも、いまの配信はカスケード型（VLM・ASR・LLM・TTS）だそうです（[解説動画](https://www.youtube.com/watch?v=pUYmYgx2dtU)）。ただ運営の Shizuku AI さんは、Live2D のモーションまで出せる日本語のフルデュプレックスモデル「[Shizuku-Duplex](https://shizuku.ai/blog/1/)」を発表していて、公開が楽しみですね！

* * *

## Full duplexモデルを使って遊んでみよう

といっても、ただ公式ページ通りに動かすだけではカタログスペックの確認にしかなりません。具体的な使用状況を想定してデモを作ってみないと「研究レベル」と「実用レベル」の間を埋める壁は見えてきません。ということでなんでもいいので一つテーマを設定してみます。

今回は「AITuber同士の掛け合い」をやってみましょう。Full duplexの良いところは発話の重なりとかターンテイクのリアリティ、話者同士が話が盛り上がっている感とかその辺りにあると思います。それを活かすシンプルなアイデアの一つです。

* * *

全部実装する前にOSSに頼りましょう。調べた感じこの辺りが良さそうですね。

-   [DualMind+1](https://github.com/dg1kjd/dualmind-plus-one)：PersonaPlex を2体同時に動かして会話させる OSS。割り込みも相槌も出る
-   [Character Voice Booth](https://github.com/lnm8910/personaplex-character-voice-booth/)：こちらも PersonaPlex を使う OSS。ただし片方が喋り終わってから相手に渡す交互方式なので、相槌はほぼ出ない
-   [J-Moshi](https://huggingface.co/nu-dialogue/j-moshi-ext)：日本語のフルデュプレックスモデル。二人で喋らせる OSS は見当たらなかったので、2体をつなぐ部分は自作

研究の世界では、Moshi-Face や FacePlex のように、音声と一緒に顔の動きまで生成する取り組みも進んでいます。

OpenAI の Live 系は、アシスタントとしての完成度は高いのですが、今回作りたいキャラ同士の掛け合いとは声の方向性が少し違うので見送ります。J-Moshi は日本語で自然に話せる貴重なモデルですが、今回のように長時間しゃべらせたり、キャラ設定に沿わせたりする使い方は想定された用途の外なので、今回は英語でやってみることにします。本当は日本語でやりたかったのですが、きっと近いうちに日本語対応の良い Full duplex モデルが出てくると信じて、この記事ではその先の実装を検証してみましょう。

* * *

### DualMind

-   リポジトリ: [dg1kjd/dualmind-plus-one](https://github.com/dg1kjd/dualmind-plus-one)
-   中身: NVIDIA PersonaPlex（Moshi系）を2インスタンス並列
-   公式 Live Demo は当時 404 だったので、自前起動しました

```
python -m moshi.conference --device-a cuda:0 --device-b cuda:1 --static conference_ui --port 8999
```

RunPod Proxy 経由なら、SSL なしの方が繋がりやすいことがあります。

-   Sophia（Mind A）× Marcus（Mind B）、Philosopher プリセット
-   約63秒録音（UI は波形＋字幕のみ。まだアバターなし）
-   VRAM 約 19.3 GB × 2（配置・バージョンで変わりうる）

![DualMind の画面。左右に AI Mind A と AI Mind B のパネルがあり、それぞれの声の波形と、喋った内容の字幕が表示されている](https://developers.cyberagent.co.jp/blog/wp-content/uploads/2026/12/dualmind_ui.png)

DualMind UI（ライブ）

[https://developers.cyberagent.co.jp/blog/wp-content/uploads/2026/12/dualmind\_recording.mp3](https://developers.cyberagent.co.jp/blog/wp-content/uploads/2026/12/dualmind_recording.mp3)

DualMind の録音（約63秒）

![](https://developers.cyberagent.co.jp/blog/wp-content/uploads/2026/12/dualmind_wave.png)

波形

字幕（A＝Sophia、B＝Marcus）:

> **B**: Hello. Hi, what’s going on? Hi, my name is Amit.（やあ、調子どう？ 僕はアミット）  
> **A**: Hi, my name’s Lisa. Sorry, I didn’t hear you.（こんにちは、リサです。ごめん、聞こえなかった）  
> **B**: Okay, where are you from?（で、どこに住んでるの？）  
> **A**: I’m in Indiana.（インディアナだよ）  
> **B**: Oh, I’m in Los Angeles. I’m in Westwood, actually.（へえ、僕はロサンゼルス。ウエストウッドなんだ）  
> **A**: Oh, really? Wow. My husband’s parents and his brother still live out in California.（えっ本当？ 夫の両親とお兄さんがまだカリフォルニアにいるの）  
> **B**: Oh, that’s really nice. What part of California are they in?（いいね。カリフォルニアのどのあたり？）  
> **A**: My husband was born in, like, a town called La Habra. I don’t know if you’re familiar with that.（夫はラ・ハブラって町の生まれで。知ってるかな）  
> **B**: No… I’ve never been there before, but it sounds like a really nice place.（いや、行ったことないけど、良さそうなところだね）  
> **A**: Yeah, it’s kind of close to Disneyland, so it’s nice.（うん、ディズニーランドの近くだから良いところだよ）  
> **B**: So you’ve been living in Indiana all your life?（じゃあずっとインディアナに住んでるの？）  
> **A**: No, I’m actually born in California. That’s where I was born and raised.（ううん、実はカリフォルニア生まれ。そこで育ったの）

設定では Sophia と Marcus なのに、本人たちは Lisa と Amit を名乗っているのがちょっと面白いところです。

### Voice Booth

次は [personaplex-character-voice-booth](https://github.com/lnm8910/personaplex-character-voice-booth/)。README は Colab＋A100 前提ですが、RTX 4090 1枚でも動きました。

仕組みはシンプルで、片方のキャラが喋った音声を録って、それを相手のキャラへの入力にして返事を作る、を交互に繰り返します（中身は `moshi.offline` の呼び出し）。入力と同じ長さの返事しか出ないので、最初に渡す無音は 8 秒以上にしておくのが無難です。

8 秒×4 ターンで作った音声（約33.5秒）:

[https://developers.cyberagent.co.jp/blog/wp-content/uploads/2026/12/booth\_long.mp3](https://developers.cyberagent.co.jp/blog/wp-content/uploads/2026/12/booth_long.mp3)

Voice Booth の録音（約33.5秒）

![](https://developers.cyberagent.co.jp/blog/wp-content/uploads/2026/12/booth_wave.png)

波形

字幕:

> **Marcus**: Hello, thanks for calling Marcus. How can I help you today?（お電話ありがとうございます、マーカスです。ご用件は？）  
> **Luna**: Oh, hi Marcus. Nice to meet you over the phone. So what are you looking for help with?（あ、マーカスさん、はじめまして。それで、どんなご用件ですか？）  
> **Marcus**: Hello, you’re speaking with… Nice to meet you too. I’m a hiring manager.（もしもし、こちらは……はじめまして。採用担当です）  
> **Luna**: Hello, this is Luna, a curious AI researcher. How can I help you today?（もしもし、好奇心旺盛な AI 研究者のルナです。ご用件は？）

聴いてみると分かるんですが、二人とも「ご用件は？」と聞き合っていて、毎ターン挨拶からやり直しているんですよね。相手の話を受けて返すというより、毎回電話を取り直している感じです。「2キャラ掛け合い」と書いてあっても、同時に聞いて喋るフルデュプレックスの掛け合いとは別物なので、一度聴いておくと違いがよく分かります。

### J-Moshi ×2（日本語は自作でつなぐ）

日本語でやりたい人向けです。モデルは [nu-dialogue/j-moshi-ext](https://huggingface.co/nu-dialogue/j-moshi-ext) を使いました。

J-Moshi は公式には1対1の対話しか用意されていないので、二人で喋らせる部分は自作しました。RTX 4090 2枚に1体ずつ載せて、片方の声をもう片方の耳に流し込む形です。

ハマりどころは2つありました。

-   moshi のバージョンは `pip install "moshi<=0.2.2"` に固定する
-   GPU ごとにプロセスを分ける。1つのプロセスで2枚使うと、片方が無音になりがちでした

録った音声（最初の約2分30秒、左が A・右が B）:

[https://developers.cyberagent.co.jp/blog/wp-content/uploads/2026/12/jmoshi\_banter\_stereo.mp3](https://developers.cyberagent.co.jp/blog/wp-content/uploads/2026/12/jmoshi_banter_stereo.mp3)

J-Moshi ×2 の録音（約2分30秒）

![](https://developers.cyberagent.co.jp/blog/wp-content/uploads/2026/12/jmoshi_wave.png)

波形

字幕（17秒あたりから）:

> **B**: はい、じゃあ早速ですけど、もう早速テーマいこうかなと思うんですけど、どうでしょうか  
> **A**: はいはいはい。えっとですね、全然関係ないんですけど、私は最近ハマってることがあって  
> **B**: うん、うん  
> **A**: 私は結構いろいろ音楽系を触ったりとか……あと最近はゲームをするようになってきたんですね  
> **B**: うん、うん、うん  
> **A**: ちょっと前なんですけど、1カ月めっちゃやってたのが、スマホゲームみたいなやつなんですけど、インディーガッツって分かりますか  
> **B**: えっ、そうなんですね。じゃあ結構あれなんですね、昔のはみんなやってたような感じなんですね  
> **A**: あっ、そうですそうですそうです

ちゃんと相槌を打ちながら聞いていて、日本語の会話っぽさはすごいんですよね。ガチのラジオかと思うレベル。ただ、全体的に何を言っているかちょっと分かりづらいのと、続けるとだんだん会話が破綻してくるので（今回は2分すぎたくらいでBさんが破綻しはじめましたね）、この録音は2分半で切っています。

3つみてみた感じ、今のところDualMindで進めてみましょう。日本語ではないのが残念ではありますが……。

* * *

次に必要なのは顔ですね。既存のLive2Dや3Dモデルを使ってもいいのですが、せっかくなのでここもAIを使って作ってみましょう。

まずはChatGPTに依頼してアバターの顔を作ってもらいます。

![今回のアバター二人。左はブレザー制服に赤いリボンの茶髪ロングの女子高生（JK）、右はベージュのカーディガンを着た黒髪ショートの女子大生（JD）](https://developers.cyberagent.co.jp/blog/wp-content/uploads/2026/12/duet_characters.png)

今回の二人（左：JK、右：JD）

### 画像 → 動く 2.5D

段

ツール

役割

画像 → レイヤー PSD

[see-through](https://github.com/shitagaki-lab/see-through)

一枚の立ち絵を口・目・髪などの PSD に分解

PSD → 動く 2.5D

[Anime2.5DRig](https://github.com/852wa/Anime2.5DRig)

パーツ分け PSD をブラウザにドロップするだけで自動リグ。まばたき・口パク・髪物理

単一製品で完結するより、分解してから動かす二段が現実的です（[デモ](https://852wa.github.io/Anime2.5DRig/) / [see-through Space](https://huggingface.co/spaces/24yearsold/see-through-demo)）。

[https://developers.cyberagent.co.jp/blog/wp-content/uploads/2026/12/avatar\_look\_around.mp4](https://developers.cyberagent.co.jp/blog/wp-content/uploads/2026/12/avatar_look_around.mp4)

右・上・左・下を向かせた様子（約10秒）

そういえば自分も昔こんなものを作ってました。

[https://github.com/tennmoku71/VideoAgent](https://github.com/tennmoku71/VideoAgent)

[https://developers.cyberagent.co.jp/blog/wp-content/uploads/2026/12/uooounIdObxP9Tka.mp4](https://developers.cyberagent.co.jp/blog/wp-content/uploads/2026/12/uooounIdObxP9Tka.mp4)

なので、アニメ調のキャラクターにおいて、画像や動画から口パクアニメーションを作る時のノウハウは少しあります。今回も「ああ、わかる〜」ってポイントいろいろありましたね。

例えば口の画像の切り替えは、口の形が合っていることよりも、切り替わりのリズムが人のそれに一致しているかどうかの方が重要です。人の口語における1母音の長さである100msくらいで固定しておいた方がいいです。発話する音声の母音と口の形が連携していなくても意外と違和感ありません。むしろデメリットもあります。「こんにちは」と発音する時の母音は\[oniia\]ですが、ii のように「い」が連続します。もし口の形を母音の数に合わせて6つしか登録していなかった場合、それぞれ画像の切り替わりにかかる時間が100ms, 200ms, 100ms, 100msのようにバラバラになります。発話の内容によって口パクが違和感になるみたいな現象も起きたりします。「1日」とか最悪ですね。「iiii」です。口パクしてません。母音に無理に合わせずランダムに動かした方がまだましでしたね。（アニメスタイルの画像に限った話です）

[https://developers.cyberagent.co.jp/blog/wp-content/uploads/2026/12/mouth\_fps\_compare\_30vs10.mp4](https://developers.cyberagent.co.jp/blog/wp-content/uploads/2026/12/mouth_fps_compare_30vs10.mp4)

左：30FPS、右：10FPS（約5秒）

母音に合わせる必要はないのですが、でも黙っている間に口が動いているのは違和感すごいです。なので発話中かそうでないかだけ判定して、あとは発話中だけランダムにパクパクしているのが一番良さそうでしたね。

あと、2.5Dというかちょっとリアルよりのイラストだと上手くいかないことが多いんですよね。これは口周りの色が合わないからですね。見えない部分を補完する時も色が単色なのとグラデーションがあり得るのとでは難易度が大きく違います。あとは鼻とか、鼻下の線とか書き込みが多くて口が使える画像領域が狭くて調整必須なのも難易度あげてます。

![アニメ塗りのキャラ2人と2.5D寄りのキャラ1人に、それぞれ同じ「あ」の口画像を貼って並べた比較。下の段は口元の拡大](https://developers.cyberagent.co.jp/blog/wp-content/uploads/2026/12/mouth_a_paste_compare.png)

同じ「あ」の口を貼った比較（左・中：アニメ塗り、右：2.5D寄り）

話がそれました。これで見た目が完成しましたね。

ちょっとオレオレルールで調整した動画がこちらです。

[https://developers.cyberagent.co.jp/blog/wp-content/uploads/2026/12/mouth\_test\_10fps.mp4](https://developers.cyberagent.co.jp/blog/wp-content/uploads/2026/12/mouth_test_10fps.mp4)

口パク 100ms＝10FPS（約10秒）

### DualMind とアバターを接続する

DualMind の二人の声の大きさを、それぞれのアバターの口パクにつないでいます。DualMind（英語ライブ）にアバターを載せた切り出し（約69秒）:

[https://developers.cyberagent.co.jp/blog/wp-content/uploads/2026/12/dualmind\_duet\_avatar\_bgm.mp4](https://developers.cyberagent.co.jp/blog/wp-content/uploads/2026/12/dualmind_duet_avatar_bgm.mp4)

BGMあり

話題はヨーロッパ旅行（Rome / Barcelona / 乗り遅れた電車）。1分を過ぎたあたりから「real disaster」を連発しはじめて、だんだん崩れてきます。やはり長時間は難しそうなので1分くらいで会話を切らないとダメそうですね。

字幕（D＝左、E＝右）:

> **E**: What’s a good memory you have from your trip to Europe?（ヨーロッパ旅行のいい思い出って何？）  
> **D**: Oh, man, I still laugh about that pizza in Rome. The cheese was nuts, and the wine at night, it just felt like another world, you know?（ローマのピザは今でも笑っちゃう。チーズがやばくて、夜のワインも別世界って感じだった）  
> **E**: Yeah, the pizza and the cheese in general there was super good, right? Like, you could not get enough of it… I overate on that trip. It was really bad. But it’s worth it. Like, the cheese is worth it.（あそこのピザとチーズ、ほんと美味しかったよね。いくらでも食べられて…食べすぎてやばかった。でもチーズのためなら価値ある）  
> **D**: Totally. I still have that feeling. … So what was your favorite city?（わかる、まだあの感じ残ってる。…で、一番好きな街はどこ？）  
> **E**: My favorite city was Barcelona. It had everything. It had the beach. It had the city. It had the food. It had the nightlife. It was just beautiful. It was just perfect.（バルセロナ。全部あった。ビーチも街も食べ物もナイトライフも。ほんとに綺麗で完璧だった）  
> **D**: My mind keeps going back to Rome.（私はどうしてもローマを思い出しちゃう）  
> **E**: Yeah.（うん）  
> **D**: I know. It was super loud and crazy. And the way they eat, it’s like the whole place is a restaurant. I loved it.（だよね。すごく騒がしくてめちゃくちゃで。街全体がレストランみたいで、大好きだった）  
> **E**: Yeah, it was really, really cool. And we missed a train there. … You have no idea how to get back to your city. And you’re like, oh, my gosh, we’re going to die. And then finally someone helps you out. And you’re like, okay, that’s not so bad.（ほんと最高だった。そこで電車に乗り遅れてさ。…どうやって戻ればいいか分からなくて、もうダメだって。でも最後に誰かが助けてくれて、あれ、そんなに悪くないじゃんって）  
> **E**: But I’m sure that it was a real disaster. I’m sure that it was a real disaster. But it was not. It was not that bad.（でも絶対ほんとに大惨事だったよね。絶対ほんとに大惨事だった。いや、そうでもなかった。そこまで悪くなかった）  
> **D**: It was funny, but it was fun.（笑えたし、楽しかったよね）

* * *

## 共有画像を見ながら喋らせる

雑談だけでも二人番組にはなりますが、視聴者が見ている画と会話が結びつくと、ぐっと番組感が出ます。

といってもこのモデルはVisionモデルではありません。なので事前にVisionモデルに画像を読み込ませてどんな画像かをテキストに起こしてもらい、それをプロンプトに入れてDualMindを起動しました。途中で画像を切り替えるときは、新しい画像の説明文を会話に差し込んで（inject）伝えています。

[https://developers.cyberagent.co.jp/blog/wp-content/uploads/2026/12/dualmind\_duet\_watch\_images.mp4](https://developers.cyberagent.co.jp/blog/wp-content/uploads/2026/12/dualmind_duet_watch_images.mp4)

共有画像を見ながら喋る二人（約53秒）

> **E**: Wow, that glowing light is so pretty with them. Look at those teeth. It’s a trap.（わあ、あの光る明かりすごく綺麗。見て、あの歯。罠だよ）  
> **D**: Oh yeah, those teeth are wild. They probably have a ton of them so they can catch a lot of prey. Do you think their teeth will last?（ほんと、あの歯やばいね。たくさん生えてるから獲物をいっぱい捕まえられるんだろうね。あの歯って長持ちするのかな）  
> **E**（かぶせて）: Exactly, it’s like a trap for fish.（そうそう、魚用の罠みたい）  
> **D**: That’s so cool. Do you think they have any predators?（かっこいい。天敵っているのかな）  
> **E**: I think they have a lot of predators. Humans, of course, are a big threat. They sometimes get caught in nets and other deep-sea creatures probably eat them too.（いっぱいいると思う。もちろん人間は大きな脅威。網にかかることもあるし、ほかの深海生物にも食べられてるはず）  
> **D**: Yeah, I can imagine a big shark coming up from way down deep and just snagging one of those things. Alright, anything else you want to know about the giant squid?（わかる、大きなサメが深いところから上がってきてパクっといく感じ。さて、ダイオウイカについてほかに知りたいことある？）  
> **E**: Alright, that’s all for now. Thanks for watching. Have a great day.（じゃあ今日はここまで。見てくれてありがとう。いい一日を）  
> **D**: You’re welcome. Thanks for hanging out on the weird side. Have an amazing day and stay curious.（どういたしまして。ちょっと変わった世界に付き合ってくれてありがとう。好奇心を忘れずにね）  
> **E**: You too. Stay curious, right?（そっちもね。好奇心を忘れずに、だね）  
> **D**: Exactly. Stay weird.（そう。変わり者のままでね）  
> **E**: I’m Jackie, by the way. Nice to meet you live on the show.（ちなみに私はジャッキー。番組で会えてうれしい）  
> **D**: Oh hey, Jackie. It’s nice to meet you too. Enjoy the chat about the giant squid. Have a great day.（あ、ジャッキー。こちらこそ。ダイオウイカの話楽しんでね。いい一日を）

光る明かりや歯にはちゃんと反応しているんですが、コウモリダコのことを「giant squid（ダイオウイカ）」と呼んでいたり、名前の取り違えは残りますね。

ただ、この inject がなかなかのクセ者なんですよね。inject を実行すると会話がいったん止まって、再起動したような動きになります。なので、会話の途中で動的に情報を差し込むのは結構厳しそうです。また tool call のような仕組みもないので、たとえば1分で番組を終わらせたくても、「そろそろ話題的に終わらせていいタイミングだ！」というのはモデルの内部では検知できません。JEV などを使って外から無理やり検知するしかないのかもしれません。

共有画像には、[NOAA Ocean Exploration](https://oceanexplorer.noaa.gov/) のパブリックドメイン素材を使っています。

* * *

## まとめ

今回はAITuberの掛け合いというテーマでFull duplexモデルで遊んでみて、以下のようなノウハウを得られました。

-   現状の単一モデルのFull duplexは長時間話すと破綻するので、無理やり再起動する仕組みがいる。長くても1〜2分くらい
-   外部モデルに頼ればいいのでVision + Full duplexモデルはなくてもいい気はする。ただ今の会話を続けつつ、途中でコンテキスト注入しても壊れない仕組みがFull duplex側に欲しい
-   会話の終わりをFull duplex側から特殊コマンドで是非とも送ってほしい
-   日本語でPersonaPlexくらいのものが出てきたらなんらかのアプリケーションは組み立てられそうな気がする。今後に期待。
-   アバター、視線、動作は人が調整すればなんとかなる。無理にリアルにしなくてもいい。こだわりを詰め込めれば詰め込むほどクオリティが上がる実感がある

これで、日本語Full duplexなモデルで掛け合い動画を作る上での課題がなんとなく見えてきましたね。

Full duplexなモデルの肌感を理解する一助になれば幸いです！