---
title: "技術的負債に向き合うConference 2026に協賛・登壇しました"
source: "https://tech.smarthr.jp/entry/2026/12/03/112626"
publishedDate: "2026-12-03"
category: "design"
feedName: "SmartHR Tech Blog"
author: "natty254"
---

こんにちは、Developer Productivity Engineeringチームの有友です。SmartHRは、2026年9月16日（水）・17日（木）にオンラインで開催された[技術的負債に向き合うConference 2026](https://technical-debt-con.findy-tools.io/2026)にセッションスポンサーとして協賛し、Developer Productivity Engineeringチームの[osyoyu](https://x.com/osyoyu)が登壇しました。

9月17日（木）のセッションでは、『The Science of 技術的負債』と題して、SmartHRの最大のコードベースの定量的な分析について発表しました。

スライドは以下です。

[https://static.osyoyu.com/talks/findy\_techdebt2026\_the\_science\_of\_debt.pdf](https://static.osyoyu.com/talks/findy_techdebt2026_the_science_of_debt.pdf)

「技術的負債」は古くからある概念で、残存していると良くない、返済するとお得、という大まかなイメージは共有されているかなと思います。その「良くなさ」や「返済のお得さ」の定量的な評価の可能性に着目し、いくつかの研究を紹介しました。さらに、SmartHRのコードベースにおける実験を通し、SLOC（Source Lines of Code、ソースコードの行数）・循環的複雑度・認知的複雑度と、既知の負債の体感的な大きさとの関連を評価しました。

発表から実験をひとつ抜粋してご紹介します。SmartHRでは「履歴」のデータ構造、すなわちbitemporal data modelが代表的な負債として知られています。SmartHRにとってこのデータ構造はとても大切なもので、当社のビジネスの根幹を本質的に支えるものですが、それと同時に大きな扱いにくさもあるのが実情です。[このTech Blogでも "bitemporal" と検索する](https://tech.smarthr.jp/search?q=bitemporal)と多数の関連記事がヒットします。

Bitemporalに関係するコード群を取り出し、それ以外の群と比較すると、[認知的複雑度](https://doi.org/10.1145/3194164.3194186)が顕著に高いことが分かります。さらに、[2024年の夏ごろに実施した大きなリファクタリング](https://tech.smarthr.jp/entry/2025/09/12/115617)でこの指標が良化していることも読み取れます。これはともに体感と一致するところであり、認知的複雑度が負債のつらさをそれなりに表現できている、と評価できます。

![bitemporalに関係するメソッド群とそれ以外のメソッド群の認知的複雑度を比較した時系列グラフ。bitemporalに関係する群の値が高く、2024年夏ごろのリファクタリングで低下している。](https://cdn-ak.f.st-hatena.com/images/fotolife/s/smarthr/20261203/20261203112628.png)

メソッド群ごとの認知的複雑度のスコアの時系列推移

負債の大きさをよく表現する簡易な指標の存在はよい示唆をもたらすと考えています。私を含め、人間（そしてAIも！）直近で触れたコードや領域の重要性を過大に評価してしまいがちですが、コードベース全体と向き合ったとき、ある領域がどの程度重要か？ を示すことで気持ちにとらわれなくなるからです。Tom DeMarco氏が書籍 _Controlling Software Projects_ で「計測できないものは制御できない」と述べているように、改善の成果の幅を定量的に示せることは重要です。

とはいえ、今回の実験の網羅性は必ずしも高いとは言えず、評価可能な指標／評価対象とする負債の双方において広げる余地がずいぶんと残っています。今後の課題と言えるでしょう。

SmartHRでは定量的な手法で技術的負債と向き合いたいエンジニアを募集しています。