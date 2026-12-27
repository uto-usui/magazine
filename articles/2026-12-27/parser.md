---
title: "「正しい」parserがほしい！"
source: "https://tech.smarthr.jp/entry/2026/12/25/110630"
publishedDate: "2026-12-25"
category: "design"
feedName: "SmartHR Tech Blog"
author: "smarthr_dev"
---

> **Note:** Full content could not be retrieved. [Read the original article](https://tech.smarthr.jp/entry/2026/12/25/110630)

![赤い宝石のマークに挟まれた「Ruby 4.1リリース記念企画」の下に「「正しい」parserがほしい！」と書かれている](https://cdn-ak.f.st-hatena.com/images/fotolife/s/smarthr/20261224/20261224134545.png)

こんにちは。プロダクト基盤開発本部の[かねこ](https://github.com/yui-knk)です。 この記事はSmartHRのRuby 4.1のリリース記念企画の5日目の記事です。

-   1日目：[SpinelはRustぐらい速い？ —— Rubyは可能性にあふれている](https://tech.smarthr.jp/entry/2026/12/21/155836)
-   2日目：[RubyKaigi Effectで作ったもの41選 —— Ruby 4.1リリース記念！](https://tech.smarthr.jp/entry/2026/12/22/110249)
-   3日目：[Rubyにも入出力に型がつき、非同期I/Oを前提にしたAPIフレームワークがあるといいだろうか](https://tech.smarthr.jp/entry/2026/12/23/144000)
-   4日目：[もちろんパーサー生成にも3秒ルールがあるので](https://tech.smarthr.jp/entry/2026/12/24/100000)

本日12月25日はRuby 4.1のリリース日です！

ところで、みなさんは自分が作っているparser generatorが生成したparserが入力である文法ファイルを正しく表現できているかわからないという問題と向き合ったことはありますか。 もしくは、新しいparserのアルゴリズムを試そうにも、出力であるparserが結局正しいかわからないということを理由に試行錯誤をサボっていますか。 はたまた年末に出す本の原稿を抱えたまま、ブログ記事の締切に追われたことはありますか。

私はどれも経験したことがあります。

今回はそんなみなさんのためにちょっとした記事を書くことにしました。

## 目次

-   [目次](#目次)
-   [この構文解析表って正しそうですか？](#この構文解析表って正しそうですか)
-   [そもそも「正しい」parserとは](#そもそも正しいparserとは)
-   [Leanでparserを実装する](#Leanでparserを実装する)
    -   [文法に必要なデータ構造を定義する](#文法に必要なデータ構造を定義する)
    -   [オートマトンに必要なデータ構造を定義する](#オートマトンに必要なデータ構造を定義する)
    -   [インタープリターに必要なデータ構造を定義する](#インタープリターに必要なデータ構造を定義する)
-   [Soundnessを証明するための準備](#Soundnessを証明するための準備)
    -   [incomingの整合性](#incomingの整合性)
    -   [文法上の導出関係の定義](#文法上の導出関係の定義)
    -   [スタックと文字列の間の二項関係の定義](#スタックと文字列の間の二項関係の定義)
-   [Soundness不変条件の定義と証明方針](#Soundness不変条件の定義と証明方針)
    -   [Soundness不変条件の定義](#Soundness不変条件の定義)
    -   [Soundness不変条件の証明方針](#Soundness不変条件の証明方針)
-   [shiftによる不変条件の保存](#shiftによる不変条件の保存)
    -   [shift前のSoundness不変条件を分解する](#shift前のSoundness不変条件を分解する)
    -   [(s :: self.stack) ⇒ (w ++ \[t\])の証明](#s--selfstack--w--tの証明)
        -   [shift先の状態に対応するシンボル](#shift先の状態に対応するシンボル)
        -   [shift先の状態に対応するシンボルからの導出](#shift先の状態に対応するシンボルからの導出)
        -   [shift後のスタックと消費済み文字列の間の二項関係](#shift後のスタックと消費済み文字列の間の二項関係)
    -   [input = (w ++ \[t\]) ++ restの証明](#input--w--t--restの証明)
    -   [shift後のSoundness不変条件の証明](#shift後のSoundness不変条件の証明)
-   [reduceによる不変条件の保存](#reduceによる不変条件の保存)
    -   [reduceStepによる不変条件の保存](#reduceStepによる不変条件の保存)
        -   [reduce後のインタープリターの構成を明らかにする](#reduce後のインタープリターの構成を明らかにする)
        -   [reduce後のスタックと消費済み文字列の間の二項関係](#reduce後のスタックと消費済み文字列の間の二項関係)
    -   [消費済み文字列の分割](#消費済み文字列の分割)
    -   [popに関する補題](#popに関する補題)
        -   [popに関する補題の証明方針](#popに関する補題の証明方針)
        -   [帰納法](#帰納法)
        -   [帰納法の仮定の一般化](#帰納法の仮定の一般化)
        -   [シンボル列の末尾へのシンボルの追加](#シンボル列の末尾へのシンボルの追加)
        -   [popに関する補題の証明](#popに関する補題の証明)
    -   [reduceStepによる不変条件の保存の証明に戻る](#reduceStepによる不変条件の保存の証明に戻る)
        -   [reduce後のスタックと消費済み文字列の間の二項関係の証明](#reduce後のスタックと消費済み文字列の間の二項関係の証明)
        -   [消費済み文字列と残りの文字列の連結](#消費済み文字列と残りの文字列の連結)
        -   [Soundness不変条件の構成](#Soundness不変条件の構成)
-   [stepによる不変条件の保存](#stepによる不変条件の保存)
    -   [shiftの場合](#shiftの場合)
    -   [reduceの場合](#reduceの場合)
    -   [failの場合](#failの場合)
    -   [acceptの場合](#acceptの場合)
-   [Soundness定理の証明](#Soundness定理の証明)
    -   [Soundness定理の証明(1回目)](#Soundness定理の証明1回目)
    -   [parseFixのSoundness](#parseFixのSoundness)
        -   [progressの場合](#progressの場合)
        -   [acceptの場合](#acceptの場合-1)
        -   [failとerrorの場合](#failとerrorの場合)
    -   [Soundness定理の証明(2回目)](#Soundness定理の証明2回目)
-   [ところで、この構文解析表って正しそうですか？](#ところでこの構文解析表って正しそうですか)
    -   [shiftに関する整合性](#shiftに関する整合性)
        -   [NUMBERの場合](#NUMBERの場合)
        -   ['+'の場合](#の場合)
        -   [残りの場合](#残りの場合)
    -   [gotoに関する整合性](#gotoに関する整合性)
    -   [Soundness定理の適用](#Soundness定理の適用)
-   [おわりに](#おわりに)
    -   [何を保証できるのか、どこまで保証できるのか](#何を保証できるのかどこまで保証できるのか)
        -   [アプローチ1: parser generatorからExample.leanを出力する](#アプローチ1-parser-generatorからExampleleanを出力する)
        -   [アプローチ2: 文法やオートマトンに求められる性質だけを検証する](#アプローチ2-文法やオートマトンに求められる性質だけを検証する)
    -   [Soundnessにはまだ続きがある](#Soundnessにはまだ続きがある)
    -   [今後の展望](#今後の展望)

## この構文解析表って正しそうですか？

たとえばある日同僚からこんなことを言われたとします。 「もとの文法はこういう文法なんですが、ここにある構文解析表って『正しい』と思いますか？」と。

line   : expr NL
       ;

expr   : expr '+' term
       | term
       ;

term   : term '\*' factor
       | factor
       ;

factor : NUMBER
       | '(' expr ')'
       ;

状態

NUM

`+`

`*`

`(`

`)`

NL

L

E

T

F

0

s1

s2

3

4

5

6

1

r6

r6

r6

r6

2

s1

s2

7

5

6

3

acc

acc

acc

acc

acc

acc

4

s9

s8

5

r3

s10

r3

r3

6

r5

r5

r5

r5

7

s9

s11

8

r1

r1

r1

r1

r1

r1

9

s1

s2

12

6

10

s1

s2

13

11

r7

r7

r7

r7

12

r2

s10

r2

r2

13

r4

r4

r4

r4

Lramaなり、raccなり、Menhirなり、Bisonなりにその文法ファイルを食わせて、そこで出力された表と比較すればおおよそ「正しい」かどうかわかるんじゃないですか…… と答えてしまいたくなるシチュエーションですね。

この方法は実用的ですがいくつかの問題があります。 そもそもそれらのparser generatorの実装は正しいのでしょうか。 長い年月使われているツールであれば致命的なバグはないと思いますが、何事も絶対ということはありません。

また、検証したい構文解析表が他のparser generatorの出力と完全に一致するのかという問題があります。 たとえば状態やシンボルの採番方法だけが異なるケースでは直接比較することはできません。

他にも、この構文解析表が既存のparserのアルゴリズムではない方法で作られている可能性もあります。 もし既存のアルゴリズムよりも素敵なアルゴリズムをもつparserであれば、既存のparser generatorを利用した検証は難しいでしょう。 もしかしたら手で組まれた構文解析表かもしれません。 そのようなケースもまた単純比較による検証が難しいでしょう。

しかし世の中は自分が思っているよりも広く、世界にはこの問題に一定の解き方が与えられています。 そんなわけで今日は“Validating LR(1) Parsers”という論文[1](#fn:1)を紹介しつつ、この問題の一部を解いてみましょう。

## そもそも「正しい」parserとは

このように書くと世の中に「正しい」parserと「正しくない」parserがあるという話に聞こえるかもしれませんが、そうではありません。

parserの役割はいくつかありますが、文字列が与えられたときにその文字列が文法に合致しているかを判断することをparserの役割としましょう。 そうすると文法に合致する文字列すべてに対して「合致している」と回答し、そうでないすべての文字列に対して「合致していない」と回答してくれるparserが「正しい」parserであると言えそうです[2](#fn:2)。

そこで論文“Validating LR(1) Parsers”では、次の三つの性質を満たすときにそのparserは「正しい」と定義しています。

1.  Soundness (parserが文字列を受理したなら、その文字列は文法![ G ](https://chart.apis.google.com/chart?cht=tx&chl=%20G%20)に属すること)
2.  Safety (内部でエラーが起こらないこと)
3.  Completeness (文法![ G ](https://chart.apis.google.com/chart?cht=tx&chl=%20G%20)に属するすべての文字列を受理すること)

もしparserが`+ 1 NL`を受理するとしたら、本来文法![ G ](https://chart.apis.google.com/chart?cht=tx&chl=%20G%20)では定義していない文字列を含んでしまうことになります。 これではparserが正しいとは言えません。 Soundnessはそのようなことが起こらないという性質を表しています。

また、parserの実装がおかしいと、![ expr \\rightarrow expr \\texttt{ '+' } term ](https://chart.apis.google.com/chart?cht=tx&chl=%20expr%20%5Crightarrow%20expr%20%5Ctexttt%7B%20%27%2B%27%20%7D%20term%20)でreduceをしようとしたときにスタックに要素が2つしかないということも起こりえます。 そのような状態を内部エラーと呼ぶのですが、Safetyはparserが処理の途中で内部エラーを起こさないことを表す性質です。

もしparserが`1 + 2 NL`を受理し`1 * 2 NL`を受理しないとしたら、本来文法![ G ](https://chart.apis.google.com/chart?cht=tx&chl=%20G%20)が定義している文字列のうち一部が含まれないということになります。 このようなparserもまた正しいとは言えないでしょう。 Completenessはそのようなことが起こらないという性質を表しています。

これら3つすべてを解説しているとA5判で数百ページになってしまい、ブログで連載が始まってしまいます。 そこで今回はSoundnessだけを取り上げることにします。

## Leanでparserを実装する

さて、ここからSoundnessを証明していきます。 論文“Validating LR(1) Parsers”とその参考実装CompCert[3](#fn:3)を参考に、実際にLeanのコードを書いて証明をします。

冒頭で紹介した目次を見てわかるように、具体的で詳細な実装の話が続きます。 筆者にとってLeanで本格的な証明を書くのは今回がはじめてです。 そのため証明を完成させるまでに何を考え、どのような失敗をし、どんなことを疑問に思ったかについてもできるだけ具体的に書くようにしました。

-   結局今回の実装で何を保証できて、何が保証できないのか
-   semantic actionは検証する範囲に含めることができるのか
-   今後どうするのか

といったことに関心のある方は、[おわりに](#%E3%81%8A%E3%82%8F%E3%82%8A%E3%81%AB)を先に読むことをおすすめします。

最終的に実装したものは[yui-knk/lr-parser-soundness](https://github.com/yui-knk/lr-parser-soundness)から確認することができます。

なお、本記事では説明の都合上一部の定義や宣言を省略したり、定義の順番を入れ替えたりしています[4](#fn:4)。

### 文法に必要なデータ構造を定義する

文法を定義するのに必要なデータ構造である`Symbol`(終端記号と非終端記号を合わせたもの)、`Production`(生成規則)、`Grammar`(文法の型)を定義します。

inductive Symbol (Terminal NonTerminal : Type) where
  | T (t : Terminal)
  | NT (nt : NonTerminal)
  deriving DecidableEq, Repr

structure Production (Terminal NonTerminal : Type) where
  lhs : NonTerminal
  rhsRev : List (Symbol Terminal NonTerminal)
  deriving Repr

structure Grammar where
  Terminal : Type
  NonTerminal : Type
  ProductionId : Type
  prod : ProductionId → Production Terminal NonTerminal

abbrev Grammar.Sym (G: Grammar) :=
  Symbol G.Terminal G.NonTerminal

いずれもよく見る定義だと思います。 これだけでは具体的な文法についてイメージがつかないかもしれないので、具体的な文法も定義してみましょう。 上記を`Grammar.lean`というファイルに保存して、次のような`Example.lean`を具体的な文法の例として定義します。どちらも`Soundness`というディレクトリに置くことにします。

import Soundness.Grammar

inductive Terminal where
  | number -- NUMBER
  | plus   -- '+'
  | times  -- '\*'
  | lparen -- '('
  | rparen -- ')'
  | nl     -- NL
  deriving DecidableEq, Repr

inductive NonTerminal where
  | line
  | expr
  | term
  | factor
  deriving DecidableEq, Repr

inductive ProductionId where
  | r1 | r2 | r3 | r4 | r5 | r6 | r7
  deriving DecidableEq, Repr

open Symbol (T NT)
open ProductionId NonTerminal

abbrev G : Grammar where
  Terminal := Terminal
  NonTerminal := NonTerminal
  ProductionId := ProductionId
  prod
    | r1 => ⟨line,   \[T Terminal.nl, NT expr\]⟩                         -- line   → expr NL
    | r2 => ⟨expr,   \[NT term, T Terminal.plus, NT expr\]⟩             -- expr   → expr '+' term
    | r3 => ⟨expr,   \[NT term\]⟩                                       -- expr   → term
    | r4 => ⟨term,   \[NT factor, T Terminal.times, NT term\]⟩          -- term   → term '\*' factor
    | r5 => ⟨term,   \[NT factor\]⟩                                     -- term   → factor
    | r6 => ⟨factor, \[T Terminal.number\]⟩                              -- factor → NUMBER
    | r7 => ⟨factor, \[T Terminal.rparen, NT expr, T Terminal.lparen\]⟩  -- factor → '(' expr ')'

def plus : G.Sym := T Terminal.plus

#eval plus
-- Symbol.T (Terminal.plus)

#eval G.prod r2
-- { lhs := NonTerminal.expr,
--   rhsRev := \[Symbol.NT (NonTerminal.term),
--              Symbol.T (Terminal.plus),
--              Symbol.NT (NonTerminal.expr)\] }

### オートマトンに必要なデータ構造を定義する

続いてオートマトンに関するデータ構造を定義します。 オートマトンといっても実際にparseをするのはインタープリターとしてこの後に定義するので、ここでは構文解析表を表現するのに必要なデータ構造を定義すると考えるのがよいでしょう。

オートマトン(`Automaton`)には状態(`State`)があり、各状態がshiftやreduceといったアクション(`Action`)をもっています。 そのためデータ構造もこれにそって定義していきます。

オートマトンにおいて初期状態とそれ以外の状態で振る舞いが微妙に異なることが多々あります。 たとえば状態![ \\sigma ](https://chart.apis.google.com/chart?cht=tx&chl=%20%5Csigma%20)から状態![ \\sigma' ](https://chart.apis.google.com/chart?cht=tx&chl=%20%5Csigma%27%20)に遷移したときに用いたシンボルを得るための関数に![ incoming ](https://chart.apis.google.com/chart?cht=tx&chl=%20incoming%20)があります。 ![ incoming ](https://chart.apis.google.com/chart?cht=tx&chl=%20incoming%20)関数は![ incoming(\\sigma') ](https://chart.apis.google.com/chart?cht=tx&chl=%20incoming%28%5Csigma%27%29%20)のように遷移後の状態を渡すという設計なので、初期状態に対して定義されていません。 そのため`State`の定義の時点で初期状態`State.init`と、それ以外の状態`State.nonInit`を分けて定義しています。

`Action`については特に変わったところはないでしょう。 `shift`は遷移後の状態を指定する必要があるので`NonInitState`型の値をとります。 `reduce`はどの生成規則を用いるかを指定するために`ProductionId`型の値をとります。 `fail`は構文解析表の空欄に対応し、構文エラーを表します。

`Automaton`も基本的にはよくみる定義に準拠しています。 開始記号(`startSymbol`)は文法に定義された非終端記号のいずれかである必要があります。 `incoming`は先ほど説明した![ incoming ](https://chart.apis.google.com/chart?cht=tx&chl=%20incoming%20)関数のことです。 shiftによる遷移とgotoによる遷移の両方をカバーしているので戻り値の型は`G.Sym`です。 `actionTable`と`gotoTable`は構文解析表のそれぞれ対応する部分を表現したものです。 `actionTable`では状態と先読みしたトークンをつかって次に行うべきアクションを決めます。 parseの終盤など、入力が終わっている状態でもアクションを行うシチュエーションがあるため`G.Terminal`ではなく`Option G.Terminal`になっています。 構文解析表上エントリーがないところは`Action.fail`で表現しているため、戻り値の型は`Option Action ...`ではなく、`Action ...`です。 `gotoTable`では状態と非終端記号から遷移先の状態を決めます。 構文解析表上エントリーがないところを表現するために`Option NonInitState`となっています。

これらを`Automaton.lean`というファイルに以下のように定義します。

import Soundness.Grammar

inductive State (NonInitState : Type) where
  | init
  | nonInit (s : NonInitState)
  deriving DecidableEq, Repr

inductive Action (NonInitState ProductionId : Type) where
  | shift (s : NonInitState)
  | reduce (p : ProductionId)
  | accept
  | fail
  deriving DecidableEq, Repr

structure Automaton (G : Grammar) where
  NonInitState : Type
  startSymbol : G.NonTerminal
  incoming : NonInitState → G.Sym
  actionTable : State NonInitState → Option G.Terminal →
    Action NonInitState G.ProductionId
  gotoTable : State NonInitState → G.NonTerminal → Option NonInitState

与えられた構文解析表に対応する定義を`Example.lean`に追加しておきましょう。 `actionTable`では特定のパターンに該当しないものはすべて`fail`になっています。 また`gotoTable`も同様のケースでは`none`を返すようにしています。

inductive NonInitState where
  | s1 | s2 | s3 | s4 | s5 | s6 | s7
  | s8 | s9 | s10 | s11 | s12 | s13
  deriving DecidableEq, Repr

open NonInitState
open State (init nonInit)
open Action (shift reduce accept fail)

def A : Automaton G where
  NonInitState := NonInitState
  startSymbol := line

  incoming
    | s1  => T Terminal.number
    | ...
    | s13 => NT factor

  actionTable
    | init,        some Terminal.number => shift s1
    | init,        some Terminal.lparen => shift s2
    | nonInit s1,  some Terminal.plus   => reduce r6
    | nonInit s1,  some Terminal.times  => reduce r6
    | nonInit s1,  some Terminal.rparen => reduce r6
    | nonInit s1,  some Terminal.nl     => reduce r6
    | ...
    | \_,           \_                    => fail

  gotoTable
    | init,        line   => some s3
    | init,        expr   => some s4
    | init,        term   => some s5
    | init,        factor => some s6
    | ...
    | \_,           \_      => none

### インタープリターに必要なデータ構造を定義する

ここまでで文法とオートマトンを定義しました。 「もとの文法はこういう文法なんですが、ここにある構文解析表って『正しい』と思いますか？」と言われて渡された文法と構文解析表の両方が定義できるようになったわけです。 次は実際にparseをする機構、インタープリターを定義します。 インタープリターは構文解析表(オートマトン)と入力文字列を入力として動作します[5](#fn:5)。 ご存知のとおりLR parserの実体は状態をスタックに積んだプッシュダウン・オートマトンです。 そのためインタープリターもスタックと入力文字列を持ったデータ構造として`Interpreter.lean`というファイルに定義します。

structure Interpreter {G : Grammar} (A : Automaton G) where
  stack : List A.NonInitState
  input : List G.Terminal

インタープリターが処理を1つずつ進めていくとき、それぞれのステップでは

1.  引き続き処理を続ける (`progress`)
2.  入力文字列を受理し処理をとめる (`accept`)
3.  構文エラーなので処理をとめる (`fail`)
4.  内部エラーが起きたので処理をとめる (`error`)

という4つのうちいずれかの結果になります。

parser全体として考えると

1.  入力文字列を受理する (`accepted`)
2.  構文エラーなので受理しない (`rejected`)
3.  内部エラーが発生した (`error`)
4.  実行ステップ数の上限に達した (`timeout`)

の4つのうちいずれかの結果になります。

inductive StepResult (A : Automaton G) where
  | progress (next : Interpreter A)
  | accept
  | fail   -- 構文エラー
  | error  -- 内部エラー

inductive ParseResult where
  | accepted
  | rejected  -- 構文エラー
  | error     -- 内部エラー
  | timeout   -- 実行ステップ数の上限に達した
  deriving DecidableEq, Repr

`timeout`について少し説明をしておきましょう。 Leanでは通常の再帰関数を定義する際に、[その関数が停止することを示す必要があります](https://lean-lang.org/doc/reference/latest/Definitions/Definitions/#The-Lean-Language-Reference--Definitions--Definitions)。 ところがここで考えているparserは無限にreduceを繰り返し、停止しない可能性があります。 なにかしらの方法で与えられたオートマトンが停止することを検証して、その前提のもとでparserを構成することも可能ですが、parse処理の開始時に実行ステップ数の上限を与えることでparse処理に停止性を導入することにします[6](#fn:6)。 そのため実行ステップ数の上限に達したことによる処理の打ち切りを表す`timeout`という結果を用意しているのです。

データ構造を定義したので処理を定義していきます。 トップダウンでみていくので、最初はparse処理全体を表す`parse`と`parseFix`です。

`parse`はオートマトン(`A`)、入力文字列(`input`)、実行ステップ数の上限(`fuel`)をうけとり、スタックが空なインタープリターを作って`parseFix`関数を呼び出します。

`parseFix`関数は`fuel`を1つずつ減らしながら`step`を呼び出すことでインタープリターの処理を1つ進めます。 ここで`fuel = 0`のときのみ`ParseResult.timeout`が返るようになっており、`fuel`の枯渇がインタープリターそのものから分離されていることがわかります。

def parseFix (self : Interpreter A) (fuel : Nat) : ParseResult :=
  match fuel with
  | 0 => ParseResult.timeout
  | n + 1 =>
      match self.step with
      | StepResult.progress next => parseFix next n
      | StepResult.accept => ParseResult.accepted
      | StepResult.fail => ParseResult.rejected
      | StepResult.error => ParseResult.error

def parse (A : Automaton G) (input : List G.Terminal) (fuel : Nat) : ParseResult :=
  let initial : Interpreter A := { stack := \[\], input := input }
  initial.parseFix fuel

続いて`step`を見ていきます。 最初に現在の状態(`self.currentState`)と入力文字列の先頭の要素(`self.input.head?`)をもとに構文解析表(`A.actionTable`)をひき、その結果に応じて処理を変えます。

shiftのときは入力文字列を1つ減らし、スタックに次の状態を積んで`progress`を返します。 そうすると呼び出し元の`parseFix`が再帰的に`parseFix`を呼ぶので、処理が継続します。

reduceのときはreduce用の関数を呼び出します。

acceptのときはスタックに開始記号に対応する状態が1つだけ積まれているか、入力文字列を使い切っているかを確認し、問題がなければ`accept`を返します。

構文解析表にエントリーがないときは構文エラーなので`fail`を返します。

def step (self : Interpreter A) : StepResult A :=
  match A.actionTable self.currentState self.input.head? with
  | Action.shift s =>
      match self.input with
      | \[\] => StepResult.error
      | \_ :: rest =>
          StepResult.progress { stack := s :: self.stack, input := rest }
  | Action.reduce p => self.reduceStep p
  | Action.accept =>
      match self.stack with
      | \[s\] =>
          if A.incoming s = Symbol.NT A.startSymbol then
            if self.input.isEmpty then StepResult.accept else StepResult.fail
          else StepResult.error
      | \_ => StepResult.error
  | Action.fail => StepResult.fail

reduceの処理を担当する`reduceStep`をみてみましょう。 まずreduceに用いる生成規則(`rule`)を取得します。 そして生成規則の右辺(rhs)のシンボルの数だけスタックから要素をpopします。 最後に生成規則の左辺(lhs)と現在の状態をもとに構文解析表(`A.gotoTable`)をひいて、次の状態をスタックに積んでから処理を継続します(`progress`)。

`pop`関数が`none`を返したとき、もしくは`gotoTable`からエントリーが引けなかったときは内部エラーを返します。 スタックの数が足らなかったり、生成規則の右辺とスタック上のシンボルが一致していないという状況なので、そもそもの構文解析表がおかしいため構文エラーではなく内部エラーになります。

def pop (self : Interpreter A) (symbols : List G.Sym) : Option (Interpreter A) :=
  match symbols with
  | \[\] => some self
  | x :: xs =>
      match self.stack with
      | \[\] => none
      | s :: rest =>
          if A.incoming s = x then
            pop { self with stack := rest } xs
          else
            none

def reduceStep (self : Interpreter A) (p : G.ProductionId) : StepResult A :=
  let rule := G.prod p
  match self.pop rule.rhsRev with
  | none => StepResult.error
  | some afterPop =>
      match A.gotoTable afterPop.currentState rule.lhs with
      | none => StepResult.error
      | some s =>
          StepResult.progress { afterPop with stack := s :: afterPop.stack }

実際にインタープリターを実行してみましょう。 正しい入力に関しては`accepted`が、そうでないものについては`rejected`が返ってきます。 また`fuel`を減らすと`accepted`な文字列であっても`timeout`することがわかります。

\-- Interpreter
open Terminal (number nl)

-- 1 + 2 NL
#eval Interpreter.parse A \[number, Terminal.plus, number, nl\] 12
-- Interpreter.ParseResult.accepted

-- + 1 NL
#eval Interpreter.parse A \[Terminal.plus, number, nl\] 12
-- Interpreter.ParseResult.rejected

-- 1 NL 2
#eval Interpreter.parse A \[number, nl, number\] 12
-- Interpreter.ParseResult.rejected

-- 1 + 2 NL (fuel不足)
#eval Interpreter.parse A \[number, Terminal.plus, number, nl\] 11
-- Interpreter.ParseResult.timeout

## Soundnessを証明するための準備

実はここまでは何も証明はしておらず、ただただデータ構造と処理を定義するという、よくあるプログラミングをしてきました。 準備ができたので、これまで定義してきたデータ構造の上に少しずつ証明を積み重ねていきましょう。

全体像を把握するために、この記事で最終的に示したい定理の構造だけ先にふれておきます。 まず、この定理には2つの前提があります。

1.  与えられたオートマトン![ A ](https://chart.apis.google.com/chart?cht=tx&chl=%20A%20)に定義されている![ incoming ](https://chart.apis.google.com/chart?cht=tx&chl=%20incoming%20)が整合していること
2.  オートマトン![ A ](https://chart.apis.google.com/chart?cht=tx&chl=%20A%20)をもとにつくられたparserがある入力文字列を受理していること

これらの前提が満たされるとき、文法![ G ](https://chart.apis.google.com/chart?cht=tx&chl=%20G%20)において開始記号から入力文字列を導出することが可能である、という主張が、最終的に証明したい定理です。この定理を「Soundness定理」と呼びます。Leanでは次のように表現できます[7](#fn:7)。

theorem soundness
    (h : A.IncomingConsistent)
    (hparse : Interpreter.parse A input fuel = Interpreter.ParseResult.accepted) :
    Symbol.NT A.startSymbol →\* input := by
  sorry

`(h : A.IncomingConsistent)`が前提1を、その下の`(hparse : ...)`が前提2を表しています。`A`というのは、文法![ G ](https://chart.apis.google.com/chart?cht=tx&chl=%20G%20)上のオートマトン（`Automaton G`）の型です。定理の帰結である「開始記号から入力文字列の導出」は`→*`という二項演算子で表現しています。

前提2のほうは、すでに定義した`Interpreter`と`ParseResult`で表現できていますが、問題は前提1の`IncomingConsistent`と、`→*`の定義です。それらから考えていきましょう。なお、上記の定理は`Theorem.lean`というファイルに保存しておきます。

### incomingの整合性

では1つめの前提に進みましょう。 ![ incoming ](https://chart.apis.google.com/chart?cht=tx&chl=%20incoming%20)関数がshiftやgotoの定義と整合しているかについて考えます。 そのためにはまず![ incoming ](https://chart.apis.google.com/chart?cht=tx&chl=%20incoming%20)関数が整合しているということは、そもそもどういうことなのかを命題として定義します。

![ incoming ](https://chart.apis.google.com/chart?cht=tx&chl=%20incoming%20)関数は状態の遷移とそのときに用いたシンボルを紐づける関数です。 オートマトンにおける遷移にはshiftとgotoの2種類があるので、それぞれに対して整合している必要があります。

shiftについては`actionTable`における定義をみればよいので、すべての状態とすべての終端記号のうち`actionTable`のエントリーがshiftになっているものについてshift先の状態![ s ](https://chart.apis.google.com/chart?cht=tx&chl=%20s%20)に関して![ incoming(s) = t ](https://chart.apis.google.com/chart?cht=tx&chl=%20incoming%28s%29%20%3D%20t%20)が満たされていることが求められます。

gotoについては`gotoTable`における定義をみればよいので、すべての状態とすべての非終端記号のうち`gotoTable`のエントリーが存在するものについてgoto先の状態![ s ](https://chart.apis.google.com/chart?cht=tx&chl=%20s%20)に関して![ incoming(s) = nt ](https://chart.apis.google.com/chart?cht=tx&chl=%20incoming%28s%29%20%3D%20nt%20)が満たされていることが求められます。

def Automaton.IncomingConsistent {G : Grammar} (A : Automaton G) : Prop :=
  (∀ (state : State A.NonInitState)
     (t : G.Terminal)
     (s : A.NonInitState),
    A.actionTable state (some t) = Action.shift s →
    A.incoming s = Symbol.T t) ∧
  (∀ (state : State A.NonInitState)
     (nt : G.NonTerminal)
     (s : A.NonInitState),
    A.gotoTable state nt = some s →
    A.incoming s = Symbol.NT nt)

### 文法上の導出関係の定義

ここではシンボル![ X ](https://chart.apis.google.com/chart?cht=tx&chl=%20X%20)から文字列![ w ](https://chart.apis.google.com/chart?cht=tx&chl=%20w%20)を導出できるという、シンボルと文字列の間の二項関係を定義します。 たとえば![ expr ](https://chart.apis.google.com/chart?cht=tx&chl=%20expr%20)から![ NUMBER \\texttt{ '+' } NUMBER ](https://chart.apis.google.com/chart?cht=tx&chl=%20NUMBER%20%5Ctexttt%7B%20%27%2B%27%20%7D%20NUMBER%20)という文字列を導出することを考えます。 慣例に従って![ \\alpha ](https://chart.apis.google.com/chart?cht=tx&chl=%20%5Calpha%20)から![ \\beta ](https://chart.apis.google.com/chart?cht=tx&chl=%20%5Cbeta%20)を0回以上の生成規則の適用によって導出できるときに![ \\alpha \\to^\* \\beta ](https://chart.apis.google.com/chart?cht=tx&chl=%20%5Calpha%20%5Cto%5E%2A%20%5Cbeta%20)と書くこととします。

![ \\displaystyle \\begin{aligned} expr &\\rightarrow expr \\texttt{ '+' } term \\\\ &\\rightarrow expr \\texttt{ '+' } factor \\\\ &\\rightarrow expr \\texttt{ '+' } NUMBER \\\\ &\\rightarrow term \\texttt{ '+' } NUMBER \\\\ &\\rightarrow factor \\texttt{ '+' } NUMBER \\\\ &\\rightarrow NUMBER \\texttt{ '+' } NUMBER \\end{aligned} ](https://chart.apis.google.com/chart?cht=tx&chl=%20%5Cdisplaystyle%20%5Cbegin%7Baligned%7D%20expr%20%26%5Crightarrow%20expr%20%5Ctexttt%7B%20%27%2B%27%20%7D%20term%20%5C%5C%20%26%5Crightarrow%20expr%20%5Ctexttt%7B%20%27%2B%27%20%7D%20factor%20%5C%5C%20%26%5Crightarrow%20expr%20%5Ctexttt%7B%20%27%2B%27%20%7D%20NUMBER%20%5C%5C%20%26%5Crightarrow%20term%20%5Ctexttt%7B%20%27%2B%27%20%7D%20NUMBER%20%5C%5C%20%26%5Crightarrow%20factor%20%5Ctexttt%7B%20%27%2B%27%20%7D%20NUMBER%20%5C%5C%20%26%5Crightarrow%20NUMBER%20%5Ctexttt%7B%20%27%2B%27%20%7D%20NUMBER%20%5Cend%7Baligned%7D%20)

このように生成規則を6回適用して導出できるので、![ expr \\to^\* NUMBER \\texttt{ '+' } NUMBER ](https://chart.apis.google.com/chart?cht=tx&chl=%20expr%20%5Cto%5E%2A%20NUMBER%20%5Ctexttt%7B%20%27%2B%27%20%7D%20NUMBER%20)と書けます。

今回はこの導出関係を、相互に関連する2つの二項関係を用いて定義します。

1.  シンボル![ X ](https://chart.apis.google.com/chart?cht=tx&chl=%20X%20)から文字列![ w ](https://chart.apis.google.com/chart?cht=tx&chl=%20w%20)を導出できるという二項関係 (`Derives`)
2.  シンボル列![ XS ](https://chart.apis.google.com/chart?cht=tx&chl=%20XS%20)から文字列![ w ](https://chart.apis.google.com/chart?cht=tx&chl=%20w%20)を導出できるという二項関係 (`DerivesList`)

先ほどの例に当てはめてみると、

![ \\displaystyle expr \\to^\* NUMBER \\texttt{ '+' } NUMBER ](https://chart.apis.google.com/chart?cht=tx&chl=%20%5Cdisplaystyle%20expr%20%5Cto%5E%2A%20NUMBER%20%5Ctexttt%7B%20%27%2B%27%20%7D%20NUMBER%20)

が`Derives`で、

![ \\displaystyle expr \\texttt{ '+' } term \\to^\* NUMBER \\texttt{ '+' } NUMBER ](https://chart.apis.google.com/chart?cht=tx&chl=%20%5Cdisplaystyle%20expr%20%5Ctexttt%7B%20%27%2B%27%20%7D%20term%20%5Cto%5E%2A%20NUMBER%20%5Ctexttt%7B%20%27%2B%27%20%7D%20NUMBER%20)

が`DerivesList`です。 導出元の型が違うのでLean上で表現するときには2つの二項関係として定義します。 またこれら2つの二項関係はお互いの定義にもう1つの定義を必要とするので、`mutual`を使って相互帰納的に定義します。 これらは最終的に証明したいSoundness定理とは別に、`Invariant.lean`というファイルに保存していくことにします。

variable {G : Grammar}

mutual
  inductive Derives : (x : G.Sym) → (w : List G.Terminal) → Prop where
    | terminal (t : G.Terminal) :
        Derives (Symbol.T t) \[t\]
    | nonterminal (p : G.ProductionId) (w : List G.Terminal)
        (h : DerivesList (G.prod p).rhsRev.reverse w) :
        Derives (Symbol.NT (G.prod p).lhs) w

  inductive DerivesList : (xs : List G.Sym) → (w : List G.Terminal) → Prop where
    | nil :
        DerivesList \[\] \[\]
    | cons (x : G.Sym) (xs : List G.Sym) (u v : List G.Terminal)
        (hx : Derives x u) (hs : DerivesList xs v) :
        DerivesList (x :: xs) (u ++ v)
end

実際にコードを書くときに![ \\to^{\\ast} ](https://chart.apis.google.com/chart?cht=tx&chl=%20%5Cto%5E%7B%5Cast%7D%20)が書けるとカッコいいので`→*`という演算子を定義しておきます[8](#fn:8)。

infix:50 " →\* " => Derives
infix:50 " →\* " => DerivesList

![ term \\to^{\\ast} NUMBER ](https://chart.apis.google.com/chart?cht=tx&chl=%20term%20%5Cto%5E%7B%5Cast%7D%20NUMBER%20)を題材に導出関係を使ったコードを書いてみましょう。

\-- NUMBER →\* NUMBER
theorem numberDerives : (T Terminal.number : G.Sym) →\* \[Terminal.number\] :=
  Derives.terminal (G := G) Terminal.number

-- \[\] →\* \[\]
theorem nilDerives : (\[\] : List G.Sym) →\* \[\] :=
  DerivesList.nil (G := G)

-- \[NUMBER\] →\* \[NUMBER\]
theorem numberListDerives : (\[T Terminal.number\] : List G.Sym) →\* \[Terminal.number\] :=
  DerivesList.cons (G := G)
    (T Terminal.number) \[\] \[Terminal.number\] \[\]
    numberDerives nilDerives

-- factor →\* NUMBER
theorem factorDerives : (NT factor : G.Sym) →\* \[Terminal.number\] :=
  Derives.nonterminal (G := G) r6 \[Terminal.number\] numberListDerives

-- \[factor\] →\* \[NUMBER\]
theorem factorListDerives : (\[NT factor\] : List G.Sym) →\* \[Terminal.number\] :=
  DerivesList.cons (G := G)
    (NT factor) \[\] \[Terminal.number\] \[\]
    factorDerives nilDerives

-- term →\* NUMBER
theorem termDerives : (NT term : G.Sym) →\* \[Terminal.number\] :=
  Derives.nonterminal (G := G) r5 \[Terminal.number\] factorListDerives

導出関係のサンプルコードを書いただけなのにいきなり定理(theorem)が出てきてしまいました。 実は先ほど定義した`Derives`と`DerivesList`は、導出元と導出先を与えることで、命題が得られるようになっています。 そこでサンプルコードでは![ term \\to^{\\ast} NUMBER ](https://chart.apis.google.com/chart?cht=tx&chl=%20term%20%5Cto%5E%7B%5Cast%7D%20NUMBER%20)という命題が成り立つことを証明するコードを書いてみました。 ここで、「Leanでは命題を型として、その命題の証明を型の値として扱うことができます」などと書き始めるとそれは本記事の範囲を超えてしまうので、興味を持った方は[『ゼロから始めるLean言語入門』](https://www.lambdanote.com/products/leanbook)などを読むとよいでしょう。

`theorem termDerives`と`Derives.nonterminal`について少し詳しくみておきましょう。 `theorem termDerives`は![ term ](https://chart.apis.google.com/chart?cht=tx&chl=%20term%20)から![ NUMBER ](https://chart.apis.google.com/chart?cht=tx&chl=%20NUMBER%20)が導出可能であると主張しています。 実際2つの生成規則を用いることで導出が可能です。

![ \\displaystyle term \\xrightarrow{r5} factor \\xrightarrow{r6} NUMBER ](https://chart.apis.google.com/chart?cht=tx&chl=%20%5Cdisplaystyle%20term%20%5Cxrightarrow%7Br5%7D%20factor%20%5Cxrightarrow%7Br6%7D%20NUMBER%20)

そしてその裏付けとなるのが`:=`以降のコードです。 `:=`以降のコードがなにを言っているのかというと、

-   `r5 => ⟨term, [NT factor]⟩ -- term → factor`という生成規則
-   導出可能であると主張している文字列`[Terminal.number]` (`[NUMBER]`)
-   生成規則`r5`の右辺のシンボル列`[factor]`が`[NUMBER]`を導出できるという別の証明`factorListDerives`

`factorListDerives`の証明はまた別の`factorDerives`という証明に依存し、`factorDerives`は`numberListDerives`という証明に依存し、と証明が連鎖していることがわかります。 ところで証明`factorListDerives`は適当な他の証明でいいかというとそうではありません。 ためしに`numberListDerives`を渡してみるとコンパイルエラーが発生します。

 -- term →\* NUMBER
 theorem termDerives : (NT term : G.Sym) →\* \[Terminal.number\] :=
\-  Derives.nonterminal (G := G) r5 \[Terminal.number\] factorListDerives
\+  Derives.nonterminal (G := G) r5 \[Terminal.number\] numberListDerives

`(G.prod r5).rhsRev.reverse`とは`[factor]`のことなので、`[factor] →* [number]`という証明を期待しているところに`[NUMBER] →* [NUMBER]`の証明である`numberListDerives`を渡しているので型が不一致であると怒られるようになりました。

Soundness/Example.lean:186:52: error: Application type mismatch: The argument
  numberListDerives
has type
  \[T number\] →\* \[number\]
but is expected to have type
  (G.prod r5).rhsRev.reverse →\* \[number\]
in the application
  Derives.nonterminal r5 \[number\] numberListDerives

はたしていつこんな制約を実装したのかというと、それは`Derives.nonterminal`を定義したときです。 `(h : DerivesList (G.prod p).rhsRev.reverse w)`という引数に注目してください。 引数`h`には証明を渡す必要があるのですが、その証明に条件が付与されています。 生成規則`p`と導出する文字列`w`について、生成規則の右辺が文字列`w`を導出できることを示している証明しか`h`として渡すことができないという条件です[9](#fn:9)。

inductive Derives : (x : G.Sym) → (w : List G.Terminal) → Prop where
  | terminal (t : G.Terminal) :
      Derives (Symbol.T t) \[t\]
  | nonterminal (p : G.ProductionId) (w : List G.Terminal)
      (h : DerivesList (G.prod p).rhsRev.reverse w) :
      Derives (Symbol.NT (G.prod p).lhs) w

次の話題にうつるまえに一つ余談を。 本来導出というのは開始記号から始まり、非終端記号に対して生成規則を適用していき最終的に文字列(終端記号列)へと展開する、いわばトップダウンともいえる操作です。 一方でシンボルから文字列を導出できることを示すには構文木の葉のほうから証明を積み上げる必要があり、LR parserでいうとreduceに相当する振る舞いであることがわかります。

### スタックと文字列の間の二項関係の定義

文法に関する導出関係を定義しましたが、本来証明をしたいのはparserのSoundnessです。 インタープリターのデータ構造をあらためてみてみると、インタープリターのコアはスタックだということがわかります。

structure Interpreter {G : Grammar} (A : Automaton G) where
  stack : List A.NonInitState
  input : List G.Terminal

そこで文法上の導出関係に続いて、スタックと文字列の間の二項関係を定義しましょう。

インタープリターのスタックには状態が並んでいます。 ここでオートマトンの定義に出てきた`incoming`関数を思い出してください。 `incoming`関数に状態を渡すことで、その状態に対応するシンボルを得ることができます。 つまりスタック上の各状態を`incoming`関数に渡すことでシンボル列を得ることができます。 そしてシンボル列と文字列の間の導出関係は先ほど定義したとおりです。

これを利用してスタック![ stack ](https://chart.apis.google.com/chart?cht=tx&chl=%20stack%20)と文字列![ w ](https://chart.apis.google.com/chart?cht=tx&chl=%20w%20)の間に二項関係を定義します。 ここでは論文の表記に従って![ stack \\Rightarrow w ](https://chart.apis.google.com/chart?cht=tx&chl=%20stack%20%5CRightarrow%20w%20)と書くことにします。

variable {A : Automaton G}

inductive StackDerives :
    (stack : List A.NonInitState) → (w : List G.Terminal) → Prop where
  | nil :
      StackDerives \[\] \[\]
  | cons (stack : List A.NonInitState) (s : A.NonInitState)
      (u v : List G.Terminal)
      (hs : StackDerives stack u) (hx : A.incoming s →\* v) :
      StackDerives (s :: stack) (u ++ v)

infix:50 " ⇒ " => StackDerives

数学的な推論規則として書くと以下のとおりです。

![ \\displaystyle \\frac{}{\\left\[\\,\\right\] \\Rightarrow \\varepsilon} \\qquad \\frac{ stack \\Rightarrow u \\qquad incoming(s) \\to^{\\ast} v }{ (s :: stack) \\Rightarrow uv } ](https://chart.apis.google.com/chart?cht=tx&chl=%20%5Cdisplaystyle%20%5Cfrac%7B%7D%7B%5Cleft%5B%5C%2C%5Cright%5D%20%5CRightarrow%20%5Cvarepsilon%7D%20%5Cqquad%20%5Cfrac%7B%20stack%20%5CRightarrow%20u%20%5Cqquad%20incoming%28s%29%20%5Cto%5E%7B%5Cast%7D%20v%20%7D%7B%20%28s%20%3A%3A%20stack%29%20%5CRightarrow%20uv%20%7D%20)

`nil`は空のスタックと空文字列の間にこの二項関係が成立することを意味しています。 `cons`は以下の2つの条件が満たされるとき、

-   スタック![ stack ](https://chart.apis.google.com/chart?cht=tx&chl=%20stack%20)と文字列![ u ](https://chart.apis.google.com/chart?cht=tx&chl=%20u%20)の間にこの二項関係が成立する (`hs`)
-   状態![ s ](https://chart.apis.google.com/chart?cht=tx&chl=%20s%20)に対応するシンボル![ incoming(s) ](https://chart.apis.google.com/chart?cht=tx&chl=%20incoming%28s%29%20)から文字列![ v ](https://chart.apis.google.com/chart?cht=tx&chl=%20v%20)を導出できる (`hx`)

スタック![ stack ](https://chart.apis.google.com/chart?cht=tx&chl=%20stack%20)に状態![ s ](https://chart.apis.google.com/chart?cht=tx&chl=%20s%20)を積んだスタック![ s :: stack ](https://chart.apis.google.com/chart?cht=tx&chl=%20s%20%3A%3A%20stack%20)と文字列![ uv ](https://chart.apis.google.com/chart?cht=tx&chl=%20uv%20)の間にもこの二項関係が成立することを意味しています。

直感的には、スタックに積まれている状態に対応するシンボル列を構成でき、そのシンボル列から文字列を導出できることを表しています。 ちなみにこの時点では、![ stack ](https://chart.apis.google.com/chart?cht=tx&chl=%20stack%20)に![ s ](https://chart.apis.google.com/chart?cht=tx&chl=%20s%20)を積むような遷移が実際にオートマトンに存在するかどうかは気にしていません。

ここでスタックには先頭に状態を追加しているのに対して、文字列は末尾に連結していることに注意してください。 これは今回の実装ではスタックのトップをリストの先頭として表現しているためです。

具体例で確認しておきましょう。 `1 * 2 NL`という文字列をparseしている途中で、`term → term '*' factor`によるreduceをする直前の様子です。

ここで状態5、10、13について、今回のreduceに関係するLR項と`incoming`の値を確認しておきます。

s5:  term → term · '\*' factor  (incoming(s5)  = term)
s10: term → term '\*' · factor  (incoming(s10) = '\*')
s13: term → term '\*' factor ·  (incoming(s13) = factor)

\-- StackDerives
-- 1 \* 2 NL

-- \[\] ⇒ \[\]
theorem emptyStackDerives : (\[\] : List A.NonInitState) ⇒ \[\] :=
  StackDerives.nil (A := A)

-- \[s5\] ⇒ \[NUMBER\]
theorem termStackDerives : (\[s5\] : List A.NonInitState) ⇒ \[number\] :=
  StackDerives.cons (A := A)
    \[\] s5 \[\] \[number\]
    emptyStackDerives termDerives

-- \[s5, s10\].reverse ⇒ \[NUMBER, '\*'\]
theorem termTimesStackDerives :
    (\[s5, s10\] : List A.NonInitState).reverse ⇒ \[number, Terminal.times\] :=
  StackDerives.cons (A := A)
    \[s5\] s10 \[number\] \[Terminal.times\]
    termStackDerives (Derives.terminal (G := G) Terminal.times)

-- \[s5, s10, s13\].reverse ⇒ \[NUMBER, '\*', NUMBER\]
theorem termTimesFactorStackDerives :
    (\[s5, s10, s13\] : List A.NonInitState).reverse ⇒
      \[number, Terminal.times, number\] :=
    StackDerives.cons (A := A)
      \[s5, s10\].reverse s13 \[number, Terminal.times\] \[number\]
      termTimesStackDerives factorDerives

文法上の導出関係のときと同様に、二項関係についても定理を用意しました。 `termTimesFactorStackDerives`の証明のためには`termTimesStackDerives`が、`termTimesStackDerives`の証明のためには`termStackDerives`が、`termStackDerives`の証明のためには`emptyStackDerives`がそれぞれ必要なことがわかります。 `emptyStackDerives`は二項関係のうち空のスタックと空文字列のときの関係なので、他の証明を必要としません。

また`termTimesFactorStackDerives`と`termStackDerives`の証明では`factorDerives`や`termDerives`を利用しています。 `termTimesFactorStackDerives`の証明では![ incoming(s13) \\to^{\\ast} NUMBER ](https://chart.apis.google.com/chart?cht=tx&chl=%20incoming%28s13%29%20%5Cto%5E%7B%5Cast%7D%20NUMBER%20)の証明を最後の引数として渡す必要があります。 ここで![ incoming(s13) = factor ](https://chart.apis.google.com/chart?cht=tx&chl=%20incoming%28s13%29%20%3D%20factor%20)なので、![ factor \\to^{\\ast} NUMBER ](https://chart.apis.google.com/chart?cht=tx&chl=%20factor%20%5Cto%5E%7B%5Cast%7D%20NUMBER%20)、すなわち先ほど導出関係のところで証明した`factorDerives`を使うことができます。 文法上の導出関係と、スタックと文字列の間の二項関係がここで紐づけられていることがわかります。

## Soundness不変条件の定義と証明方針

Soundness定理は、parserが入力文字列`input`を受理していることや、開始記号から入力文字列`input`が導出できることなど、いわばスタートとゴールだけをみています。

一方でparserの処理にしても、文字列の導出にしても、いくつもの細かなステップの繰り返しからなります。 証明を進めていくうえで、スタートからゴールまでをまとめて扱うよりも、1ステップごとの変化を扱ったほうが楽ということはよくあります。

今回はparserの1つ1つの処理や、導出の1ステップの間に変化しない条件をうまく定義して証明を進めていきます。 このような条件を不変条件と呼びます。

というわけでこれから大きく分けて以下の3つの手順を踏んで証明を与えます。

1.  証明にとって良い特性をもった不変条件を定義する
2.  文法![ G ](https://chart.apis.google.com/chart?cht=tx&chl=%20G%20)とオートマトン![ A ](https://chart.apis.google.com/chart?cht=tx&chl=%20A%20)に一定の性質を求めることで、不変条件が満たされることを示す
3.  不変条件が満たされることを用いて、Soundness定理を証明する

### Soundness不変条件の定義

Soundnessの証明の中心となるSoundness不変条件を定義します。 Soundness不変条件とは、parserが文字列![ w ](https://chart.apis.google.com/chart?cht=tx&chl=%20w%20)を消費し、そのときのスタックが![ s ](https://chart.apis.google.com/chart?cht=tx&chl=%20s%20)であるならば![ s \\Rightarrow w ](https://chart.apis.google.com/chart?cht=tx&chl=%20s%20%5CRightarrow%20w%20)が成立するというものです。 消費した文字列を扱う必要があるのですが、`Interpreter.input`で管理しているのは残りの文字列だけです。

structure Interpreter {G : Grammar} (A : Automaton G) where
  stack : List A.NonInitState
  input : List G.Terminal

しかし、消費した文字列と残りの文字列を連結すれば、元々の入力文字列になるはずです。 元々parserに与えられた入力文字列を![ input ](https://chart.apis.google.com/chart?cht=tx&chl=%20input%20)、残りの文字列を![ rest ](https://chart.apis.google.com/chart?cht=tx&chl=%20rest%20)とするとSoundness不変条件は以下のように表現できます。

![ \\displaystyle \\exists\\ w,\\quad s \\Rightarrow w \\land input = w \\cdot rest ](https://chart.apis.google.com/chart?cht=tx&chl=%20%5Cdisplaystyle%20%5Cexists%5C%20w%2C%5Cquad%20s%20%5CRightarrow%20w%20%5Cland%20input%20%3D%20w%20%5Ccdot%20rest%20)

つまり、以下の2つの条件を満たす文字列![ w ](https://chart.apis.google.com/chart?cht=tx&chl=%20w%20)が存在するということになります。

-   スタック![ s ](https://chart.apis.google.com/chart?cht=tx&chl=%20s%20)と文字列![ w ](https://chart.apis.google.com/chart?cht=tx&chl=%20w%20)の間に二項関係![ \\Rightarrow ](https://chart.apis.google.com/chart?cht=tx&chl=%20%5CRightarrow%20)が成り立つ
-   文字列![ w ](https://chart.apis.google.com/chart?cht=tx&chl=%20w%20)と文字列![ rest ](https://chart.apis.google.com/chart?cht=tx&chl=%20rest%20)を連結すると、入力文字列![ input ](https://chart.apis.google.com/chart?cht=tx&chl=%20input%20)になる

これをLeanで定義すると以下のようになります。

\-- Soundness不変条件

def Interpreter.SoundnessInvariant
    (self : Interpreter A) (input : List G.Terminal) : Prop :=
  ∃ w, self.stack ⇒ w ∧ input = w ++ self.input

先ほどと同様に`1 * 2 NL`という入力文字列を例にSoundness不変条件が成り立つことを証明してみましょう。

`term → term '*' factor`によるreduceを行う直前のインタープリターの様子を`beforeReduceR4`として定義しておきます。 `1 * 2`までは消費済みなので、`input`には`NL`だけが残っています。

def beforeReduceR4 : Interpreter A where
  stack := \[s5, s10, s13\].reverse
  input := \[nl\]

`beforeReduceR4`を対象に`SoundnessInvariant`を証明してみます。

theorem beforeReduceR4Invariant :
    beforeReduceR4.SoundnessInvariant \[number, Terminal.times, number, nl\] :=
  Exists.intro
    \[number, Terminal.times, number\]
    (And.intro
      termTimesFactorStackDerives
      (Eq.refl (\[number, Terminal.times, number\] ++ \[nl\])))

`beforeReduceR4.SoundnessInvariant`と書くことで`SoundnessInvariant`の第1引数に`beforeReduceR4`が渡されるので、残りの引数は入力文字列全体を表す`(input : List G.Terminal)`です。 今回の入力文字列は`1 * 2 NL`なので`[number, Terminal.times, number, nl]`を渡します。

`:=`の右側に移って具体的な証明をみていきましょう。 右辺では具体的な値を構成すればいいので、`∃ w, self.stack ⇒ w ∧ input = w ++ self.input`を満たすように値を選んでいきます。 `SoundnessInvariant`は`∃`(`Exists`)の中に`∧`(`And`)が入った構造をしています。 まず`∃ w`の`w`に相当する具体的な消費済み文字列`[number, Terminal.times, number]`を指定します。

次に`∧`の左辺は`self.stack ⇒ w`、つまり`beforeReduceR4`のスタック(`[s5, s10, s13].reverse`)と`[number, Terminal.times, number]`の間に二項関係`⇒`が成り立つことの証明を渡す必要があります。 これはまさしく`termTimesFactorStackDerives`という名前で証明済みです。

最後に`∧`の右辺は`input = w ++ self.input`、つまり`[number, Terminal.times, number, nl] = [number, Terminal.times, number] ++ [nl]`の証明を渡す必要があります。 `++`の定義から自明なのですが、`Eq.refl`を使って証明を明示してみました。

今回は説明の都合上`Exists.intro`や`And.intro`といったコンストラクタを明示的に書いてきましたが、Leanでは構成したい値の型から使用するコンストラクタが決まる場合、`⟨ ⟩`という記法を使ってコンストラクタの名前を省略できます。

また、今回のように等式の両辺が計算によって同じ値になる場合には`rfl`を使って証明することができます。

これらを使うと先ほどの証明は以下のように書くことができます。 おそらく多くの場合はこちらの書き方が好まれるのではないかと思います。

theorem beforeReduceR4Invariant :
    beforeReduceR4.SoundnessInvariant \[number, Terminal.times, number, nl\] :=
  ⟨\[number, Terminal.times, number\],
    ⟨termTimesFactorStackDerives, rfl⟩⟩

これで

-   与えられた文法![ G ](https://chart.apis.google.com/chart?cht=tx&chl=%20G%20)とオートマトン![ A ](https://chart.apis.google.com/chart?cht=tx&chl=%20A%20)からつくったparserで
-   `1 * 2 NL`という特定の入力文字列を構文解析している途中の
-   `term → term '*' factor`によるreduceを行う直前という

とても具体的な状況下でSoundness不変条件が成立することを証明できました。 しかし、不変条件と呼ぶからには構文解析を進めている間、常にこの性質が成立していてほしいものです。 そこで、次はインタープリターが処理を1ステップ進めてもSoundness不変条件が保存されることを証明していきましょう。

### Soundness不変条件の証明方針

ここからは特定の文法やオートマトン、入力文字列に依存しない一般的な証明を行なっていきます。 ところで適当に構成したインタープリターについてSoundness不変条件が成立するでしょうか？ もちろんそんなことはありません。 私たちが関心を持っているのは、初期状態から構文解析を進めていく過程で実際に出現するインタープリターです。 そのようなインタープリターについてSoundness不変条件が成立することを証明するために、オートマトンに対して要求する性質は`A.IncomingConsistent`だけです。

以下では`A.IncomingConsistent`が成立することを前提に、Soundness不変条件を証明します。 証明はインタープリターのステップに関する帰納法を用いて行います。 つまり、

1.  インタープリターの初期状態でSoundness不変条件が成立することを示し
2.  Soundness不変条件が成立しているとき、処理を1ステップ進めた結果が`progress`であれば、次の状態でもSoundness不変条件が成立する

ということを示します。

1つめのインタープリターの初期状態について考えてみましょう。 スタックは空であり、消費済み文字列も空です。 残りの文字列は入力文字列全体です。

![ \\displaystyle \\begin{aligned} stack &= \[\] \\\\ w &= \\varepsilon \\\\ rest &= input \\end{aligned} ](https://chart.apis.google.com/chart?cht=tx&chl=%20%5Cdisplaystyle%20%5Cbegin%7Baligned%7D%20stack%20%26%3D%20%5B%5D%20%5C%5C%20w%20%26%3D%20%5Cvarepsilon%20%5C%5C%20rest%20%26%3D%20input%20%5Cend%7Baligned%7D%20)

theorem Interpreter.initial\_invariant
    (A : Automaton G) (input : List G.Terminal) :
    ({ stack := \[\], input := input } : Interpreter A).SoundnessInvariant input :=
  ⟨\[\], StackDerives.nil (A := A), rfl⟩

先ほど証明した`beforeReduceR4Invariant`と同様に

-   消費済み文字列(`w = []`)
-   空のスタックと空文字列のあいだに二項関係が成り立つことの証明(`StackDerives.nil (A := A)`)
-   `input = [] ++ input`であることの証明(`rfl`)

を与えることで証明できます。

ここで注意したいのは、先ほどの`beforeReduceR4Invariant`とは異なり`Interpreter.initial_invariant`の証明では具体的な文法やオートマトン、入力文字列を指定していないということです。 `A.IncomingConsistent`すら使っていません。 そのため`Example.lean`ではなく`Invariant.lean`に実装しています。

それでは2つめの点について考えてみましょう。

インタープリターが1ステップ処理を進めた結果には`progress`、`accept`、`fail`(構文エラー)、`error`(内部エラー)の4つがあります。 `progress`になるのは`shift`または`reduce`に成功した場合です。それぞれについてSoundness不変条件が保存されることを証明する必要があります。 また`accept`についてはSoundness不変条件が成立していることを利用して、開始記号から入力文字列を導出できることを証明する必要があります。 今回証明したいSoundnessはparserが文字列を受理した場合についての性質なので、`fail`や`error`については導出可能性を証明する必要はありません。

それではshift、reduce、acceptのそれぞれを見ていきましょう。

## shiftによる不変条件の保存

比較的簡単なshiftから始めましょう。 引き続き`1 * 2 NL`という入力文字列を対象に、`'*'`をshiftする前後の様子をみてみます。

(a) shift前

symbol     term   ← top
state      s5     ← top
consumed   1

(b) shift後

symbol     term   '\*'   ← top
state      s5     s10   ← top
consumed   1      \*

shift前にSoundness不変条件が成立していると仮定しているので

![ \\displaystyle \[s5\] \\Rightarrow NUMBER ](https://chart.apis.google.com/chart?cht=tx&chl=%20%5Cdisplaystyle%20%5Bs5%5D%20%5CRightarrow%20NUMBER%20)

が成り立ちます。 `'*'`をshiftして状態10に遷移するので、`incoming`の整合性から

![ \\displaystyle incoming(s10) = \\texttt{'\*'} ](https://chart.apis.google.com/chart?cht=tx&chl=%20%5Cdisplaystyle%20incoming%28s10%29%20%3D%20%5Ctexttt%7B%27%2A%27%7D%20)

が成り立ちます。 `'*'`は終端記号であり、終端記号は自身からなる文字列を導出できるので

![ \\displaystyle incoming(s10) \\to^{\\ast} \\texttt{'\*'} ](https://chart.apis.google.com/chart?cht=tx&chl=%20%5Cdisplaystyle%20incoming%28s10%29%20%5Cto%5E%7B%5Cast%7D%20%5Ctexttt%7B%27%2A%27%7D%20)

が成り立ちます。 これでスタックと文字列の間の二項関係の定義を用いることができます[10](#fn:10)。

![ \\displaystyle \\frac{ \[s5\] \\Rightarrow NUMBER \\qquad incoming(s10) \\to^{\\ast} \\texttt{'\*'} }{ \[s10, s5\] \\Rightarrow NUMBER\\ \\texttt{'\*'} } ](https://chart.apis.google.com/chart?cht=tx&chl=%20%5Cdisplaystyle%20%5Cfrac%7B%20%5Bs5%5D%20%5CRightarrow%20NUMBER%20%5Cqquad%20incoming%28s10%29%20%5Cto%5E%7B%5Cast%7D%20%5Ctexttt%7B%27%2A%27%7D%20%7D%7B%20%5Bs10%2C%20s5%5D%20%5CRightarrow%20NUMBER%5C%20%5Ctexttt%7B%27%2A%27%7D%20%7D%20)

これでSoundness不変条件を構成する2つの条件のうち、1つめが成立することを示せました。 あとは2つめの条件、すなわち消費済み文字列`1 *`と残りの文字列`2 NL`を連結すると、元々の入力文字列`1 * 2 NL`になることを確認すればよさそうです。

それではこれを一般化してLeanで証明してみましょう。

theorem Interpreter.shift\_invariant
    (self : Interpreter A) (input : List G.Terminal)
    (t : G.Terminal) (rest : List G.Terminal) (s : A.NonInitState)
    (h : A.IncomingConsistent)
    (hinv : self.SoundnessInvariant input)
    (hrest : self.input = t :: rest)
    (hshift : A.actionTable self.currentState (some t) = Action.shift s) :
    ({ stack := s :: self.stack, input := rest } : Interpreter A).SoundnessInvariant input := by
  sorry

まずは定理の主張だけを見てみましょう。 この定理は5つの値を引数にとります。

-   `self`: shift前のインタープリター
-   `input`: 元々parserに与えられた入力文字列
-   `t`: shiftによって消費する終端記号
-   `rest`: shift後に残っている文字列
-   `s`: shiftによって遷移する先の状態

先ほどの具体例に当てはめると以下のようになります。

引数

具体例

`self.stack`

`[s5]`

`self.input`

`[Terminal.times, number, nl]`

`input`

`[number, Terminal.times, number, nl]`

`t`

`Terminal.times`

`rest`

`[number, nl]`

`s`

`s10`

さらに4つの証明を引数にとります。

-   `h`: `incoming`の整合性が成立しているという証明
-   `hinv`: shift前にSoundness不変条件が成立しているという証明
-   `hrest`: shift前に残っている文字列が、終端記号`t`を先頭とし、それに文字列`rest`が続くものであるという証明
-   `hshift`: 現在の状態で終端記号`t`を先読みしたとき、`actionTable`のエントリーが状態`s`へのshiftであるという証明

これらを用いて

({ stack := s :: self.stack, input := rest } : Interpreter A).SoundnessInvariant input

すなわち、shift後にもSoundness不変条件が成立するという定理です。

それでは証明の中身をみていきましょう。 先ほどの`sorry`を以下のコードで置き換えます。

  obtain ⟨w, hstack, hw⟩ := hinv

  have hincoming : A.incoming s = Symbol.T t :=
    h.1 self.currentState t s hshift

  have hx : A.incoming s →\* \[t\] := by
    rw \[hincoming\]
    exact Derives.terminal t

  have hnext : (s :: self.stack) ⇒ (w ++ \[t\]) :=
    StackDerives.cons self.stack s w \[t\] hstack hx

  have hinput : input = (w ++ \[t\]) ++ rest := by
    rw \[hw\]
    rw \[hrest\]
    rw \[List.append\_assoc\]
    rfl

  exact ⟨w ++ \[t\], hnext, hinput⟩

ここまでの証明では`:=`の右側にコンストラクタを使って構成した値を直接書いてきました。 今回は少し証明が複雑になってきたので、`by`を使って証明を書いています。 Leanでは`by`を使うことで、タクティク(tactic)と呼ばれる命令を使って段階的に証明を構成することができます。

それぞれの行を細かくみていきます。

### shift前のSoundness不変条件を分解する

  obtain ⟨w, hstack, hw⟩ := hinv

`hinv`はshift前にSoundness不変条件が成立していることの証明でした。 Soundness不変条件の定義は次のような形をしていました。

∃ w, self.stack ⇒ w ∧ input = w ++ self.input

`obtain`をつかうことで、この証明から以下の3つを取り出すことができます。

w      : List G.Terminal
hstack : self.stack ⇒ w
hw     : input = w ++ self.input

それぞれ

-   `w`はshift前までに消費した文字列
-   `hstack`はshift前のスタックと文字列`w`の間に二項関係が成立することの証明
-   `hw`は文字列`w`と残りの文字列を連結すると元々の入力文字列になることの証明

です。

ここであらためて今証明しようとしている命題を確認しておきましょう。 shift後のSoundness不変条件はこのような形をしています。

∃ w', (s :: self.stack) ⇒ w' ∧ input = w' ++ rest

ここで`w'`として`w ++ [t]`を選ぶことにします。 すると、あとは以下の命題を証明すればよいことになります。

(s :: self.stack) ⇒ (w ++ \[t\]) ∧ input = (w ++ \[t\]) ++ rest

この命題は以下の二つに分解できるので、それぞれ証明していきます。

(s :: self.stack) ⇒ (w ++ \[t\])
input = (w ++ \[t\]) ++ rest

### `(s :: self.stack) ⇒ (w ++ [t])`の証明

二項関係に関する証明のうち、`self.stack ⇒ w`についてはすでに`hstack`として得られています。 なので、本節の冒頭で議論した比較的簡単なshiftの例を思い出すと、あとは`A.incoming s →* [t]`を証明すればよさそうです。

#### shift先の状態に対応するシンボル

まず`A.incoming s = t`を証明して、次に`t →* [t]`を証明することで、`A.incoming s →* [t]`を証明しましょう。

  have hincoming : A.incoming s = Symbol.T t :=
    h.1 self.currentState t s hshift

`have`を使うことで補題を証明して、もとの証明の中で使うことができるようになります。 ここでは![ incoming(s) = t ](https://chart.apis.google.com/chart?cht=tx&chl=%20incoming%28s%29%20%3D%20t%20)という補題に`hincoming`という名前をつけています。

`h`は`A.IncomingConsistent`が成立していることの証明です。 これは`A ∧ B`という形をしていました。

def Automaton.IncomingConsistent {G : Grammar} (A : Automaton G) : Prop :=
  (∀ (state : State A.NonInitState)
     (t : G.Terminal)
     (s : A.NonInitState),
    A.actionTable state (some t) = Action.shift s →
    A.incoming s = Symbol.T t) ∧
  (∀ (state : State A.NonInitState)
     (nt : G.NonTerminal)
     (s : A.NonInitState),
    A.gotoTable state nt = some s →
    A.incoming s = Symbol.NT nt)

`h.1`と書くことで`∧`の左側の命題についての証明を取り出すことができます。 `h.1`に対して

-   現在の状態 `self.currentState`
-   先読みした終端記号 `t`
-   shift先の状態 `s`
-   `A.actionTable self.currentState (some t) = Action.shift s`の証明 `hshift`

という4つの引数を渡すことで、`A.incoming s = Symbol.T t`の証明が得られます。

#### shift先の状態に対応するシンボルからの導出

続いて`A.incoming s →* [t]`の証明をします。

  have hx : A.incoming s →\* \[t\] := by
    rw \[hincoming\]
    exact Derives.terminal t

`rw`という新しいタクティクを使いました。 `rw`はrewriteの略で、等式の証明を使って書き換えを行うことができます。

今証明したいのは`A.incoming s →* [t]`で、`hincoming : A.incoming s = Symbol.T t`です。 `rw [hincoming]`によって証明したい命題を書き換えると、`Symbol.T t →* [t]`になります。 つまり`t`という終端記号から`[t]`という文字列が導出できることの証明がほしいわけです。 ところでこれは`Derives.terminal t`の型そのものです。 よって`exact`というタクティクを使って証明を与えることができます。

#### shift後のスタックと消費済み文字列の間の二項関係

いよいよ二項関係の証明です。

  have hnext : (s :: self.stack) ⇒ (w ++ \[t\]) :=
    StackDerives.cons self.stack s w \[t\] hstack hx

`⇒`で表される二項関係が成立することを証明したいので、`StackDerives`のコンストラクタを使います。 どうみても`nil`ではないので`cons`です。

inductive StackDerives :
    (stack : List A.NonInitState) → (w : List G.Terminal) → Prop where
  | nil :
      StackDerives \[\] \[\]
  | cons (stack : List A.NonInitState) (s : A.NonInitState)
      (u v : List G.Terminal)
      (hs : StackDerives stack u) (hx : A.incoming s →\* v) :
      StackDerives (s :: stack) (u ++ v)

使えそうな引数を列挙していきましょう。

-   `stack`: shift前のスタックなので`self.stack`を使う
-   `s`: shift先の状態なので、定理の引数として渡されている`s`を使う
-   `u`: shift前の消費済み文字列なので`hinv`から取り出した`w`を使う
-   `v`: shiftによって消費する文字列なので、引数`t`からなるリスト`[t]`を使う
-   `hs`: `self.stack ⇒ w`の証明なので、`hinv`から取り出した`hstack`を使う
-   `hx`: `A.incoming s →* [t]`の証明なので、先ほど証明した`hx`を使う

これらを渡すことで`(s :: self.stack) ⇒ (w ++ [t])`の証明を得ることができます。 この証明に`hnext`という名前をつけておきます。 これで二項関係に関する証明は完了です。 shift後のSoundness不変条件を構成する2つの条件のうち、1つめを証明することができました。 コードの行数は実質8行ですが、思ったより長い説明になりました。

### `input = (w ++ [t]) ++ rest`の証明

Soundness不変条件を構成する2つの条件のうち、残りの1つは文字列に関するものでした。

(s :: self.stack) ⇒ (w ++ \[t\]) -- これは証明済み
input = (w ++ \[t\]) ++ rest

shift前までに消費した文字列は`w`であり、今回のshiftによって新たに終端記号`t`を消費します。 したがってshift後の消費済み文字列は`w ++ [t]`になります。 この文字列とshift後に残っている文字列`rest`を連結すると、元々の入力文字列`input`になることを証明します。

  have hinput : input = (w ++ \[t\]) ++ rest := by
    -- ⊢ input = (w ++ \[t\]) ++ rest
    rw \[hw\]
    -- ⊢ w ++ self.input = (w ++ \[t\]) ++ rest
    rw \[hrest\]
    -- ⊢ w ++ (t :: rest) = (w ++ \[t\]) ++ rest
    rw \[List.append\_assoc\]
    -- ⊢ w ++ (t :: rest) = w ++ (\[t\] ++ rest)
    rfl

ここでは`rw`を3回使って証明したい命題を書き換えています。 途中経過がわかりやすいように、それぞれの時点で証明すべき命題(ゴール)をコメントとして記載しておきました。 筆者はVS Codeでゴールを追いかけながらコードを読んでいるのですが、それでも目が滑ります。 `⊢`の右側がその時点でのゴールです。

今回使用する等式は以下の3つです。

hw    : input = w ++ self.input
hrest : self.input = t :: rest

`hw`はshift前のSoundness不変条件の証明を`obtain`で分解したときに得られたもので、`hrest`は定理の引数として与えられたものです。 もうひとつの`List.append_assoc`はLeanの標準ライブラリで定義されている定理で、リストの連結について結合律が成立することを主張しています。

(as ++ bs) ++ cs = as ++ (bs ++ cs)

この3つの等式を使って順番に書き換えを行うと、最終的にゴールは以下のようになります。

⊢ w ++ (t :: rest) = w ++ (\[t\] ++ rest)

ここで右辺の`[t] ++ rest`を計算すると`t :: rest`になるので、両辺が一致します。 あとは`rfl`を使えば証明完了です。

### shift後のSoundness不変条件の証明

長い道のりでしたが、やっとSoundness不変条件の証明を構成するために必要なものがすべて揃いました。

exact ⟨w ++ \[t\], hnext, hinput⟩

shift後のSoundness不変条件は以下のような形をしていました。

∃ w', (s :: self.stack) ⇒ w' ∧ input = w' ++ rest

これに対して以下の3つを与えることで証明を構成できます。

-   `w'`として`w ++ [t]`
-   `(s :: self.stack) ⇒ (w ++ [t])`の証明として`hnext`
-   `input = (w ++ [t]) ++ rest`の証明として`hinput`

これで任意の文法![ G ](https://chart.apis.google.com/chart?cht=tx&chl=%20G%20)、![ incoming ](https://chart.apis.google.com/chart?cht=tx&chl=%20incoming%20)の整合性を満たすオートマトン![ A ](https://chart.apis.google.com/chart?cht=tx&chl=%20A%20)、入力文字列![ input ](https://chart.apis.google.com/chart?cht=tx&chl=%20input%20)について、shift前にSoundness不変条件が成立しているならば、shift後にもSoundness不変条件が成立することを証明できました。

## reduceによる不変条件の保存

shiftの場合の証明ができたので、reduceについて考えてみましょう。 引き続き`1 * 2 NL`という入力文字列を対象に、以下の生成規則でreduceする前後の様子をみてみます。

![ \\displaystyle term \\to term\\ \\texttt{'\*'}\\ factor ](https://chart.apis.google.com/chart?cht=tx&chl=%20%5Cdisplaystyle%20term%20%5Cto%20term%5C%20%5Ctexttt%7B%27%2A%27%7D%5C%20factor%20)

(a) reduce前

symbol     term   '\*'   factor   ← top
state      s5     s10   s13      ← top
consumed   1      \*     2

(b) pop後(空のスタック)

symbol     -     |
state      init  |

(c) reduce後

symbol     term    ← top
state      s5      ← top
consumed   1 \* 2

reduce前にSoundness不変条件が成立していると仮定しているので

![ \\displaystyle \[s13, s10, s5\] \\Rightarrow NUMBER\\ \\texttt{'\*'}\\ NUMBER ](https://chart.apis.google.com/chart?cht=tx&chl=%20%5Cdisplaystyle%20%5Bs13%2C%20s10%2C%20s5%5D%20%5CRightarrow%20NUMBER%5C%20%5Ctexttt%7B%27%2A%27%7D%5C%20NUMBER%20)

が成り立ちます[11](#fn:11)。

ここでスタック上のそれぞれの状態に対応するシンボルを考えてみます。

![ \\displaystyle \\begin{aligned} incoming(s5) &= term \\\\ incoming(s10) &= \\texttt{'\*'} \\\\ incoming(s13) &= factor \\end{aligned} ](https://chart.apis.google.com/chart?cht=tx&chl=%20%5Cdisplaystyle%20%5Cbegin%7Baligned%7D%20incoming%28s5%29%20%26%3D%20term%20%5C%5C%20incoming%28s10%29%20%26%3D%20%5Ctexttt%7B%27%2A%27%7D%20%5C%5C%20incoming%28s13%29%20%26%3D%20factor%20%5Cend%7Baligned%7D%20)

スタックと文字列の間の二項関係の定義をたどり、それぞれの状態に対応するシンボルの導出関係を取り出すと、以下が成り立つことが示せます。

![ \\displaystyle term\\ \\texttt{'\*'}\\ factor \\to^{\\ast} NUMBER\\ \\texttt{'\*'}\\ NUMBER ](https://chart.apis.google.com/chart?cht=tx&chl=%20%5Cdisplaystyle%20term%5C%20%5Ctexttt%7B%27%2A%27%7D%5C%20factor%20%5Cto%5E%7B%5Cast%7D%20NUMBER%5C%20%5Ctexttt%7B%27%2A%27%7D%5C%20NUMBER%20)

今回のreduceで使用する生成規則は

![ \\displaystyle term \\to term\\ \\texttt{'\*'}\\ factor ](https://chart.apis.google.com/chart?cht=tx&chl=%20%5Cdisplaystyle%20term%20%5Cto%20term%5C%20%5Ctexttt%7B%27%2A%27%7D%5C%20factor%20)

なので、組み合わせることで

![ \\displaystyle term \\to^{\\ast} NUMBER\\ \\texttt{'\*'}\\ NUMBER ](https://chart.apis.google.com/chart?cht=tx&chl=%20%5Cdisplaystyle%20term%20%5Cto%5E%7B%5Cast%7D%20NUMBER%5C%20%5Ctexttt%7B%27%2A%27%7D%5C%20NUMBER%20)

を導くことができます。

実際にreduceを行うことを考えます。 まずスタックから3つの状態をpopし、スタックが空になります。 このときの状態は初期状態です。 続いて初期状態から非終端記号![ term ](https://chart.apis.google.com/chart?cht=tx&chl=%20term%20)でgotoし、状態5に遷移します。 ここで`incoming`の整合性から

![ \\displaystyle incoming(s5) = term ](https://chart.apis.google.com/chart?cht=tx&chl=%20%5Cdisplaystyle%20incoming%28s5%29%20%3D%20term%20)

が成り立ちます。 先ほど示した

![ \\displaystyle term \\to^{\\ast} NUMBER\\ \\texttt{'\*'}\\ NUMBER ](https://chart.apis.google.com/chart?cht=tx&chl=%20%5Cdisplaystyle%20term%20%5Cto%5E%7B%5Cast%7D%20NUMBER%5C%20%5Ctexttt%7B%27%2A%27%7D%5C%20NUMBER%20)

と組み合わせることで

![ \\displaystyle incoming(s5) \\to^{\\ast} NUMBER\\ \\texttt{'\*'}\\ NUMBER ](https://chart.apis.google.com/chart?cht=tx&chl=%20%5Cdisplaystyle%20incoming%28s5%29%20%5Cto%5E%7B%5Cast%7D%20NUMBER%5C%20%5Ctexttt%7B%27%2A%27%7D%5C%20NUMBER%20)

が成り立ちます。

必要なパーツが揃ったのでスタックと文字列の間の二項関係の定義を用いることができます。

![ \\displaystyle \\frac{ \[\] \\Rightarrow \\varepsilon \\qquad incoming(s5) \\to^{\\ast} NUMBER\\ \\texttt{'\*'}\\ NUMBER }{ \[s5\] \\Rightarrow NUMBER\\ \\texttt{'\*'}\\ NUMBER } ](https://chart.apis.google.com/chart?cht=tx&chl=%20%5Cdisplaystyle%20%5Cfrac%7B%20%5B%5D%20%5CRightarrow%20%5Cvarepsilon%20%5Cqquad%20incoming%28s5%29%20%5Cto%5E%7B%5Cast%7D%20NUMBER%5C%20%5Ctexttt%7B%27%2A%27%7D%5C%20NUMBER%20%7D%7B%20%5Bs5%5D%20%5CRightarrow%20NUMBER%5C%20%5Ctexttt%7B%27%2A%27%7D%5C%20NUMBER%20%7D%20)

これでSoundness不変条件を構成する2つの条件のうち、1つめが成立することを示せました。

またreduceでは入力文字列を消費しません。 そのため消費済み文字列`1 * 2`と残りの文字列`NL`を連結すると、元々の入力文字列`1 * 2 NL`になるという2つめの条件も引き続き成立します。 つまりここまでの証明でreduce後もSoundness不変条件が成立するといえます。

それではこれを一般化して証明してみましょう。

### reduceStepによる不変条件の保存

まずは定理の主張をみてみましょう。

theorem Interpreter.reduceStep\_invariant
    (self next : Interpreter A) (p : G.ProductionId)
    (input : List G.Terminal)
    (h : A.IncomingConsistent)
    (hinv : self.SoundnessInvariant input)
    (hreduce : self.reduceStep p = Interpreter.StepResult.progress next) :
    next.SoundnessInvariant input := by
  sorry

この定理は4つの値を引数にとります。

-   `self`: reduce前のインタープリター
-   `next`: reduce後のインタープリター
-   `p`: reduceに使用する生成規則のID
-   `input`: 元々parserに与えられた入力文字列

先ほどの具体例に当てはめると以下のようになります。

引数

具体例

`self.stack`

`[s13, s10, s5]`

`self.input`

`[nl]`

`next.stack`

`[s5]`

`next.input`

`[nl]`

`p`

`r4`

`input`

`[number, Terminal.times, number, nl]`

さらに3つの証明を引数にとります。

-   `h`: `incoming`の整合性が成立しているという証明
-   `hinv`: reduce前にSoundness不変条件が成立しているという証明
-   `hreduce`: 生成規則`p`を用いてreduceした結果、インタープリターが`next`に遷移したという証明

これらを用いてreduce後にもSoundness不変条件が成立するという定理です。

next.SoundnessInvariant input

shiftのときの繰り返しになりますが、`SoundnessInvariant`は2つの命題からなります。

def Interpreter.SoundnessInvariant
    (self : Interpreter A) (input : List G.Terminal) : Prop :=
  ∃ w, self.stack ⇒ w ∧ input = w ++ self.input

スタックと消費済み文字列の間の二項関係に関する命題と、入力文字列・消費済み文字列・未消費の文字列に関する命題です。 まずは前者を考えます。

#### reduce後のインタープリターの構成を明らかにする

今回証明したいのは

next.SoundnessInvariant input

ですが、そもそも`next`がどのようなスタックや残りの文字列を持ったインタープリターであるか分からないのでは証明のしようがありません。 しかし`next`について現時点でわかっていることもあります。 それは`hreduce`による制約を受けているということです。 そこで`reduceStep`の定義を展開し、reduceに成功した場合に`next`がどのように構成されているのかを明らかにしましょう。

`reduceStep`の定義をもう一度確認してみましょう。

def reduceStep (self : Interpreter A) (p : G.ProductionId) : StepResult A :=
  let rule := G.prod p
  match self.pop rule.rhsRev with
  | none => StepResult.error
  | some afterPop =>
      match A.gotoTable afterPop.currentState rule.lhs with
      | none => StepResult.error
      | some s =>
          StepResult.progress { afterPop with stack := s :: afterPop.stack }

`reduceStep`には以下の3つのパターンがあります。

1.  popに失敗して`StepResult.error`を返す
2.  popに成功するが、`gotoTable`に対応するエントリーが存在しないため`StepResult.error`を返す
3.  popに成功し、`gotoTable`に対応するエントリーが存在するので`StepResult.progress`を返す

ここで今回の定理の前提の1つである`hreduce`をみてみましょう。

hreduce : self.reduceStep p = Interpreter.StepResult.progress next

`StepResult.progress`が返ること、そのときコンストラクタにはこの定理の引数である`next`が渡されていることの2つを`hreduce`が示しています。 1つめと2つめのパターンでは`StepResult.error`が返されるので、`hreduce`と矛盾します。 したがって今回考える必要があるのは3つめのパターンだけです。

`reduceStep`の実装より、このとき`next`は以下のように構成されているはずです。

{ afterPop with stack := s :: afterPop.stack }

それではこのことを示してみましょう。 先ほどの`sorry`を以下のコードで置き換えます。

  unfold Interpreter.reduceStep at hreduce
  cases hpop : self.pop (G.prod p).rhsRev with
  | none => simp \[hpop\] at hreduce
  | some afterPop =>
      cases hgoto : A.gotoTable afterPop.currentState (G.prod p).lhs with
      | none => simp \[hpop, hgoto\] at hreduce
      | some s =>
          simp \[hpop, hgoto\] at hreduce
          subst next
          sorry

新しいタクティクをいくつか使っているので、順番にみていきましょう。

  unfold Interpreter.reduceStep at hreduce

`unfold`は定義を展開するためのタクティクです。 ここでは`hreduce`に含まれる`Interpreter.reduceStep`の定義を展開しています。 具体的には`self.reduceStep p`全体を、引数`self`と`p`を当てはめた関数の定義で置き換えます。

hreduce :
  (have rule := G.prod p;
    match self.pop rule.rhsRev with
    | none => Interpreter.StepResult.error
    | some afterPop =>
      match A.gotoTable afterPop.currentState rule.lhs with
      | none => Interpreter.StepResult.error
      | some s => Interpreter.StepResult.progress
          { stack := s :: afterPop.stack, input := afterPop.input }) =
    Interpreter.StepResult.progress next

さて、定義を展開してみたものの、`self.pop`の戻り値や`A.gotoTable`の検索結果がわからないので、どの`match`の分岐が選択されるのかわかりません。 そこで`match`の対象となっている式の値について場合分けを行い、それぞれの場合について`hreduce`を簡約していくことにしましょう。 先ほど確認したように、`hreduce`と矛盾する場合を取り除いていけば、最終的にはreduceに成功する場合だけが残るはずです。

まずは`self.pop`の戻り値について場合分けをします。

  cases hpop : self.pop (G.prod p).rhsRev with
  | none => sorry
  | some afterPop => sorry

`cases`は場合分けをするためのタクティクです。 ここではpopの戻り値が`none`の場合と`some afterPop`の場合に分けています。 なお`rule`は`reduceStep`の定義内でのみ有効なローカル変数なので、ここでは`rule`の代わりに`G.prod p`を直接書いています。 また`hpop`という名前を指定しておくことで、場合分けの結果をあとで利用できます。

具体的には`none`の場合には

hpop : self.pop (G.prod p).rhsRev = none

一方`some afterPop`の場合には

hpop : self.pop (G.prod p).rhsRev = some afterPop

という証明がそれぞれ得られます。

まずは`none`の場合をみてみましょう。 `pop`の戻り値が`none`の場合、`reduceStep`の戻り値は`Interpreter.StepResult.error`になるはずです。 ところが手元には以下の証明があります。

hreduce : self.reduceStep p = Interpreter.StepResult.progress next

明らかに矛盾していますね。 この矛盾を示してみましょう。

  | none => simp \[hpop\] at hreduce

`simp`は式を簡約するためのタクティクです。 ここでは`hpop`を使って`hreduce`を簡約しています。

`pop`の戻り値が`none`であることを使って`match`を簡約すると、以下の等式が現れます。 これは矛盾していますね。

hreduce :
  Interpreter.StepResult.error = Interpreter.StepResult.progress next

`simp`はこの矛盾も検出してくれます。 今回証明しようとしている定理は、与えられた前提がすべて成立する場合にSoundness不変条件が成立するというものです。 前提が矛盾しているということは、そもそもそのような場合は存在しないということなので、この場合の証明はこれで完了です。

続いて`some afterPop`の場合をみてみましょう。 `pop`には成功しましたが、まだ`gotoTable`の検索結果がわかりません。 そこで先ほどと同様に`gotoTable`の検索結果によって場合分けをします。

  | some afterPop =>
      cases hgoto : A.gotoTable afterPop.currentState (G.prod p).lhs with
      | none => sorry
      | some s => sorry

`gotoTable`の検索結果が`none`の場合、`reduceStep`の戻り値は`Interpreter.StepResult.error`になるので、先ほどと同様に`hreduce`と矛盾します。

  | none => simp \[hpop, hgoto\] at hreduce

先ほどと同様に`simp`によって証明が完了します。

残るは`some s`の場合だけです。 この時点で`cases`による2回の場合分けによって、以下の2つの証明が手元にあります。

hpop : self.pop (G.prod p).rhsRev = some afterPop
hgoto : A.gotoTable afterPop.currentState (G.prod p).lhs = some s

今度は2つの`match`がそれぞれどの分岐を選択するのかがわかっているので、`hreduce`を以下の等式まで簡約することができます。

hreduce :
  Interpreter.StepResult.progress
    { afterPop with stack := s :: afterPop.stack }
  = Interpreter.StepResult.progress next

等式の左右どちらも`Interpreter.StepResult.progress`なので、その引数は等しいことがわかります。

hreduce :
  { afterPop with stack := s :: afterPop.stack } = next

最後に以下のタクティクを使います。

  subst next

`subst`は等式の証明を使って、ゴールや手元にある前提に含まれる変数を置き換えるためのタクティクです。 指定した変数を置き換えるために利用できる等式の証明はLeanが自動的に探してくれます。 ここでは`hreduce`を使って`next`を`{ afterPop with stack := s :: afterPop.stack }`で置き換えています。

これによって当初のゴールであった

⊢ next.SoundnessInvariant input

は以下のようになります。

⊢ { afterPop with stack := s :: afterPop.stack }.SoundnessInvariant input

これで`next`、つまりreduce後のインタープリターの構成が明らかになりました。 また証明を進める過程で、popに成功したという証明`hpop`と`gotoTable`に対応するエントリーが存在するという証明`hgoto`も得られました。

reduce後のインタープリターについてSoundness不変条件が成立することはまだ証明できていないため、`some s`の場合の証明の末尾にはまだ`sorry`を残しておく必要があります。

#### reduce後のスタックと消費済み文字列の間の二項関係

現在のゴールをもう一度確認してみます。

⊢ { afterPop with stack := s :: afterPop.stack }.SoundnessInvariant input

ここでSoundness不変条件の定義を思い出してみましょう。

def Interpreter.SoundnessInvariant
    (self : Interpreter A) (input : List G.Terminal) : Prop :=
  ∃ w, self.stack ⇒ w ∧ input = w ++ self.input

この定義を現在のゴールに当てはめると、以下のようになります。

⊢ ∃ w, (s :: afterPop.stack) ⇒ w ∧ input = w ++ afterPop.input

ここからはshiftのときと同じ流れで証明をしていきましょう。 まず前提としてあたえられた`hinv : self.SoundnessInvariant input`を`obtain`で分解したのでした。

  obtain ⟨w, hstack, hw⟩ := hinv

これで以下の値と証明が得られます。

w : List G.Terminal
hstack : self.stack ⇒ w
hw : input = w ++ self.input

それぞれ

-   `w`はreduce前までに消費した文字列
-   `hstack`はreduce前のスタックと文字列`w`の間に二項関係が成立することの証明
-   `hw`は文字列`w`と残りの文字列を連結すると元々の入力文字列になることの証明

です。

reduceでは入力文字列を消費しないので、reduce後の消費済み文字列として`w`をそのまま使えそうです。 あとはこの`w`について、Soundness不変条件を構成する以下の2つの条件が成立することを証明すればよいことになります。

1つめは、reduce後のスタックと消費済み文字列の間の二項関係が成立するということです。

(s :: afterPop.stack) ⇒ w

2つめは、消費済み文字列と残りの文字列を連結すると元々の入力文字列になるということです。

input = w ++ afterPop.input

まずは1つめの証明から始めましょう。 shiftのときの証明を振り返り、`hincoming`、`hx`、`hnext`の順に証明していきましょう。

  have hincoming : A.incoming s = Symbol.T t :=
    h.1 self.currentState t s hshift

  have hx : A.incoming s →\* \[t\] := by
    rw \[hincoming\]
    exact Derives.terminal t

  have hnext : (s :: self.stack) ⇒ (w ++ \[t\]) :=
    StackDerives.cons self.stack s w \[t\] hstack hx

最初にみたreduceの具体例では

![ \\displaystyle incoming(s5) = term ](https://chart.apis.google.com/chart?cht=tx&chl=%20%5Cdisplaystyle%20incoming%28s5%29%20%3D%20term%20)

と

![ \\displaystyle term \\to^{\\ast} NUMBER\\ \\texttt{'\*'}\\ NUMBER ](https://chart.apis.google.com/chart?cht=tx&chl=%20%5Cdisplaystyle%20term%20%5Cto%5E%7B%5Cast%7D%20NUMBER%5C%20%5Ctexttt%7B%27%2A%27%7D%5C%20NUMBER%20)

を組み合わせることで

![ \\displaystyle incoming(s5) \\to^{\\ast} NUMBER\\ \\texttt{'\*'}\\ NUMBER ](https://chart.apis.google.com/chart?cht=tx&chl=%20%5Cdisplaystyle%20incoming%28s5%29%20%5Cto%5E%7B%5Cast%7D%20NUMBER%5C%20%5Ctexttt%7B%27%2A%27%7D%5C%20NUMBER%20)

を導きました。

まず1つめの等式を一般化してみましょう。 gotoによって遷移した先の状態`s`に対応するシンボルは、reduceに使用した生成規則の左辺の非終端記号です。 このことを`hincoming`として証明します。

  have hincoming : A.incoming s = Symbol.NT (G.prod p).lhs :=
    h.2 afterPop.currentState (G.prod p).lhs s hgoto

shiftのときには`h.1`を使いましたが、今回はgotoに関する整合性を利用するので`h.2`を使って`∧`の右側の命題についての証明を取り出します。

-   pop後の状態 `afterPop.currentState`
-   reduceに用いた生成規則の左辺 `(G.prod p).lhs`
-   goto先の状態 `s`
-   `A.gotoTable afterPop.currentState (G.prod p).lhs = some s`の証明 `hgoto`

という4つの引数を渡すことで、`A.incoming s = Symbol.NT (G.prod p).lhs`の証明が得られます。

続いて`hx`を構成してみましょう。 先ほどの具体例では

![ \\displaystyle incoming(s5) \\to^{\\ast} NUMBER\\ \\texttt{'\*'}\\ NUMBER ](https://chart.apis.google.com/chart?cht=tx&chl=%20%5Cdisplaystyle%20incoming%28s5%29%20%5Cto%5E%7B%5Cast%7D%20NUMBER%5C%20%5Ctexttt%7B%27%2A%27%7D%5C%20NUMBER%20)

が成り立つことを示しました。 これを一般化して、`A.incoming s`からある文字列`v`を導出できることを示したいのですが、`v`とはなんでしょうか。

  have hx : A.incoming s →\* v := by
    sorry

shiftのときには新たに消費した終端記号`t`が引数として渡されていたので、それを利用して文字列`[t]`を指定しました。 一方で今回は消費済み文字列`w`のうちの末尾の部分文字列を`v`として指定することになります。 生成規則の右辺に含まれるシンボルの数はわかっていますが、それぞれのシンボルから導出される文字列の長さは一定ではありません。 そのため現時点では`w`の末尾からどれだけの長さの文字列を取り出せばよいのかわかりません。

ひとまず`v`についても`sorry`を使って後回しにしておきましょう。

  let v : List G.Terminal := sorry

  have hx : A.incoming s →\* v := by
    sorry

これまで`sorry`は命題の証明を後回しにするために使ってきましたが、このように値の定義を後回しにするためにも使うことができます。

気を取り直して続く`hnext`を構成してみましょう。

shiftのときと同様に`StackDerives.cons`を使いたいので、ひとまずこれを適用するとどのような証明が必要になるのかを確認してみます。 ここで`apply`というタクティクを使ってみましょう。 `apply`を使うと、ある定理やコンストラクタを適用したときに、証明に何が足りないのかを確認できます。

  have hnext : (s :: afterPop.stack) ⇒ w := by
    apply StackDerives.cons

以下のようなコンパイルエラーが起きるので、なにがおかしいか確認します。

error: Tactic \`apply\` failed: could not unify the conclusion of \`@StackDerives.cons\`
  ?s :: ?stack ⇒ ?u ++ ?v
with the goal
  s :: afterPop.stack ⇒ w

`StackDerives.cons`の定義とあわせてみてみます。

  | cons (stack : List A.NonInitState) (s : A.NonInitState)
      (u v : List G.Terminal)
      (hs : StackDerives stack u) (hx : A.incoming s →\* v) :
      StackDerives (s :: stack) (u ++ v)

`(u ++ v)`を想定しているところに`w`を渡していることが原因のようです。

shiftのときの証明を振り返ってみましょう。

  have hnext : (s :: self.stack) ⇒ (w ++ \[t\]) :=
    StackDerives.cons self.stack s w \[t\] hstack hx

shiftのときにはshift前の消費済み文字列`w`に新たに消費した終端記号`t`を追加すればよかったので、自然に2つの文字列の連結という形で表現できていました。

一方、今回は消費済み文字列`w`をどのような2つの文字列の連結として表現すればよいのかわかりません。 ここで文字列`w`を`u`と`v`に分割するにあたって、3つの条件を満たしている必要があります。

1.  `u`と`v`を連結すると`w`になる (`w = u ++ v`)
2.  `afterPop.stack ⇒ u`の証明`hs`を構成できる
3.  `A.incoming s →* v`の証明`hx`を構成できる

3つめの条件は先ほど`sorry`を使って後回しにした`hx`そのものです。 ここにきて消費済み文字列`w`をうまく分割する方法をみつける必要があるという問題にぶちあたりました。

### 消費済み文字列の分割

困った時は具体例に戻るとよいので、最初に考えた

![ \\displaystyle term \\to term\\ \\texttt{'\*'}\\ factor ](https://chart.apis.google.com/chart?cht=tx&chl=%20%5Cdisplaystyle%20term%20%5Cto%20term%5C%20%5Ctexttt%7B%27%2A%27%7D%5C%20factor%20)

によるreduceの例を思い出してみます。

(a) reduce前

symbol     term   '\*'   factor   ← top
state      s5     s10   s13      ← top
consumed   1      \*     2

(b) pop後(空のスタック)

symbol     -     |
state      init  |

(c) reduce後

symbol     term    ← top
state      s5      ← top
consumed   1 \* 2

このときはpop後のスタックが空になっています。 空のスタックとの間に二項関係が成立する文字列は空文字列だけなので、![ u ](https://chart.apis.google.com/chart?cht=tx&chl=%20u%20)は空文字列になります。

またreduce後のスタックには状態5だけが積まれており、状態5に対応する非終端記号![ term ](https://chart.apis.google.com/chart?cht=tx&chl=%20term%20)から消費済み文字列の全体を導出できることを確認しました。

つまりこの例では以下のように消費済み文字列を分割していたことになります。

![ \\displaystyle \\begin{aligned} w &= NUMBER\\ \\texttt{'\*'}\\ NUMBER \\\\ u &= \\varepsilon \\\\ v &= NUMBER\\ \\texttt{'\*'}\\ NUMBER \\end{aligned} ](https://chart.apis.google.com/chart?cht=tx&chl=%20%5Cdisplaystyle%20%5Cbegin%7Baligned%7D%20w%20%26%3D%20NUMBER%5C%20%5Ctexttt%7B%27%2A%27%7D%5C%20NUMBER%20%5C%5C%20u%20%26%3D%20%5Cvarepsilon%20%5C%5C%20v%20%26%3D%20NUMBER%5C%20%5Ctexttt%7B%27%2A%27%7D%5C%20NUMBER%20%5Cend%7Baligned%7D%20)

分割といいつつ、片方が空文字列になってしまっていてあまり参考になりません。 そこでもう少し複雑な例を考えることにします。

要するに入力文字列を増やせばよいはずなので`1 + 2 * (3 + 4) NL`を例にして、先ほどと同じ生成規則

![ \\displaystyle term \\to term\\ \\texttt{'\*'}\\ factor ](https://chart.apis.google.com/chart?cht=tx&chl=%20%5Cdisplaystyle%20term%20%5Cto%20term%5C%20%5Ctexttt%7B%27%2A%27%7D%5C%20factor%20)

でreduceする前後の様子をみてみます。

(a) reduce前

symbol     expr   '+'   term   '\*'   factor    ← top
state      s4     s9    s12    s10   s13       ← top
consumed   1      +     2      \*     (3 + 4)

(b) pop後

symbol     expr   '+'   ← top
state      s4     s9    ← top

(c) reduce後

symbol     expr   '+'   term          ← top
state      s4     s9    s12           ← top
consumed   1      +     2 \* (3 + 4)

状態13に対応する非終端記号![ factor ](https://chart.apis.google.com/chart?cht=tx&chl=%20factor%20)からは`(3 + 4)`という長さ5の文字列が導出されていることに注意してください。 ここでreduce前のスタックを、popによって取り除かれる部分とスタックに残る部分に分けてみます。

symbol     expr   '+'  |  term   '\*'   factor
state      s4     s9   |  s12    s10   s13
                       |
consumed   1      +    |  2      \*     (3 + 4)

消費済み文字列についても同様に分割します。 以降の数式では見やすさのために終端記号![ NUMBER ](https://chart.apis.google.com/chart?cht=tx&chl=%20NUMBER%20)をそれぞれ具体的な数値で表記することにします。

![ \\displaystyle \\begin{aligned} w &= 1 + 2 \* (3 + 4) \\\\ u &= 1 + \\\\ v &= 2 \* (3 + 4) \\end{aligned} ](https://chart.apis.google.com/chart?cht=tx&chl=%20%5Cdisplaystyle%20%5Cbegin%7Baligned%7D%20w%20%26%3D%201%20%2B%202%20%2A%20%283%20%2B%204%29%20%5C%5C%20u%20%26%3D%201%20%2B%20%5C%5C%20v%20%26%3D%202%20%2A%20%283%20%2B%204%29%20%5Cend%7Baligned%7D%20)

今回popする状態の数は3つですが、それらに対応する文字列![ v ](https://chart.apis.google.com/chart?cht=tx&chl=%20v%20)の長さは7です。 困ったことに生成規則の右辺に含まれるシンボルの数だけでは消費済み文字列の分割位置を決定できないことがわかります。

さて、これら3つの文字列は果たして先ほどの3つの条件を満たすのでしょうか。

1つめの条件、`u`と`v`を連結すると`w`になる (`w = u ++ v`)は明らかに成り立ちます。

2つめの条件は`afterPop.stack ⇒ u`、つまり`hs`を構成できることでした。

ここでスタックと文字列の間の二項関係の定義を思い出してみましょう。

![ \\displaystyle \\frac{ s \\Rightarrow u \\qquad incoming(\\sigma) \\to^{\\ast} v }{ \\sigma :: s \\Rightarrow uv } ](https://chart.apis.google.com/chart?cht=tx&chl=%20%5Cdisplaystyle%20%5Cfrac%7B%20s%20%5CRightarrow%20u%20%5Cqquad%20incoming%28%5Csigma%29%20%5Cto%5E%7B%5Cast%7D%20v%20%7D%7B%20%5Csigma%20%3A%3A%20s%20%5CRightarrow%20uv%20%7D%20)

今回はこの定義を下から上にたどってみます。 reduce前にSoundness不変条件が成立していると仮定しているので

![ \\displaystyle \[s13, s10, s12, s9, s4\] \\Rightarrow 1 + 2 \* (3 + 4) ](https://chart.apis.google.com/chart?cht=tx&chl=%20%5Cdisplaystyle%20%5Bs13%2C%20s10%2C%20s12%2C%20s9%2C%20s4%5D%20%5CRightarrow%201%20%2B%202%20%2A%20%283%20%2B%204%29%20)

が成り立ちます。

まずスタックの先頭の状態13について分解すると、以下の2つが得られます。

![ \\displaystyle \\begin{aligned} \[s10, s12, s9, s4\] &\\Rightarrow 1 + 2 \* \\\\ incoming(s13)      &\\to^{\\ast} (3 + 4) \\end{aligned} ](https://chart.apis.google.com/chart?cht=tx&chl=%20%5Cdisplaystyle%20%5Cbegin%7Baligned%7D%20%5Bs10%2C%20s12%2C%20s9%2C%20s4%5D%20%26%5CRightarrow%201%20%2B%202%20%2A%20%5C%5C%20incoming%28s13%29%20%20%20%20%20%20%26%5Cto%5E%7B%5Cast%7D%20%283%20%2B%204%29%20%5Cend%7Baligned%7D%20)

続いて状態10について分解します。

![ \\displaystyle \\begin{aligned} \[s12, s9, s4\] &\\Rightarrow 1 + 2  \\\\ incoming(s10) &\\to^{\\ast} \\texttt{'\*'} \\end{aligned} ](https://chart.apis.google.com/chart?cht=tx&chl=%20%5Cdisplaystyle%20%5Cbegin%7Baligned%7D%20%5Bs12%2C%20s9%2C%20s4%5D%20%26%5CRightarrow%201%20%2B%202%20%20%5C%5C%20incoming%28s10%29%20%26%5Cto%5E%7B%5Cast%7D%20%5Ctexttt%7B%27%2A%27%7D%20%5Cend%7Baligned%7D%20)

最後に状態12について分解します。

![ \\displaystyle \\begin{aligned} \[s9, s4\]      &\\Rightarrow 1 + \\\\ incoming(s12) &\\to^{\\ast} 2 \\end{aligned} ](https://chart.apis.google.com/chart?cht=tx&chl=%20%5Cdisplaystyle%20%5Cbegin%7Baligned%7D%20%5Bs9%2C%20s4%5D%20%20%20%20%20%20%26%5CRightarrow%201%20%2B%20%5C%5C%20incoming%28s12%29%20%26%5Cto%5E%7B%5Cast%7D%202%20%5Cend%7Baligned%7D%20)

これでpop後のスタックと文字列![ u ](https://chart.apis.google.com/chart?cht=tx&chl=%20u%20)の間に二項関係が成立することが示せました。

最後に3つめの条件である`A.incoming s →* v`、つまり`hx`が成り立つことを確認してみましょう。

2つめの条件を示すなかで`incoming`に関する3つの導出関係を得ることができたので、それを利用します。

![ \\displaystyle \\begin{aligned} incoming(s12) &\\to^{\\ast} 2 \\\\ incoming(s10) &\\to^{\\ast} \\texttt{'\*'} \\\\ incoming(s13) &\\to^{\\ast} (3 + 4) \\end{aligned} ](https://chart.apis.google.com/chart?cht=tx&chl=%20%5Cdisplaystyle%20%5Cbegin%7Baligned%7D%20incoming%28s12%29%20%26%5Cto%5E%7B%5Cast%7D%202%20%5C%5C%20incoming%28s10%29%20%26%5Cto%5E%7B%5Cast%7D%20%5Ctexttt%7B%27%2A%27%7D%20%5C%5C%20incoming%28s13%29%20%26%5Cto%5E%7B%5Cast%7D%20%283%20%2B%204%29%20%5Cend%7Baligned%7D%20)

それぞれ`incoming`を対応するシンボルにおきかえてみます。

![ \\displaystyle \\begin{aligned} term &\\to^{\\ast} 2 \\\\ \\texttt{'\*'} &\\to^{\\ast} \\texttt{'\*'} \\\\ factor &\\to^{\\ast} (3 + 4) \\end{aligned} ](https://chart.apis.google.com/chart?cht=tx&chl=%20%5Cdisplaystyle%20%5Cbegin%7Baligned%7D%20term%20%26%5Cto%5E%7B%5Cast%7D%202%20%5C%5C%20%5Ctexttt%7B%27%2A%27%7D%20%26%5Cto%5E%7B%5Cast%7D%20%5Ctexttt%7B%27%2A%27%7D%20%5C%5C%20factor%20%26%5Cto%5E%7B%5Cast%7D%20%283%20%2B%204%29%20%5Cend%7Baligned%7D%20)

よって

![ \\displaystyle term\\ \\texttt{'\*'}\\ factor \\to^{\\ast} 2 \* (3 + 4) ](https://chart.apis.google.com/chart?cht=tx&chl=%20%5Cdisplaystyle%20term%5C%20%5Ctexttt%7B%27%2A%27%7D%5C%20factor%20%5Cto%5E%7B%5Cast%7D%202%20%2A%20%283%20%2B%204%29%20)

が成り立ちます。

今回使用した生成規則

![ \\displaystyle term \\to term\\ \\texttt{'\*'}\\ factor ](https://chart.apis.google.com/chart?cht=tx&chl=%20%5Cdisplaystyle%20term%20%5Cto%20term%5C%20%5Ctexttt%7B%27%2A%27%7D%5C%20factor%20)

と組み合わせると

![ \\displaystyle term \\to^{\\ast} 2 \* (3 + 4) ](https://chart.apis.google.com/chart?cht=tx&chl=%20%5Cdisplaystyle%20term%20%5Cto%5E%7B%5Cast%7D%202%20%2A%20%283%20%2B%204%29%20)

となります。 スタックをpopしたあとの状態は状態9で非終端記号![ term ](https://chart.apis.google.com/chart?cht=tx&chl=%20term%20)でgotoすると状態12に遷移します。 `incoming`の整合性から

![ \\displaystyle incoming(s12) = term ](https://chart.apis.google.com/chart?cht=tx&chl=%20%5Cdisplaystyle%20incoming%28s12%29%20%3D%20term%20)

が成り立つので

![ \\displaystyle incoming(s12) \\to^{\\ast} 2 \* (3 + 4) ](https://chart.apis.google.com/chart?cht=tx&chl=%20%5Cdisplaystyle%20incoming%28s12%29%20%5Cto%5E%7B%5Cast%7D%202%20%2A%20%283%20%2B%204%29%20)

も成り立ちます。 よって条件3もみたされていることがわかりました。

どうも消費済み文字列の分割点を決めるためにはpopしたそれぞれの状態に紐づく文字列が重要そうだとわかります。 今回の場合、状態![ s12 ](https://chart.apis.google.com/chart?cht=tx&chl=%20s12%20)、![ s10 ](https://chart.apis.google.com/chart?cht=tx&chl=%20s10%20)、![ s13 ](https://chart.apis.google.com/chart?cht=tx&chl=%20s13%20)をpopしたのでそれぞれの![ incoming ](https://chart.apis.google.com/chart?cht=tx&chl=%20incoming%20)である、![ term ](https://chart.apis.google.com/chart?cht=tx&chl=%20term%20)、![ \\texttt{'\*'} ](https://chart.apis.google.com/chart?cht=tx&chl=%20%5Ctexttt%7B%27%2A%27%7D%20)、![ factor ](https://chart.apis.google.com/chart?cht=tx&chl=%20factor%20)から文字列を導出すればよさそうです。

ここでひとつ注意が必要なのは![ incoming(s) ](https://chart.apis.google.com/chart?cht=tx&chl=%20incoming%28s%29%20)と![ \\to^{\\ast} ](https://chart.apis.google.com/chart?cht=tx&chl=%20%5Cto%5E%7B%5Cast%7D%20)だけでは正確にもとの文字列を復元することはできないということです。 たとえば状態13に対応する![ factor ](https://chart.apis.google.com/chart?cht=tx&chl=%20factor%20)からは以下の文字列をいずれも導出することができます。

![ \\displaystyle \\begin{aligned} factor &\\to^{\\ast} 3 \\\\ factor &\\to^{\\ast} (3 + 4) \\\\ factor &\\to^{\\ast} (1 + 2 \* 3) \\end{aligned} ](https://chart.apis.google.com/chart?cht=tx&chl=%20%5Cdisplaystyle%20%5Cbegin%7Baligned%7D%20factor%20%26%5Cto%5E%7B%5Cast%7D%203%20%5C%5C%20factor%20%26%5Cto%5E%7B%5Cast%7D%20%283%20%2B%204%29%20%5C%5C%20factor%20%26%5Cto%5E%7B%5Cast%7D%20%281%20%2B%202%20%2A%203%29%20%5Cend%7Baligned%7D%20)

今回の例で言えば、欲しいのは![ (3 + 4) ](https://chart.apis.google.com/chart?cht=tx&chl=%20%283%20%2B%204%29%20)です。 ではその情報はどこに保存されているのかというと、それは不変条件によって二項関係`⇒`が成立しているという事実の中なのです。 我々はここまでparserの初期状態からはじめて、あらゆる遷移によって不変条件が保存されることを証明しようとしてきました。 そしてこの不変条件こそが、そのときどきのスタックと消費済み文字列を繋いでいるのです。

### popに関する補題

さて具体例を確認したので、証明の世界に戻りましょう。

そもそも今何をしているかというと、reduceのときに消費済み文字列`w`をどのような2つの文字列に分解するとよいのかを知りたいのでした。 文字列`w`を`u`と`v`に分割するとして、3つの条件を満たしている必要があるのでした。

1.  `u`と`v`を連結すると`w`になる (`w = u ++ v`)
2.  `afterPop.stack ⇒ u`の証明`hs`を構成できる
3.  `A.incoming s →* v`の証明`hx`を構成できる

先ほどの例ではpopした状態の数だけスタックと文字列の間の二項関係`⇒`を分解することで、pop後のスタックに対応する文字列`u`を得ることができたのでした。 つまり消費済み文字列`w`のうち、先頭から`u`の長さのところで分割すればよいわけです。

ではここで、任意の生成規則によるreduceについても、このような都合のよい分割点が存在するという期待をこめて補題を考えてみます。

variable {afterPop : Interpreter A}

theorem Interpreter.pop\_invariant
    -- 前提はあとで考える
    : ∃ u v, w = u ++ v ∧ afterPop.stack ⇒ u ∧ A.incoming s →\* v :=
  sorry

もちろんこのままでは証明できないので、どのような前提が必要なのかを考えてみましょう。 まずは結論に登場する`afterPop`、`s`、`w`を引数として明示します。

\-variable {afterPop : Interpreter A}
\-
 theorem Interpreter.pop\_invariant
\+    (afterPop : Interpreter A)
\+    (s : A.NonInitState) (w : List G.Terminal)
     -- 前提はあとで考える
\-    : ∃ u v, w = u ++ v ∧ afterPop.stack ⇒ u ∧ A.incoming s →\* v :=
\+    : ∃ u v, w = u ++ v ∧ afterPop.stack ⇒ u ∧ A.incoming s →\* v := by
   sorry

あらためて手元に使えそうな材料がないか探してみると、2つの証明が見つかります。

hstack : self.stack ⇒ w
hpop : self.pop (G.prod p).rhsRev = some afterPop

それぞれ

-   `hstack`はreduce前のスタックと消費済み文字列`w`の間に二項関係が成立することの証明
-   `hpop`は生成規則の右辺に対応する状態をスタックからpopすることに成功したという証明

です。

先ほどの具体例で消費済み文字列を分割する際にも、この2つの事実を利用していたのでした。 とりあえずこれらを前提として追加してみましょう。 `hstack`と`hpop`の型に登場する`self`と`p`もあわせて引数に追加します。

 theorem Interpreter.pop\_invariant
\-    (afterPop : Interpreter A)
\+    (self afterPop : Interpreter A)
\+    (p : G.ProductionId)
     (s : A.NonInitState) (w : List G.Terminal)
\-    -- 前提はあとで考える
\-    : ∃ u v, w = u ++ v ∧ afterPop.stack ⇒ u ∧ A.incoming s →\* v := by
\+    (hstack : self.stack ⇒ w)
\+    (hpop : self.pop (G.prod p).rhsRev = some afterPop) :
\+    ∃ u v, w = u ++ v ∧ afterPop.stack ⇒ u ∧ A.incoming s →\* v := by
   sorry

よくみると少し気になるところがあります。

A.incoming s →\* v

結論に登場する状態`s`について、前提では何も言及されていません。

ということは、この補題は任意の状態`s`について成立することを主張していることになります。 本当にこの`s`に何の制約もなくて証明できるのでしょうか。

そもそも我々が考えているのはreduceによる遷移です。 ということは状態`s`に対応するシンボルは、reduceに使用した生成規則の左辺の非終端記号であるはずです。

A.incoming s = Symbol.NT (G.prod p).lhs

ここで大元の`reduceStep_invariant`の証明に戻ってみると、まさにこの命題の証明が手元にあります。

  have hincoming : A.incoming s = Symbol.NT (G.prod p).lhs :=
    h.2 afterPop.currentState (G.prod p).lhs s hgoto

それでは`hincoming`も前提に追加してみましょう。

 theorem Interpreter.pop\_invariant
     (self afterPop : Interpreter A)
     (p : G.ProductionId)
     (s : A.NonInitState) (w : List G.Terminal)
     (hstack : self.stack ⇒ w)
\-    (hpop : self.pop (G.prod p).rhsRev = some afterPop) :
\+    (hpop : self.pop (G.prod p).rhsRev = some afterPop)
\+    (hincoming : A.incoming s = Symbol.NT (G.prod p).lhs) :
     ∃ u v, w = u ++ v ∧ afterPop.stack ⇒ u ∧ A.incoming s →\* v := by
   sorry

これで無事に状態`s`についても制約が加わりました。

`hincoming`を追加した直後にいうのもあれですが、

\-- 前提
hincoming : A.incoming s = Symbol.NT (G.prod p).lhs

-- 結論の一部
A.incoming s →\* v

というように前提と結論の両方に`A.incoming s`が書かれています。 しかも前提では`A.incoming s`が何と等しいかをわざわざ教えてくれています。 ということは最初から結論の`A.incoming s`を`Symbol.NT (G.prod p).lhs`で置き換えてしまえばよいのではないでしょうか。

 theorem Interpreter.pop\_invariant
     (self afterPop : Interpreter A)
\-    (p : G.ProductionId)
\-    (s : A.NonInitState) (w : List G.Terminal)
\+    (p : G.ProductionId) (w : List G.Terminal)
     (hstack : self.stack ⇒ w)
\-    (hpop : self.pop (G.prod p).rhsRev = some afterPop)
\-    (hincoming : A.incoming s = Symbol.NT (G.prod p).lhs) :
\-    ∃ u v, w = u ++ v ∧ afterPop.stack ⇒ u ∧ A.incoming s →\* v := by
\+    (hpop : self.pop (G.prod p).rhsRev = some afterPop) :
\+    ∃ u v, w = u ++ v ∧ afterPop.stack ⇒ u ∧ Symbol.NT (G.prod p).lhs →\* v := by
   sorry

先ほど追加した`hincoming`だけでなく、状態`s`も引数から消すことができました。 そもそも不変条件を構成する二項関係`⇒`において、個々の状態について必要な情報は、その状態に対応するシンボルだけなのでした。 今回はそのシンボルが生成規則の左辺の非終端記号であることがわかっているので、状態`s`が登場する必要もなくなるわけです。

さて、同じように生成規則`p`についても考えてみましょう。 我々が必要としているのは生成規則のどのような情報なのでしょうか。

いまいちど具体例での操作を思い出してみましょう。 消費済み文字列を分割するために行ったのは、スタックと文字列の間の二項関係`⇒`をpopした状態の数だけ分解することでした。

はたしてこのとき生成規則の情報を使ったでしょうか。前節「[消費済み文字列の分割](#%E6%B6%88%E8%B2%BB%E6%B8%88%E3%81%BF%E6%96%87%E5%AD%97%E5%88%97%E3%81%AE%E5%88%86%E5%89%B2)」で、状態13、10、12の順にスタックを分解するという具体例を考えたとき、結果は次のとおりでした。

> まずスタックの先頭の状態13について分解すると、以下の2つが得られます。
> 
> ![ \\displaystyle \\begin{aligned} \[s10, s12, s9, s4\] &\\Rightarrow 1 + 2 \* \\\\ incoming(s13)      &\\to^{\\ast} (3 + 4) \\end{aligned} ](https://chart.apis.google.com/chart?cht=tx&chl=%20%5Cdisplaystyle%20%5Cbegin%7Baligned%7D%20%5Bs10%2C%20s12%2C%20s9%2C%20s4%5D%20%26%5CRightarrow%201%20%2B%202%20%2A%20%5C%5C%20incoming%28s13%29%20%20%20%20%20%20%26%5Cto%5E%7B%5Cast%7D%20%283%20%2B%204%29%20%5Cend%7Baligned%7D%20)
> 
> 続いて状態10について分解します。
> 
> ![ \\displaystyle \\begin{aligned} \[s12, s9, s4\] &\\Rightarrow 1 + 2  \\\\ incoming(s10) &\\to^{\\ast} \\texttt{'\*'} \\end{aligned} ](https://chart.apis.google.com/chart?cht=tx&chl=%20%5Cdisplaystyle%20%5Cbegin%7Baligned%7D%20%5Bs12%2C%20s9%2C%20s4%5D%20%26%5CRightarrow%201%20%2B%202%20%20%5C%5C%20incoming%28s10%29%20%26%5Cto%5E%7B%5Cast%7D%20%5Ctexttt%7B%27%2A%27%7D%20%5Cend%7Baligned%7D%20)
> 
> 最後に状態12について分解します。
> 
> ![ \\displaystyle \\begin{aligned} \[s9, s4\]      &\\Rightarrow 1 + \\\\ incoming(s12) &\\to^{\\ast} 2 \\end{aligned} ](https://chart.apis.google.com/chart?cht=tx&chl=%20%5Cdisplaystyle%20%5Cbegin%7Baligned%7D%20%5Bs9%2C%20s4%5D%20%20%20%20%20%20%26%5CRightarrow%201%20%2B%20%5C%5C%20incoming%28s12%29%20%26%5Cto%5E%7B%5Cast%7D%202%20%5Cend%7Baligned%7D%20)
> 
> これでpop後のスタックと文字列![ u ](https://chart.apis.google.com/chart?cht=tx&chl=%20u%20)の間に二項関係が成立することが示せました。
> 
> （略）
> 
> それぞれ`incoming`を対応するシンボルにおきかえてみます。
> 
> ![ \\displaystyle \\begin{aligned} term &\\to^{\\ast} 2 \\\\ \\texttt{'\*'} &\\to^{\\ast} \\texttt{'\*'} \\\\ factor &\\to^{\\ast} (3 + 4) \\end{aligned} ](https://chart.apis.google.com/chart?cht=tx&chl=%20%5Cdisplaystyle%20%5Cbegin%7Baligned%7D%20term%20%26%5Cto%5E%7B%5Cast%7D%202%20%5C%5C%20%5Ctexttt%7B%27%2A%27%7D%20%26%5Cto%5E%7B%5Cast%7D%20%5Ctexttt%7B%27%2A%27%7D%20%5C%5C%20factor%20%26%5Cto%5E%7B%5Cast%7D%20%283%20%2B%204%29%20%5Cend%7Baligned%7D%20)

……そういえばこの時点ですでにスタックに対応する文字列`u`が`1 +`であることが確定して、消費済み文字列の分割はできていますね。

おぼろげながらreduceに使用する生成規則も使った記憶があります。

> ![ \\displaystyle term\\ \\texttt{'\*'}\\ factor \\to^{\\ast} 2 \* (3 + 4) ](https://chart.apis.google.com/chart?cht=tx&chl=%20%5Cdisplaystyle%20term%5C%20%5Ctexttt%7B%27%2A%27%7D%5C%20factor%20%5Cto%5E%7B%5Cast%7D%202%20%2A%20%283%20%2B%204%29%20)
> 
> が成り立ちます。
> 
> 今回使用した生成規則
> 
> ![ \\displaystyle term \\to term\\ \\texttt{'\*'}\\ factor ](https://chart.apis.google.com/chart?cht=tx&chl=%20%5Cdisplaystyle%20term%20%5Cto%20term%5C%20%5Ctexttt%7B%27%2A%27%7D%5C%20factor%20)
> 
> と組み合わせると
> 
> ![ \\displaystyle term \\to^{\\ast} 2 \* (3 + 4) ](https://chart.apis.google.com/chart?cht=tx&chl=%20%5Cdisplaystyle%20term%20%5Cto%5E%7B%5Cast%7D%202%20%2A%20%283%20%2B%204%29%20)
> 
> となります。

生成規則を使ったのは消費済み文字列を分割したあとに、生成規則の右辺からの導出関係を左辺の非終端記号からの導出関係に変換するときでした。 ということは、この部分の証明を補題の外側で行うことにすれば、popに関する補題には生成規則の左辺の情報は必要ないのではないでしょうか。

実際にやってみましょう。 補題の結論で`p`を使用しているのは以下の部分です。

Symbol.NT (G.prod p).lhs →\* v

非終端記号に関する`→*`の証明を構成するためには`Derives.nonterminal`を使うのでした。 ここで一度`Interpreter.reduceStep_invariant`の証明に戻ってみましょう。

`hx`を証明しようとして文字列の分割ができなくて行き詰まっていました。

  have hincoming : A.incoming s = Symbol.NT (G.prod p).lhs :=
    h.2 afterPop.currentState (G.prod p).lhs s hgoto

  let v : List G.Terminal := sorry

  have hx : A.incoming s →\* v := by
    sorry

ここで`Interpreter.shift_invariant`の時の証明を思いだすと、`Derives.terminal`を使って`hx`を構成しています。

  have hx : A.incoming s →\* \[t\] := by
    rw \[hincoming\]
    exact Derives.terminal t

reduceの場合も`reduceStep_invariant`のなかで`Derives.nonterminal`を使って`hx`を構成することにします。 その際に必要な文字列`v`と証明`hv`を、いま考えている補題`pop_invariant`から得ることにしましょう。

  obtain ⟨u, v, hsplit, hu, hv⟩ :=
    Interpreter.pop\_invariant self afterPop p w hstack hpop

  have hx : A.incoming s →\* v := by
    rw \[hincoming\]
    exact Derives.nonterminal p v hv

さて、このように書くためには`hv`はどのような命題の証明であればよいでしょうか。 `Derives.nonterminal`の定義を確認してみます。

  | nonterminal (p : G.ProductionId) (w : List G.Terminal)
      (h : DerivesList (G.prod p).rhsRev.reverse w) :
      Derives (Symbol.NT (G.prod p).lhs) w

引数`h`の型からわかるように、`hv`は生成規則の右辺から文字列`v`を導出できることの証明であればよさそうです。

hv : (G.prod p).rhsRev.reverse →\* v

ということは`pop_invariant`の結論もそれにあわせて変更すればよいわけです。

 theorem Interpreter.pop\_invariant
     (self afterPop : Interpreter A)
     (p : G.ProductionId) (w : List G.Terminal)
     (hstack : self.stack ⇒ w)
     (hpop : self.pop (G.prod p).rhsRev = some afterPop) :
\-    ∃ u v, w = u ++ v ∧ afterPop.stack ⇒ u ∧ Symbol.NT (G.prod p).lhs →\* v := by
\+    ∃ u v, w = u ++ v ∧ afterPop.stack ⇒ u ∧ (G.prod p).rhsRev.reverse →\* v := by
   sorry

これで生成規則の左辺の情報は不要になりました。 あらためて補題のなかで`p`を使っている部分をみてみると、前提と結論の両方に`(G.prod p).rhsRev`が含まれています。

\-- 前提
hpop : self.pop (G.prod p).rhsRev = some afterPop

-- 結論の一部
(G.prod p).rhsRev.reverse →\* v

本当に生成規則の右辺である必要があるのでしょうか。 `pop`の引数の型をみるとシンボル列であればよく、それが何らかの生成規則の右辺であることは要求していません。

def pop (self : Interpreter A) (symbols : List G.Sym) : Option (Interpreter A) :=

そうであれば任意のシンボル列について成立する補題に一般化してしまいましょう。

 theorem Interpreter.pop\_invariant
     (self afterPop : Interpreter A)
\-    (p : G.ProductionId) (w : List G.Terminal)
\+    (symbols : List G.Sym) (w : List G.Terminal)
     (hstack : self.stack ⇒ w)
\-    (hpop : self.pop (G.prod p).rhsRev = some afterPop) :
\-    ∃ u v, w = u ++ v ∧ afterPop.stack ⇒ u ∧ (G.prod p).rhsRev.reverse →\* v := by
\+    (hpop : self.pop symbols = some afterPop) :
\+    ∃ u v, w = u ++ v ∧ afterPop.stack ⇒ u ∧ symbols.reverse →\* v := by
   sorry

あわせて呼び出し元も変更しておきます。

   obtain ⟨u, v, hsplit, hu, hv⟩ :=
\-    Interpreter.pop\_invariant self afterPop p w hstack hpop
\+    Interpreter.pop\_invariant self afterPop (G.prod p).rhsRev w hstack hpop

とうとう補題から生成規則まで消えてしまいました。

当初はreduceのときに消費済み文字列をどのように分割すればよいのかを知りたくて考えはじめた補題でしたが、気がつけば`pop`という操作そのものについて成立する性質を証明しようとしています。

こうして補題の前提や結論を見直していると、普段プログラミングをしているときに関数の責務や引数について考えているのとあまり変わらない気がしてきます。 そういえばLeanでは前提の証明を引数として受け取り、結論の証明を返す関数として定理を捉えることができるのでした[12](#fn:12)。

そう考えると、普段のプログラミングでリファクタリングに夢中になっていた状態に相当するような気もしてきました。本来やりたかったのは文字列の分割だったはずです。 いや、文字列の分割も途中の話で、そもそもはreduce後のSoundness不変条件を証明したいのでした。 そしてそのためにはもう一つ忘れてはいけないことがあります。 次の等式を証明する必要があるのでした。

input = w ++ afterPop.input

さて`reduceStep_invariant`ではすでに以下の証明をもっています。

hw : input = w ++ self.input

よって以下の等式もあわせて証明しておくと便利そうです。

afterPop.input = self.input

これは`pop`の前後で`Interpreter`の保持している残りの文字列が変化していないという主張です。

 theorem Interpreter.pop\_invariant
     (self afterPop : Interpreter A)
     (symbols : List G.Sym) (w : List G.Terminal)
     (hstack : self.stack ⇒ w)
     (hpop : self.pop symbols = some afterPop) :
\+    afterPop.input = self.input ∧
     ∃ u v, w = u ++ v ∧ afterPop.stack ⇒ u ∧ symbols.reverse →\* v := by
   sorry

呼び出し元でも追加した等式の証明を`hrest`として受け取っておきます。

\-  obtain ⟨u, v, hsplit, hu, hv⟩ :=
\+  obtain ⟨hrest, u, v, hsplit, hu, hv⟩ :=
     Interpreter.pop\_invariant self afterPop (G.prod p).rhsRev w hstack hpop

この補題もだいぶ引数が多くなってきました。 実際に呼び出すときを考えると流石に長いなと思います。

Interpreter.pop\_invariant self afterPop (G.prod p).rhsRev w hstack hpop

ここで最後の2つの引数である`hstack`と`hpop`の型を確認してみます。

hstack : self.stack ⇒ w
hpop : self.pop symbols = some afterPop

4つの引数`self`、`afterPop`、`symbols`、`w`が登場しています。 ということは、これら2つの証明を引数として渡せば、最初の4つの引数が何であるかはLeanが推論できそうです。 そこで最初の4つの引数を暗黙引数に変更しておきます。

 theorem Interpreter.pop\_invariant
\-    (self afterPop : Interpreter A)
\-    (symbols : List G.Sym) (w : List G.Terminal)
\+    {self afterPop : Interpreter A}
\+    {symbols : List G.Sym} {w : List G.Terminal}
     (hstack : self.stack ⇒ w)
     (hpop : self.pop symbols = some afterPop) :
     afterPop.input = self.input ∧
     ∃ u v, w = u ++ v ∧ afterPop.stack ⇒ u ∧ symbols.reverse →\* v := by
   sorry

呼び出し側のコードもだいぶスッキリしました。

   obtain ⟨hrest, u, v, hsplit, hu, hv⟩ :=
\-    Interpreter.pop\_invariant self afterPop (G.prod p).rhsRev w hstack hpop
\+    Interpreter.pop\_invariant hstack hpop

長い長い寄り道をした気もしますが、最終的に証明したい補題もようやく確定しました。

theorem Interpreter.pop\_invariant
    {self afterPop : Interpreter A}
    {symbols : List G.Sym} {w : List G.Terminal}
    (hstack : self.stack ⇒ w)
    (hpop : self.pop symbols = some afterPop) :
    afterPop.input = self.input ∧
    ∃ u v, w = u ++ v ∧ afterPop.stack ⇒ u ∧ symbols.reverse →\* v := by
  sorry

それではいよいよこの補題を証明してみましょう。

ここからが本番ですよ。

#### popに関する補題の証明方針

さてどこから手をつけたら良いものでしょうか。 筆者はLeanを使って何かを証明するのがはじめてという完全初心者なのですが、ここまでの体験から大切そうなことが2つほど思い浮かびます。

一つは与えられた証明をゴニョゴニョと操作してみるということです。 これまで示してきた補題でも`h.1`や`h.2`で`∧`から証明を取り出したり、`obtain`で不変条件の証明から消費済み文字列や二項関係の証明を取り出したりしていました。 今回でいえば`hstack`と`hpop`をいじってみるのがいいかもしれません。

もう一つは困ったら具体例に戻るということです。 今回のreduceの例では、複数回のpopを行い、それに合わせて二項関係を分解していました。 `hpop`と`hstack`についても同様の操作をしてみるのがいいかもしれません。

hstack : self.stack ⇒ w
hpop : self.pop symbols = some afterPop

まずは`hpop`をいじってみたいところです。 以前`hreduce`で`reduceStep`を展開したように、`pop`の定義を展開してみたいところです。 `pop`の実装を確認してみます。

def pop (self : Interpreter A) (symbols : List G.Sym) : Option (Interpreter A) :=
  match symbols with
  | \[\] => some self
  | x :: xs =>
      match self.stack with
      | \[\] => none
      | s :: rest =>
          if A.incoming s = x then
            pop { self with stack := rest } xs
          else
            none

`pop`はシンボル列`symbols`の先頭から1つずつシンボルを取り出して、それに対応する状態をスタックから1つずつ取り除いています。 ということは`hpop`の中の`symbols`を1つずつ減らしながら、それに合わせて`hstack`という二項関係の証明を1つずつほどいていけばよさそうです。

`pop`の定義を展開しても`symbols`がどのような値であるかわからないことには最初の`match`から先に簡約が進みません。 `symbols`について場合分けをしてから`hpop`の中の`pop`の定義を展開することにしましょう。

`symbols`についての場合分けをします。

 theorem Interpreter.pop\_invariant
     {self afterPop : Interpreter A}
     {symbols : List G.Sym} {w : List G.Terminal}
     (hstack : self.stack ⇒ w)
     (hpop : self.pop symbols = some afterPop) :
     afterPop.input = self.input ∧
     ∃ u v, w = u ++ v ∧ afterPop.stack ⇒ u ∧ symbols.reverse →\* v := by
\-  sorry
\+  cases symbols with
\+  | nil =>
\+      sorry
\+  | cons x xs =>
\+      sorry

まずは`symbols`が`nil`の場合からみていきましょう。

   cases symbols with
   | nil =>
\+      simp \[Interpreter.pop\] at hpop
       sorry
   | cons x xs =>
       sorry

`symbols`が空のリストの場合には`pop`は`some self`を返すので

hpop : self.pop \[\] = some afterPop

は以下のようになります。

hpop : self = afterPop

ということで`afterPop`を`self`で置き換えてしまいましょう。

   cases symbols with
   | nil =>
       simp \[Interpreter.pop\] at hpop
\+      subst afterPop
       sorry
   | cons x xs =>
       sorry

この時点で証明したい命題は以下のようになっています。

self.input = self.input ∧
∃ u v, w = u ++ v ∧ self.stack ⇒ u ∧ \[\].reverse →\* v

さて消費済み文字列`w`をどのように分割するとよいでしょうか。

今回はスタックから状態を1つも取り除いていません。 ということは消費済み文字列`w`をまるごと`u`に割り当ててしまえばよさそうです。 当然`v`は空文字列になります。

u = w
v = \[\]

証明したい命題にあてはめてみましょう。

self.input = self.input
w = w ++ \[\]
self.stack ⇒ w
\[\].reverse →\* \[\]

1つめは`rfl`で証明できます。

2つめはリストの末尾に空のリストを連結しても、もとのリストと等しいということですが、これはLeanになにかある気がします。 探してみると定理`List.append_nil`が使えそうです。

3つめはまさに引数の`hstack`です。

4つめは空のリストを逆順にしても空のリストなので`[] →* []`を示せばよく、これには`DerivesList.nil`が使えます。

では証明を書いてみましょう。

   cases symbols with
   | nil =>
       simp \[Interpreter.pop\] at hpop
       subst afterPop
\-      sorry
\+      have hsplit : w = w ++ \[\] := by
\+        rw \[List.append\_nil\]
\+      exact ⟨rfl, w, \[\], hsplit, hstack, DerivesList.nil⟩
   | cons x xs =>
       sorry

`nil`の場合の証明はこれで終了です。

次は`symbols`が`cons`の場合です。 先ほど考えたように`hpop`の中の`symbols`からシンボルを1つ減らし、それに合わせて`hstack`を1つほどいてみましょう。

`symbols`が`x :: xs`であることがわかっても、まだ`pop`の中には`self.stack`についての`match`と`A.incoming s = x`についての`if`が残っています。

def pop (self : Interpreter A) (symbols : List G.Sym) : Option (Interpreter A) :=
  match symbols with                -- ここは x :: xs であることがわかっている
  | \[\] => some self
  | x :: xs =>
      match self.stack with         -- (1) ここと
      | \[\] => none
      | s :: rest =>
          if A.incoming s = x then  -- (2) ここに分岐が残っている
            pop { self with stack := rest } xs
          else
            none

それぞれの分岐について場合分けをしてみます。

   | cons x xs =>
\-      sorry
\+      cases htop : self.stack with               -- (1)
\+      | nil => sorry
\+      | cons s rest =>
\+          by\_cases hincoming : A.incoming s = x  -- (2)
\+          · sorry
\+          · sorry

(1)の`self.stack`は`List`なのでいままで通り`cases`を使います。

(2)の`if A.incoming s = x`については`by_cases`という新しいタクティクを使います。 今回は`A.incoming s = x`が成立する場合と成立しない場合に分けています。 1つめの`·`が成立する場合、2つめの`·`が成立しない場合の証明に対応しています。

スタックが空の場合と`A.incoming s = x`が成立しない場合には`pop`は`none`を返すので、`hpop`と矛盾します。

   | cons x xs =>
       cases htop : self.stack with               -- (1)
\-      | nil => sorry
\+      | nil => simp \[Interpreter.pop, htop\] at hpop
       | cons s rest =>
           by\_cases hincoming : A.incoming s = x  -- (2)
           · sorry
\-          · sorry
\+          · simp \[Interpreter.pop, htop, hincoming\] at hpop

残るはスタックが`s :: rest`で`A.incoming s = x`が成立する場合です。 ここでも`hpop`の中の`pop`の定義を展開して簡約を進めてみましょう。

   by\_cases hincoming : A.incoming s = x  -- (2)
\-  · sorry
\+  · simp \[Interpreter.pop, htop, hincoming\] at hpop
\+    sorry
   · simp \[Interpreter.pop, htop, hincoming\] at hpop

もともと以下の命題の証明だった`hpop`が

hpop : self.pop (x :: xs) = some afterPop

以下の命題の証明に変化します。

hpop : { stack := rest, input := self.input }.pop xs = some afterPop

無事にシンボル列`x :: xs`からシンボルを1つ減らすことができました。 それに伴ってスタックも`s :: rest`から`rest`へと状態が1つ取り除かれていますね。

では続いて`hstack`を1つほどいてみましょう。

   · simp \[Interpreter.pop, htop, hincoming\] at hpop
\-    sorry
\+    rw \[htop\] at hstack
\+    cases hstack with
\+    | cons \_ \_ w' v'' hs hx =>
\+        sorry

まず`htop`を使って`hstack`を書き換えることで以下が得られます。

\-- Before
hstack : self.stack ⇒ w

-- After
hstack : (s :: rest) ⇒ w

スタックが空ではないので、この証明を構成するために使われたコンストラクタは`StackDerives.cons`のはずです。

  | cons (stack : List A.NonInitState) (s : A.NonInitState)
      (u v : List G.Terminal)
      (hs : StackDerives stack u) (hx : A.incoming s →\* v) :
      StackDerives (s :: stack) (u ++ v)

`cases`を使ってこの証明を分解することで、`StackDerives.cons`に渡された以下の2つの証明を取り出すことができます。 これはLeanにもわかるので、`cases`による場合分けも`cons`の場合だけを書けばよいです。

hs : rest ⇒ w'
hx : A.incoming s →\* v''

`hincoming`を使って`hx`を書き換えておきます。

   cases hstack with
   | cons \_ \_ w' v'' hs hx =>
\+      rw \[hincoming\] at hx
       sorry

hx : x →\* v''

先ほどの具体例でいえば状態13をpopして

![ \\displaystyle \\begin{aligned} \[s10, s12, s9, s4\] &\\Rightarrow 1 + 2 \\ast \\\\ factor &\\to^{\\ast} (3 + 4) \\end{aligned} ](https://chart.apis.google.com/chart?cht=tx&chl=%20%5Cdisplaystyle%20%5Cbegin%7Baligned%7D%20%5Bs10%2C%20s12%2C%20s9%2C%20s4%5D%20%26%5CRightarrow%201%20%2B%202%20%5Cast%20%5C%5C%20factor%20%26%5Cto%5E%7B%5Cast%7D%20%283%20%2B%204%29%20%5Cend%7Baligned%7D%20)

を得たところに相当します。 さてこれで`symbols`からシンボルを1つ減らし、それに合わせて`hstack`を1つほどくことができました。 あとはこれを`symbols`が空になるまで繰り返せばよいわけです。

……

どうやって？

この証明において`symbols`は`List`であり、その長さはとくに明示されていません。 長さが明示されていれば、それが仮に100だとしても100回いまの作業を繰り返すことで`symbols`を空にすることができます。 しかし任意長となるとちょっと話が違います。

少し冷静になって、ここであらためて手元にある証明のうち以下の2つに注目してみます。

hs : rest ⇒ w'
hpop : { stack := rest, input := self.input }.pop xs = some afterPop

ところで今回証明しようとしている補題の前提は以下のとおりでした。

hstack : self.stack ⇒ w
hpop : self.pop symbols = some afterPop

以下のように引数を置き換えると、いま手元にある2つの証明をそのまま渡すことができそうです。

引数

置き換え後

`self`

`{ stack := rest, input := self.input }`

`afterPop`

`afterPop`

`symbols`

`xs`

`w`

`w'`

もしここで`Interpreter.pop_invariant`が使えれば、残りのシンボル列`xs`についても都合のよい消費済み文字列の分割が得られるわけです。 しかし我々はいままさに`Interpreter.pop_invariant`を証明しているところです。 証明をするために証明したい補題そのものを使ってもよいのでしょうか。

……

長かった冒険もここでおしまいのようです。

……

いや、そんなことはありません。

任意の長さのリストについて、補題が成立することを証明するための道具があります。 そうです、帰納法です。

#### 帰納法

なじみのある帰納法ということで、数学的帰納法を思い出してみましょう。 数学的帰納法は自然数![ n ](https://chart.apis.google.com/chart?cht=tx&chl=%20n%20)に関する命題がすべての![ n ](https://chart.apis.google.com/chart?cht=tx&chl=%20n%20)で成り立つことを示すための証明方法で

1.  初期条件(ここでは![ n = 0 ](https://chart.apis.google.com/chart?cht=tx&chl=%20n%20%3D%200%20)とします[13](#fn:13))で成り立つことを示す(基底部と呼んだりします)
2.  ![ n = k ](https://chart.apis.google.com/chart?cht=tx&chl=%20n%20%3D%20k%20)で成り立つと仮定したときに、![ n = k + 1 ](https://chart.apis.google.com/chart?cht=tx&chl=%20n%20%3D%20k%20%2B%201%20)でも成り立つことを示す(帰納部と呼んだりします)

の2つを示すことでもとの命題を証明するという証明方法です。

先ほどの証明ではシンボル列`x :: xs`やスタック`s :: rest`について考えるなかで、それよりも1つ要素の少ない`xs`や`rest`に対して、証明しようとしている補題が成り立つことを利用したいと思ったのでした。 この構造はまさしく数学的帰納法の帰納部の構造と同じです。

自然数だけでなくリストについても数学的帰納法と同様に以下の2つを示すことで、任意の長さのリストに対して証明を与えることが可能です。

1.  `[]`のときに成り立つことを示す
2.  `xs`について成り立つと仮定したときに、任意の要素`x`について`x :: xs`でも成り立つことを示す

このようにデータ構造の定義に沿って行う帰納法を構造的帰納法(structural induction)といいます[14](#fn:14)。

このうち1つめの`[]`のケースについてはもう証明がすんでいます。

  cases symbols with
  | nil =>
      simp \[Interpreter.pop\] at hpop
      subst afterPop
      have hsplit : w = w ++ \[\] := by
        rw \[List.append\_nil\]
      exact ⟨rfl, w, \[\], hsplit, hstack, DerivesList.nil⟩

では2つめのケースについて証明していきましょう。 Leanには`induction`というそのままの名前のタクティクが用意されています。

\-  cases symbols with
\+  induction symbols with
   | nil =>
       simp \[Interpreter.pop\] at hpop
       subst afterPop
       have hsplit : w = w ++ \[\] := by
         rw \[List.append\_nil\]
       exact ⟨rfl, w, \[\], hsplit, hstack, DerivesList.nil⟩
\-  | cons x xs =>
\+  | cons x xs ih =>

`cases`を`induction`に変更し、`cons`では帰納法の仮定に`ih`という名前を付けます。 `ih`とはinduction hypothesisの略で、帰納法の仮定のことです。 数学的帰納法でいうところの「![ n = k ](https://chart.apis.google.com/chart?cht=tx&chl=%20n%20%3D%20k%20)のとき何々が成り立つと仮定すると」にあたります。 今回の証明でいえば、`xs`のときに補題が成り立つという仮定で、まさしく必要としていたものです。

`ih`というのはシンボル列が`x :: xs`から`xs`になった、いわば一つ前の世界で`Interpreter.pop_invariant`が成り立っているという命題です。 なので`hs`と`hpop`を渡すことで

afterPop.input = self.input ∧
∃ u v, w' = u ++ v ∧ afterPop.stack ⇒ u ∧ xs.reverse →\* v

を得ることができるはずです。 先ほど行き詰まった部分でさっそく使ってみましょう。

   cases hstack with
   | cons \_ \_ w' v'' hs hx =>
       rw \[hincoming\] at hx
\+      obtain ⟨hrest, u, v', hsplit, hu, hv⟩ :=
\+        ih hs hpop
       sorry

なにやらコンパイルエラーが発生しています。

Soundness/Invariant.lean:128:60: error: Application type mismatch: The argument
  hs
has type
  rest ⇒ w'
but is expected to have type
  self.pop xs = some afterPop
in the application
  ih hs

`ih`の第1引数には`rest ⇒ w'`の証明ではなく`self.pop xs = some afterPop`の証明を渡すことが期待されているようです。 ここで`ih`の型を確認してみましょう。

ih :
  self.pop xs = some afterPop →
  afterPop.input = self.input ∧
  ∃ u v, w' ++ v'' = u ++ v ∧ afterPop.stack ⇒ u ∧ xs.reverse →\* v

`ih`は`self.pop xs = some afterPop`の証明を1つだけ引数として受け取り、`afterPop.input = self.input ∧ ∃ u v, ...`の証明を返す関数です。 `pop_invariant`は`hstack`と`hpop`の2引数を取るので、そもそも引数の数からして違います。 `(hstack : self.stack ⇒ w)`はどこにいってしまったのでしょうか。 また`ih`の`hpop`に相当する引数の型も、現在手元にある`hpop`の型と一致していません。

\-- ihが要求している引数の型
self.pop xs = some afterPop

-- 現在のhpopの型
{ stack := rest, input := self.input }.pop xs = some afterPop

`pop`の対象となっているシンボル列はどちらも`xs`で一致していますが、`pop`を行うインタープリターが異なります。

さらに`ih`の戻り値のうち消費済み文字列の分割に関する部分も比較してみます。

\-- 実際に得られる分割
w' ++ v'' = u ++ v

-- 期待していた分割
w' = u ++ v

`w' ++ v''`では`hstack`をほどく前の消費済み文字列`w`になってしまいます。 混乱してきたので一度表にまとめます。

現在の`ih`

期待していた`ih`

一致

`hstack`に相当する引数の型

なし

`rest ⇒ w'`

×

`hpop`に相当する引数の型

`self.pop xs = some afterPop`

`{ stack := rest, input := self.input }.pop xs = some afterPop`

×

残りの文字列

`afterPop.input = self.input`

`afterPop.input = self.input`

○

消費済み文字列の分割

`w' ++ v'' = u ++ v`

`w' = u ++ v`

×

スタックと文字列の間の二項関係

`afterPop.stack ⇒ u`

`afterPop.stack ⇒ u`

○

シンボル列からの導出

`xs.reverse →* v`

`xs.reverse →* v`

○

期待していた帰納法の仮定と実際にLeanが用意した帰納法の仮定には何か行き違いがあるようです。 なんにせよこちらの意図がうまく伝わっていない気がします。

今回帰納法の対象としているのは`symbols`です。

  induction symbols with

ためしに`Interpreter.pop_invariant`の前提と結論に登場する`symbols`だけを`xs`に置き換えてみましょう。

   (hstack : self.stack ⇒ w)
\-  (hpop : self.pop symbols = some afterPop) :
\+  (hpop : self.pop xs = some afterPop) :
   afterPop.input = self.input ∧
\-  ∃ u v, w = u ++ v ∧ afterPop.stack ⇒ u ∧ symbols.reverse →\* v
\+  ∃ u v, w = u ++ v ∧ afterPop.stack ⇒ u ∧ xs.reverse →\* v

変更がでるのは`hpop`の型と、結論部分にあるシンボル列からの導出の2箇所です。 どちらも先ほどの表の「現在の`ih`」と一致しています。

一方で`hstack`の型には`symbols`が登場しないので何も変化がありません。

hstack : self.stack ⇒ w

ということは`symbols`が`x :: xs`であろうと`xs`であろうと、すでに手元にある`hstack`をそのまま使うことができます。 なのでわざわざ`ih`の引数として受け取る必要がないと判断されるわけです。

消費済み文字列`w`についても同様に何ら変更をしていないので、引き続き`w`が使われています。 `cases hstack`によって`w' ++ v''`に書き換わっていますが、これは`w`と変わりありません。

というわけでこちらの指示を正しく汲み取った結果、いまの`ih`の型が決まっています。 悪いのはいつだって人間……

#### 帰納法の仮定の一般化

さて本来我々がやりたかったのは`symbols`からシンボルを1つ減らすことだけではありません。 スタックからも状態を1つ取り除きたいですし、それに合わせてスタックに対応する文字列も変更したいのです。

先ほどの表のうち期待とのズレがあるものを抜き出すとこうなります。

現在の`ih`

期待していた`ih`

`hstack`に相当する引数の型

なし

`rest ⇒ w'`

`hpop`に相当する引数の型

`self.pop xs = some afterPop`

`{ stack := rest, input := self.input }.pop xs = some afterPop`

消費済み文字列の分割

`w' ++ v'' = u ++ v`

`w' = u ++ v`

インタープリターを表す`self`と消費済み文字列`w`についても帰納法のなかで異なる値を指定できるようにすれば良さそうです。 そこで帰納法の仮定を一般化して、任意の`self`と`w`について扱えるようにしてしまいましょう。 このようなときには`generalizing`を指定します。

\-  induction symbols with
\+  induction symbols generalizing self w with

これで`self`と`w`について一般化した帰納法の仮定が得られます。 実際に`ih`の型を確認してみましょう。

 ih :
\-  self.pop xs = some afterPop →
\-  afterPop.input = self.input ∧
\-  ∃ u v, w' ++ v'' = u ++ v ∧ afterPop.stack ⇒ u ∧ xs.reverse →\* v
\+  ∀ {self : Interpreter A} {w : List G.Terminal},
\+    self.stack ⇒ w →
\+    self.pop xs = some afterPop →
\+    afterPop.input = self.input ∧
\+    ∃ u v, w = u ++ v ∧ afterPop.stack ⇒ u ∧ xs.reverse →\* v

`self`と`w`が暗黙引数として追加されています。 また`self.stack ⇒ w`の証明も引数として要求されるようになりました。

先ほどコンパイルエラーになっていた部分をもう一度みてみましょう。

  obtain ⟨hrest, u, v', hsplit, hu, hv⟩ :=
    ih hs hpop

`hs`と`hpop`の型は以下のとおりです。

hs : rest ⇒ w'
hpop : { stack := rest, input := self.input }.pop xs = some afterPop

これらの引数を`ih`に渡すことで暗黙引数は以下のように推論されます。

暗黙引数

推論された値

`self`

`{ stack := rest, input := self.input }`

`w`

`w'`

ようやくこちらの意図がLeanに伝わったようです。 コンパイルも無事に通っています。

では帰納法の仮定からどのような証明が得られているのでしょうか。

hrest : afterPop.input = { stack := rest, input := self.input }.input
hsplit : w' = u ++ v'
hu : afterPop.stack ⇒ u
hv : xs.reverse →\* v'

長かったですが、ようやく`w'`を2つの文字列`u`と`v'`に分割することができました。 `hsplit`がその証明です。

ですが、本当にやりたかったことは`w'`ではなく`w`の分割です。 文字列を表す変数の数がだいぶ増えてきたので、`1 + 2 * (3 + 4) NL`の例も用いていったん整理します。

symbol     expr   '+'  |  term   '\*'  |  factor
state      s4     s9   |  s12    s10  |  s13
                       |              |
consumed   1      +    |  2      \*    |  (3 + 4)

いまシンボル列に対して帰納法を用いているため、`ih`から取り出せる証明は`1 + 2 *`に関するものであることに注意が必要です。

分割前

分割後の左側

分割後の右側

もともと証明したいこと

`w`

`u`

`v`

`hstack`を1つほどいた結果

`w`

`w'`

`v''`

帰納法の仮定から得られるもの

`w'`

`u`

`v'`

分割前

分割後の左側

分割後の右側

もともと証明したいこと

`1 + 2 * (3 + 4)`

`1 +`

`2 * (3 + 4)`

`hstack`を1つほどいた結果

`1 + 2 * (3 + 4)`

`1 + 2 *`

`(3 + 4)`

帰納法の仮定から得られるもの

`1 + 2 *`

`1 +`

`2 *`

ここで最初の1行はこれから構成したい分割を意味してます。 一方で下の2行はすでに手元にある分割を意味してます。 下2行の変数をつかって未確定な`u`と`v`を構築してみましょう。

`u`は帰納法の仮定から得ることができます。

`v`については`w`の先頭から`u`を取り除くことで得られます。 しかし今回の証明では文字列の連結に関するものを多く扱っています。 いま手元にある`hsplit`もそうですし、

hsplit : w' = u ++ v'

このあと証明する等式にも文字列の連結に関する証明があります。

w = u ++ v

そこで今回は`v = v' ++ v''`という構築方法をとることにします。

一度現在のゴールを確認しておきましょう。

⊢ afterPop.input = self.input ∧
  ∃ u v, w' ++ v'' = u ++ v ∧ afterPop.stack ⇒ u ∧ (x :: xs).reverse →\* v

先ほど決めた構築方法をふまえて`u = u`と`v = v' ++ v''`として必要な証明を整理すると、4つの証明が必要です。

afterPop.input = self.input
w' ++ v'' = u ++ (v' ++ v'')
afterPop.stack ⇒ u
(x :: xs).reverse →\* (v' ++ v'')

1つめと3つめは帰納法の仮定から取り出した`hrest`と`hu`が使えます。 `hrest`の右辺は`input := self.input`で`Interpreter`をつくって、そこから`input`を取り出しているだけなので、`self.input`と同じです。

\-- 右辺を簡約するとself.inputになる
hrest : afterPop.input = { stack := rest, input := self.input }.input
hu : afterPop.stack ⇒ u

証明の続きを書いていきましょう。

   obtain ⟨hrest, u, v', hsplit, hu, hv⟩ :=
     ih hs hpop
\-  sorry
\+  refine ⟨hrest, u, v' ++ v'', ?\_, hu, ?\_⟩
\+  · sorry
\+  · sorry

ここでは`refine`という新しいタクティクを使ってみます。 `refine`は証明の一部を未完成の状態(`?_`)で与えることで、足りない部分を新しいゴールとして残してくれます。 仮にあといくつかの証明が用意できればここでの証明が成り立つと、借金をするようなものですね。 あとで支払い方法を考える必要があります。 いったん`· sorry`としておきましょう。

新しいゴールの1つめです。

⊢ w' ++ v'' = u ++ (v' ++ v'')

これは帰納法の仮定から得られた`hsplit`で解くことができます。

hsplit : w' = u ++ v'

   refine ⟨hrest, u, v' ++ v'', ?\_, hu, ?\_⟩
\-  · sorry
\+  · rw \[hsplit\]
   · sorry

嘘をつきました。 ゴールが変化しています。

⊢ u ++ v' ++ v'' = u ++ (v' ++ v'')

`++`は左結合なので、この等式を証明しないといけません。

⊢ (u ++ v') ++ v'' = u ++ (v' ++ v'')

リストの連結には結合律が成り立つので以前使った`List.append_assoc`を使って、こんどこそ証明完了です。

   refine ⟨hrest, u, v' ++ v'', ?\_, hu, ?\_⟩
\-  · rw \[hsplit\]
\+  · rw \[hsplit, List.append\_assoc\]
   · sorry

2つめのゴールにいきましょう。

⊢ (x :: xs).reverse →\* (v' ++ v'')

手元に使えそうな証明がないか探してみます。

hv : xs.reverse →\* v'
hx : x →\* v''

なんかそれっぽいのがありました。 `hv`は帰納法の仮定から得られた証明で、`hx`は`hstack`を1つほどいたときに得られた証明です。 シンボル列と文字列の間の`→*`なので`DerivesList.cons`を使いたいところです。

  | cons (x : G.Sym) (xs : List G.Sym) (u v : List G.Terminal)
      (hx : Derives x u) (hs : DerivesList xs v) :
      DerivesList (x :: xs) (u ++ v)

ためしに`DerivesList.cons`に`hx`と`hv`を渡してみましょう。

   refine ⟨hrest, u, v' ++ v'', ?\_, hu, ?\_⟩
   · rw \[hsplit, List.append\_assoc\]
\-  · sorry
\+  · exact DerivesList.cons x xs.reverse v'' v' hx hv

うーん、だめそう。

Soundness/Invariant.lean:131:18: error: Type mismatch
  DerivesList.cons x xs.reverse v'' v' hx hv
has type
  x :: xs.reverse →\* v'' ++ v'
but is expected to have type
  (x :: xs).reverse →\* v' ++ v''

しばらく眺めるとわかるのですが、括弧を補うと以下のようになっています。

has type
  x :: (xs.reverse) →\* v'' ++ v'
but is expected to have type
  (x :: xs).reverse →\* v' ++ v''

たしかにこの2つは別物な気がします。 左辺は`reverse`の対象が微妙に違いますし、右辺も実は逆転してます。

具体例に当てはめてみましょう。 生成規則の右辺は逆順に保持しているので、最初に取り出すシンボル`x`は`factor`になります。

変数

値

`x`

`factor`

`xs`

`'*' term`

`v'`

`2 *`

`v''`

`(3 + 4)`

今のコードが言っているのは

![ \\displaystyle factor\\ term\\ \\texttt{'\*'} \\to^{\\ast} (3 + 4)\\ 2\\ \\ast ](https://chart.apis.google.com/chart?cht=tx&chl=%20%5Cdisplaystyle%20factor%5C%20term%5C%20%5Ctexttt%7B%27%2A%27%7D%20%5Cto%5E%7B%5Cast%7D%20%283%20%2B%204%29%5C%202%5C%20%5Cast%20)

ですが、今回証明したいのは

![ \\displaystyle term\\ \\texttt{'\*'}\\ factor \\to^{\\ast} 2\\ \\ast\\ (3 + 4) ](https://chart.apis.google.com/chart?cht=tx&chl=%20%5Cdisplaystyle%20term%5C%20%5Ctexttt%7B%27%2A%27%7D%5C%20factor%20%5Cto%5E%7B%5Cast%7D%202%5C%20%5Cast%5C%20%283%20%2B%204%29%20)

です。

証明のためにはもう1つ解かないといけない問題があるようです。

#### シンボル列の末尾へのシンボルの追加

一度落ち着きましょう。 先ほどの例では以下の2つの導出関係の証明が手元にあります。

![ \\displaystyle \\begin{aligned} term\\ \\texttt{'\*'} &\\to^{\\ast} 2\\ \\ast \\\\ factor &\\to^{\\ast} (3 + 4) \\end{aligned} ](https://chart.apis.google.com/chart?cht=tx&chl=%20%5Cdisplaystyle%20%5Cbegin%7Baligned%7D%20term%5C%20%5Ctexttt%7B%27%2A%27%7D%20%26%5Cto%5E%7B%5Cast%7D%202%5C%20%5Cast%20%5C%5C%20factor%20%26%5Cto%5E%7B%5Cast%7D%20%283%20%2B%204%29%20%5Cend%7Baligned%7D%20)

この二つから以下の導出関係の証明を構成したいのでした。

![ \\displaystyle term\\ \\texttt{'\*'}\\ factor \\to^{\\ast} 2\\ \\ast\\ (3 + 4) ](https://chart.apis.google.com/chart?cht=tx&chl=%20%5Cdisplaystyle%20term%5C%20%5Ctexttt%7B%27%2A%27%7D%5C%20factor%20%5Cto%5E%7B%5Cast%7D%202%5C%20%5Cast%5C%20%283%20%2B%204%29%20)

ぱっと見、成り立つような気がします。 というか成り立ってほしい……

とはいえ雰囲気でいいなら、そもそも最初の同僚の質問にだって雰囲気で回答しているわけです[15](#fn:15)。 それに厳密さを追求しないなら、そもそもparser generatorなんて作っていません。 というわけで糖分をとり、コーヒーでも飲みながら考えましょう。

左辺、右辺ともにリストの末尾に要素を追加したうえで、それらの間にも導出関係が成り立つことが示せればよいわけです。 ここで導出関係の証明を分解すると、別の導出関係の証明が得られることを思い出します。

![ \\displaystyle \\begin{aligned} term &\\to^{\\ast} 2 \\\\ \\texttt{'\*'} &\\to^{\\ast} \\ast \\end{aligned} ](https://chart.apis.google.com/chart?cht=tx&chl=%20%5Cdisplaystyle%20%5Cbegin%7Baligned%7D%20term%20%26%5Cto%5E%7B%5Cast%7D%202%20%5C%5C%20%5Ctexttt%7B%27%2A%27%7D%20%26%5Cto%5E%7B%5Cast%7D%20%5Cast%20%5Cend%7Baligned%7D%20)

左辺が1つのシンボルになるまで分解できれば、あとは目的の順番になるように`DerivesList.cons`を使っていけばよさそうです。 今回の場合であれば空のリストからはじめて`factor`、`'*'`、`term`の順番にリストの先頭に追加していけばよいでしょう。

![ \\displaystyle \\begin{aligned} \\varepsilon &\\to^{\\ast} \\varepsilon \\\\ factor &\\to^{\\ast} (3 + 4) \\\\ \\texttt{'\*'}\\ factor &\\to^{\\ast} \\ast\\ (3 + 4) \\\\ term\\ \\texttt{'\*'}\\ factor &\\to^{\\ast} 2\\ \\ast\\ (3 + 4) \\end{aligned} ](https://chart.apis.google.com/chart?cht=tx&chl=%20%5Cdisplaystyle%20%5Cbegin%7Baligned%7D%20%5Cvarepsilon%20%26%5Cto%5E%7B%5Cast%7D%20%5Cvarepsilon%20%5C%5C%20factor%20%26%5Cto%5E%7B%5Cast%7D%20%283%20%2B%204%29%20%5C%5C%20%5Ctexttt%7B%27%2A%27%7D%5C%20factor%20%26%5Cto%5E%7B%5Cast%7D%20%5Cast%5C%20%283%20%2B%204%29%20%5C%5C%20term%5C%20%5Ctexttt%7B%27%2A%27%7D%5C%20factor%20%26%5Cto%5E%7B%5Cast%7D%202%5C%20%5Cast%5C%20%283%20%2B%204%29%20%5Cend%7Baligned%7D%20)

証明を考えるために一般化してみます。 シンボル列`xs`から文字列`u`が導出でき、シンボル`x`から文字列`v`が導出できるとします。 このとき`xs`の末尾に`x`を追加したシンボル列から`u`と`v`を連結した文字列が導出できることを示したいわけです。 推論規則で書くならこうなります。

![ \\displaystyle \\frac{ xs \\to^{\\ast} u \\qquad x \\to^{\\ast} v }{ xs \\mathbin{++} \[x\] \\to^{\\ast} uv } ](https://chart.apis.google.com/chart?cht=tx&chl=%20%5Cdisplaystyle%20%5Cfrac%7B%20xs%20%5Cto%5E%7B%5Cast%7D%20u%20%5Cqquad%20x%20%5Cto%5E%7B%5Cast%7D%20v%20%7D%7B%20xs%20%5Cmathbin%7B%2B%2B%7D%20%5Bx%5D%20%5Cto%5E%7B%5Cast%7D%20uv%20%7D%20)

これらをふまえて以下のような補題を考えます。

theorem DerivesList.snoc
    {xs : List G.Sym} {x : G.Sym} {u v : List G.Terminal}
    (hs : xs →\* u) (hx : x →\* v) :
    (xs ++ \[x\]) →\* (u ++ v) := by
  sorry

`snoc`とは`cons`を逆から読んだものです。 `DerivesList`の定義に新しいコンストラクタを追加しなくても、既存のコンストラクタだけでこの補題を証明できるはずです。 シンボル列からシンボルを1つずつ取り出すのにあわせて、導出関係の証明を分解するのでした。 任意の長さのリストをこのように扱うというのは以前の証明で使った方法に似ています。 はい、シンボル列`xs`に対する帰納法を使います。

 theorem DerivesList.snoc
     {xs : List G.Sym} {x : G.Sym} {u v : List G.Terminal}
     (hs : xs →\* u) (hx : x →\* v) :
     (xs ++ \[x\]) →\* (u ++ v) := by
\-  sorry
\+  induction xs generalizing u with
\+  | nil =>
\+      sorry
\+  | cons y ys ih =>
\+      sorry

シンボル列`xs`の分解に歩調をあわせるようにして、文字列`u`も分解していく必要があるので、あらかじめ`generalizing u`を指定しておきます。 一方末尾に追加したい`x`と`v`については帰納法のなかで変化しないので、`generalizing`を指定する必要はありません。

まずは基底部`nil`の場合です。 このとき`hs`の型は以下のようになっています。

hs : \[\] →\* u

空のシンボル列から導出できるのは空文字列だけなので、`u`は`[]`のはずです。 `hs`を分解して`u`を確定させましょう。

   | nil =>
\-      sorry
\+      cases hs with
\+      | nil =>
\+          sorry

`u`が`[]`で確定したのでゴールが変わります。

\-- Before
⊢ \[\] ++ \[x\] →\* u ++ v

-- After
⊢ \[\] ++ \[x\] →\* \[\] ++ v

ようするに以下の命題を証明すればよいということです。

\[x\] →\* v

コンストラクタを使って`DerivesList.cons x [] v [] hx DerivesList.nil`と書けば、`[x] →* v ++ []`の証明を構築できます。 あとは`v ++ []`が`v`に等しいことを利用すればよさそうです。

   | nil =>
       cases hs with
       | nil =>
\-          sorry
\+          simpa using DerivesList.cons x \[\] v \[\] hx DerivesList.nil

`simpa using`はゴールと与えた証明の型をそれぞれ簡約したあと、両者が一致することを確認してゴールを閉じるタクティクです。

続いて`cons`の場合です。 シンボル列`xs`は`y :: ys`へと分解済みなので、`nil`のときと同様に`hs`を分解して導出関係の証明を取り出します。

   | cons y ys ih =>
\-      sorry
\+      cases hs with
\+      | cons \_ \_ a b hy hys =>
\+          sorry

ここで2つの証明が得られます。

hy : y →\* a
hys : ys →\* b

帰納法の仮定をみてみると、期待どおり`u`が一般化されており、`hs`に相当する証明だけが明示引数として残っています。

ih :
  ∀ {u : List G.Terminal},
    ys →\* u →
    (ys ++ \[x\]) →\* (u ++ v)

`ih`に`hys`を渡すことで以下の命題の証明が得られます。

(ys ++ \[x\]) →\* (b ++ v)

当初の狙いどおりシンボル列`ys`の末尾に`x`を、文字列`b`の末尾に`v`をそれぞれ追加できています。 現在のゴールを確認してみましょう。

⊢ ((y :: ys) ++ \[x\]) →\* ((a ++ b) ++ v)

`List.append_assoc`を利用して、右辺の結合を入れ替えておきます。

   | cons \_ \_ a b hy hys =>
\+      rw \[List.append\_assoc\]
       sorry

⊢ ((y :: ys) ++ \[x\]) →\* (a ++ (b ++ v))

手元にある証明を確認し、

hy     : y →\* a
ih hys : (ys ++ \[x\]) →\* (b ++ v)

`DerivesList.cons`を使えば証明完了です。

   | cons \_ \_ a b hy hys =>
       rw \[List.append\_assoc\]
\-      sorry
\+      exact DerivesList.cons y (ys ++ \[x\]) a (b ++ v) hy (ih hys)

#### popに関する補題の証明

あちこちに行ったり来たりしたので、現在地を確認しておきます。

Interpreter.reduceStep\_invariant
└── Interpreter.pop\_invariant    ← 今ここ
    └── DerivesList.snoc         (証明完了)

`reduceStep_invariant`の証明中に消費済み文字列の分割が必要になり、`pop_invariant`の証明をはじめました。 `pop_invariant`の証明の中で今度はシンボル列の末尾にシンボルを追加する必要が出てきたので`DerivesList.snoc`という補題の証明をすることになったのでした。

`DerivesList.snoc`を示すことができたので、`pop_invariant`に戻ります。 `pop_invariant`では`DerivesList.cons`で導出関係を構築しようとして止まっていたのでした。

  cases hstack with
  | cons \_ \_ w' v'' hs hx =>
      rw \[hincoming\] at hx
      obtain ⟨hrest, u, v', hsplit, hu, hv⟩ := ih hs hpop
      refine ⟨hrest, u, v' ++ v'', ?\_, hu, ?\_⟩
      · rw \[hsplit, List.append\_assoc\]
      · exact DerivesList.cons x xs.reverse v'' v' hx hv

このときのゴールをみてみましょう。

⊢ (x :: xs).reverse →\* v' ++ v''

左辺では`xs`の先頭に`x`を追加してからシンボル列を反転しています。 これは`xs`を反転してから末尾に`x`を追加することと同じです。 Leanにはちょうどこのことを示す`List.reverse_cons`という補題があります。

List.reverse\_cons : (x :: xs).reverse = xs.reverse ++ \[x\]

`List.reverse_cons`を使ってゴールを書き換えます。

   refine ⟨hrest, u, v' ++ v'', ?\_, hu, ?\_⟩
   · rw \[hsplit, List.append\_assoc\]
\-  · exact DerivesList.cons x xs.reverse v'' v' hx hv
\+  · rw \[List.reverse\_cons\]
\+    sorry

⊢ (xs.reverse ++ \[x\]) →\* v' ++ v''

先ほど証明した`DerivesList.snoc`を使うのに必要な証明が手元にあることを確認します。

hv : xs.reverse →\* v'
hx : x →\* v''

`DerivesList.snoc`を使って証明完了です。

   · rw \[List.reverse\_cons\]
\-    sorry
\+    exact DerivesList.snoc hv hx

長い長い戦いでしたが、ようやく`Interpreter.pop_invariant`の証明が完了しました。 お疲れ様でした。

### reduceStepによる不変条件の保存の証明に戻る

ようやくここまで戻ってくることができました。

Interpreter.reduceStep\_invariant ← 今ここ
└── Interpreter.pop\_invariant    (証明完了)
    └── DerivesList.snoc         (証明完了)

流石にもう忘れていると思うので、まずは`reduceStep_invariant`の証明がどこまで進んでいたのかを確認してみましょう。

  obtain ⟨w, hstack, hw⟩ := hinv

  have hincoming : A.incoming s = Symbol.NT (G.prod p).lhs :=
    h.2 afterPop.currentState (G.prod p).lhs s hgoto

  obtain ⟨hrest, u, v, hsplit, hu, hv⟩ :=
    Interpreter.pop\_invariant hstack hpop

  have hx : A.incoming s →\* v := by
    sorry

  have hnext : (s :: afterPop.stack) ⇒ w := by
    -- apply StackDerives.cons
    sorry

  sorry

大変な思いで証明した`pop_invariant`から得られる証明を列挙しておきます。

hrest  : afterPop.input = self.input
hsplit : w = u ++ v
hu     : afterPop.stack ⇒ u
hv     : (G.prod p).rhsRev.reverse →\* v

#### reduce後のスタックと消費済み文字列の間の二項関係の証明

まずは`hx : A.incoming s →* v`の構成からです。 といっても、実は`pop_invariant`の結論を考えていたときに、`hv`が得られることを期待してすでに`hx`の証明を書いていたのでした。 まえからあった`hincoming`と、今回新たに得られた`hv`を使って構成します。

   have hx : A.incoming s →\* v := by
\-    sorry
\+    rw \[hincoming\]
\+    exact Derives.nonterminal p v hv

お次は`hnext : (s :: afterPop.stack) ⇒ w`です。 「[reduce後のスタックと消費済み文字列の間の二項関係](#reduce%E5%BE%8C%E3%81%AE%E3%82%B9%E3%82%BF%E3%83%83%E3%82%AF%E3%81%A8%E6%B6%88%E8%B2%BB%E6%B8%88%E3%81%BF%E6%96%87%E5%AD%97%E5%88%97%E3%81%AE%E9%96%93%E3%81%AE%E4%BA%8C%E9%A0%85%E9%96%A2%E4%BF%82)」では、`StackDerives.cons`を使おうとして、以下のようなコンパイルエラーになったのでした。

error: Tactic \`apply\` failed: could not unify the conclusion of \`@StackDerives.cons\`
  ?s :: ?stack ⇒ ?u ++ ?v
with the goal
  s :: afterPop.stack ⇒ w

当時は消費済み文字列`w`をどのように分割すればよいのかわからず、`pop_invariant`を証明するという長い旅に出たのでした。 いまは`pop_invariant`から取り出した`hsplit`という証明があります。

hsplit : w = u ++ v

これを使ってゴールを書き換えます。

   have hnext : (s :: afterPop.stack) ⇒ w := by
\-    -- apply StackDerives.cons
\+    rw \[hsplit\]
     sorry

\- ⊢ (s :: afterPop.stack) ⇒ w
\+ ⊢ (s :: afterPop.stack) ⇒ u ++ v

無事に文字列が分割されました。 これをやるためだけにずっと補題を証明していたと思うと「そんなことある?」という気持ちになります。

さらに手元には分割後の文字列`u`と`v`に関する2つの証明があります。

hu : afterPop.stack ⇒ u
hx : A.incoming s →\* v

今度こそ`StackDerives.cons`をつかって`hnext`を構成しましょう。

   have hnext : (s :: afterPop.stack) ⇒ w := by
     rw \[hsplit\]
\-    sorry
\+    exact StackDerives.cons afterPop.stack s u v hu hx

これでreduce後のスタックと消費済み文字列`w`の間に二項関係`⇒`が成立することを証明できました。

#### 消費済み文字列と残りの文字列の連結

`reduceStep_invariant`の証明に関する最後の補題を示します。 Soundness不変条件のもう一つの条件である、消費済み文字列と残りの文字列を連結すると元々の入力文字列になるという補題です。

  have hinput : input = w ++ afterPop.input := by
    sorry

reduceでは入力文字列を消費しないので、簡単に証明できるはずです。 手元にある証明を確認すると、`pop_invariant`から取り出した`hrest`と、reduce前にSoundness不変条件が成立するという前提`hinv`から取り出した`hw`が使えそうです。

hrest : afterPop.input = self.input
hw    : input = w ++ self.input

まず`hrest`を使ってゴールを書き換えます。

   have hnext : (s :: afterPop.stack) ⇒ w := by
     rw \[hsplit\]
     exact StackDerives.cons afterPop.stack s u v hu hx

\+  have hinput : input = w ++ afterPop.input := by
\+    rw \[hrest\]
\+    sorry
+
   sorry

\- ⊢ input = w ++ afterPop.input
\+ ⊢ input = w ++ self.input

これはまさに`hw`が証明している命題です。

   have hinput : input = w ++ afterPop.input := by
     rw \[hrest\]
\-    sorry
\+    exact hw

これで`reduceStep_invariant`のなかで証明する補題は終わりです。

#### Soundness不変条件の構成

なんとSoundness不変条件の証明に必要なものがすべて揃いました。

hnext  : (s :: afterPop.stack) ⇒ w
hinput : input = w ++ afterPop.input

もうsorryと書かなくてよいのです。 たいへんにめでたい。

shiftのときと同様に、消費済み文字列`w`とこれら2つの証明を使ってSoundness不変条件の証明を構成しておしまいです。

   have hinput : input = w ++ afterPop.input := by
     rw \[hrest\]
     exact hw

\-  sorry
\+  exact ⟨w, hnext, hinput⟩

これでshiftだけでなく、reduceの場合もSoundness不変条件が保存されることを証明できました。

Q.E.D.

## stepによる不変条件の保存

ここまででshiftとreduceのそれぞれについてSoundness不変条件が保存されることを証明しました。 久しぶりに`parseFix`の定義をみてみましょう。

def parseFix (self : Interpreter A) (fuel : Nat) : ParseResult :=
  match fuel with
  | 0 => ParseResult.timeout
  | n + 1 =>
      match self.step with
      | StepResult.progress next => parseFix next n
      | StepResult.accept => ParseResult.accepted
      | StepResult.fail => ParseResult.rejected
      | StepResult.error => ParseResult.error

証明に比べて読みやすいですね。 ここまで証明してきた`shift_invariant`と`reduceStep_invariant`は名前の通りshiftとreduceの前後でSoundness不変条件が保存されるという定理でした。 いっぽうでインタープリターの実装ではshiftもreduceも`progress`のなかに隠蔽されています。 そこでインタープリターに注目して、`step`が`progress`を返す前後でSoundness不変条件が保存されることを示してみます。

まずは補題に必要な引数を考えてみましょう。 shiftとreduceの証明をまとめたいので、`shift_invariant`と`reduceStep_invariant`に共通する引数を抜き出してみます。

(self : Interpreter A)
(input : List G.Terminal)
(h : A.IncomingConsistent)
(hinv : self.SoundnessInvariant input)

これらに加えて`step`の実行後のインタープリター`next`と、`step`の戻り値が`progress next`であることの証明`hstep`があればよさそうです。

theorem Interpreter.step\_invariant
    (self next : Interpreter A) (input : List G.Terminal)
    (h : A.IncomingConsistent)
    (hinv : self.SoundnessInvariant input)
    (hstep : self.step = Interpreter.StepResult.progress next) :
    next.SoundnessInvariant input := by
  sorry

ところで`step`の戻り値には全部で4つのパターンがあります。 せっかくなので、それぞれの場合について証明したいことを整理してみましょう。

`step`の戻り値

証明したいこと

`progress next`

`next`についてSoundness不変条件が成立する

`accept`

???

`fail`

特になし

`error`

特になし

`fail`と`error`については入力文字列を受理することがないので、Soundnessの証明に関しては特に示すものはありません。 `accept`についてはあとで考えることにして、ひとまず進めましょう。 困った時はとにかくなんでもいいので書き始めるのが大事です。

Leanではこのように戻り値に応じて証明したい命題を切り替えたい場合、定理の結論に`match`を使うことができます。

 theorem Interpreter.step\_invariant
\-    (self next : Interpreter A) (input : List G.Terminal)
\+    (self : Interpreter A) (input : List G.Terminal)
     (h : A.IncomingConsistent)
\-    (hinv : self.SoundnessInvariant input)
\-    (hstep : self.step = Interpreter.StepResult.progress next) :
\-    next.SoundnessInvariant input := by
\+    (hinv : self.SoundnessInvariant input) :
\+    match self.step with
\+    | Interpreter.StepResult.progress next => next.SoundnessInvariant input
\+    | Interpreter.StepResult.accept => sorry
\+    | Interpreter.StepResult.fail => True
\+    | Interpreter.StepResult.error => True := by
   sorry

命題も`Prop`型の値なので、`match`の各分岐で異なる命題を返すことができます。 ここで`True`は常に成立する命題です。

`step`の戻り値について直接場合分けをするので、引数として`hstep`を受け取る必要がなくなりました。 `next`も`match`のなかで取り出せます。

`Interpreter.StepResult.accept => sorry`がこのコードの面白い部分です。 これまで`sorry`を使って証明や値の定義を後回しにしてきましたが、今回は証明したい命題を決めることまで後回しにしています。

では具体的な証明に入っていきましょう。 まず`step`の定義を展開して`actionTable`の戻り値について場合分けをします。

\-  sorry
\+  unfold Interpreter.step
\+  cases haction : A.actionTable self.currentState self.input.head? with
\+  | shift s => sorry
\+  | reduce p => sorry
\+  | accept => sorry
\+  | fail => sorry

### shiftの場合

`Interpreter.step`のなかでshiftの場合は、残りの文字列で場合分けをしていました。

\-  | shift s => sorry
\+  | shift s =>
\+      cases hrest : self.input with
\+      | nil => sorry
\+      | cons t rest => sorry

まずは`nil`の場合をみてみましょう。 `step`の定義から`shift`の場合を抜き出してみます。

  | Action.shift s =>
      match self.input with
      | \[\] => StepResult.error
      | \_ :: rest =>
          StepResult.progress { stack := s :: self.stack, input := rest }

`self.input`が`[]`の場合、`step`の戻り値は`StepResult.error`です。 今回証明したい命題は以下のように定義されています。

match self.step with
| Interpreter.StepResult.progress next => next.SoundnessInvariant input
| Interpreter.StepResult.accept => sorry
| Interpreter.StepResult.fail => True
| Interpreter.StepResult.error => True

`self.step`が`StepResult.error`と決まったので、この分岐も決まり、ゴールを簡約すると`True`になります。

⊢ True

`True`は常に成立する命題なので、`trivial`というタクティクを使えば証明できます。

   cases hrest : self.input with
\-  | nil => sorry
\+  | nil => trivial
   | cons t rest => sorry

つぎは`cons`の場合です。 同様に考えると`step`の戻り値は以下のようになります。

StepResult.progress { stack := s :: self.stack, input := rest }

ゴールを簡約すると以下のようになります。

⊢ { stack := s :: self.stack, input := rest }.SoundnessInvariant input

これはまさに`shift_invariant`で証明した命題です。 `haction`の`self.input`を`(t :: rest)`に書き換えてから`shift_invariant`に渡せば証明完了です。

   | nil => trivial
\-  | cons t rest => sorry
\+  | cons t rest =>
\+      rw \[hrest\] at haction
\+      exact Interpreter.shift\_invariant self input t rest s h hinv hrest haction

### reduceの場合

reduceの場合はまず`dsimp`というタクティクを使ってゴールを簡約してみます。

\-  | reduce p => sorry
\+  | reduce p =>
\+      dsimp
\+      sorry

⊢ match self.reduceStep p with
  | StepResult.progress next => next.SoundnessInvariant input
  | StepResult.accept => sorry
  | StepResult.fail => True
  | StepResult.error => True

ここで`reduceStep`の戻り値について場合分けをしましょう。 `fail`と`error`の場合は証明する命題が`True`なので、ついでに証明を済ませてしまいます。

   | reduce p =>
       dsimp
\-      sorry
\+      cases hreduce : self.reduceStep p with
\+      | progress next => sorry
\+      | accept => sorry
\+      | fail => trivial
\+      | error => trivial

`progress`の場合は以下の証明が得られており、

hreduce : self.reduceStep p = StepResult.progress next

ゴールは以下のようになります。

⊢ next.SoundnessInvariant input

`reduceStep_invariant`を使えば証明完了です。

\-  | progress next => sorry
\+  | progress next =>
\+      exact Interpreter.reduceStep\_invariant self next p input h hinv hreduce

あれだけ苦労して証明した補題ですが、使うときはたったの1行です。 補題が偉大だと考えるか、サラッとしすぎていて寂しいと思うか……

最後に`accept`の場合です。

そもそも`reduceStep`が`accept`を返すような実装だったのでしょうか。 久しぶりに定義を確認してみましょう。

def reduceStep (self : Interpreter A) (p : G.ProductionId) : StepResult A :=
  let rule := G.prod p
  match self.pop rule.rhsRev with
  | none => StepResult.error
  | some afterPop =>
      match A.gotoTable afterPop.currentState rule.lhs with
      | none => StepResult.error
      | some s =>
          StepResult.progress { afterPop with stack := s :: afterPop.stack }

どの分岐に入っても`accept`が返ることはありません。 ということは以下の前提から矛盾を導くことができそうです。

hreduce : self.reduceStep p = StepResult.accept

\-  | accept => sorry
\+  | accept =>
\+      simp \[Interpreter.reduceStep\] at hreduce
\+      split at hreduce
\+      · contradiction
\+      · split at hreduce
\+        · contradiction
\+        · contradiction

`split`と`contradiction`という2つのタクティクをはじめて使いました。

`split`は`match`や`if`といった条件分岐を自動的に場合分けして、複数のサブゴールに分割します。 今回のケースでは`reduceStep`の2つの`match`を分割します。

`contradiction`は前提に含まれる矛盾を利用してゴールを閉じます。 今回のケースでは`reduceStep`の各分岐で`StepResult.accept`が返らないという矛盾を利用しています。

ちなみにこの時点では`step`が`accept`を返した場合に証明したい命題を決めてすらいません。 しかし矛盾からは任意の命題を導くことができるので、先に証明を済ませてしまうことができます。

### failの場合

`accept`に行く前に、さきに簡単なところから片付けてしまいましょう。 `actionTable`が`fail`を返した場合、`step`も`fail`を返すので証明する命題は`True`です。

\-  | fail => sorry
\+  | fail => trivial

### acceptの場合

さて、最後に残ったのは`accept`の場合です。 そもそも何を証明するのかも決めていませんでした。

match self.step with
| Interpreter.StepResult.progress next => next.SoundnessInvariant input
| Interpreter.StepResult.accept => sorry
| Interpreter.StepResult.fail => True
| Interpreter.StepResult.error => True

ここで原点に立ち返って最終的に証明したかったSoundness定理をみてみましょう。

theorem soundness
    (h : A.IncomingConsistent)
    (hparse : Interpreter.parse A input fuel = Interpreter.ParseResult.accepted) :
    Symbol.NT A.startSymbol →\* input := by
  sorry

ここまでいろいろやってきたことを考えると、驚くほどにシンプルですね。

`parse`自体は`parseFix`をキックするだけなので、`parseFix`の定義をみます。

def parseFix (self : Interpreter A) (fuel : Nat) : ParseResult :=
  match fuel with
  | 0 => ParseResult.timeout
  | n + 1 =>
      match self.step with
      | StepResult.progress next => parseFix next n
      | StepResult.accept => ParseResult.accepted
      | StepResult.fail => ParseResult.rejected
      | StepResult.error => ParseResult.error

`step`が`accept`を返したとき、`accepted`を返しています。 `progress`のときのように再帰的に`parseFix`を呼び出したりもしていません。

ということは後々`soundness`を証明するときに、`parseFix`の時点で開始記号から元々の入力文字列`input`を導出できることを示す必要があります。

\-  | Interpreter.StepResult.accept => sorry
\+  | Interpreter.StepResult.accept => Symbol.NT A.startSymbol →\* input

証明を考えていきましょう。 もう一度`step_invariant`をみて、何かつかえそうな道具が落ちていないか探してみます。 それにしてもいままで散々遷移と不変条件について考えてきたのに、最後の最後でそれらをすべてすっ飛ばして非終端記号(開始記号)と入力文字列に関する証明をすることになるとは……

theorem Interpreter.step\_invariant
    (self : Interpreter A) (input : List G.Terminal)
    (h : A.IncomingConsistent)
    (hinv : self.SoundnessInvariant input) :
    match self.step with
    | Interpreter.StepResult.progress next => next.SoundnessInvariant input
    | Interpreter.StepResult.accept => Symbol.NT A.startSymbol →\* input
    | Interpreter.StepResult.fail => True
    | Interpreter.StepResult.error => True := by

`hinv`もあまり使えなさそうですし、証明の途中で出てくる`haction`も`actionTable`に関することが書いてあるだけです。

haction : A.actionTable self.currentState self.input.head? = Action.accept

ここでふと`step`の定義をのぞいてみると、`accept`のときに3つの分岐があることがわかります。

def step (self : Interpreter A) : StepResult A :=
  match A.actionTable self.currentState self.input.head? with
  | Action.shift s =>
      match self.input with
      | \[\] => StepResult.error
      | \_ :: rest =>
          StepResult.progress { stack := s :: self.stack, input := rest }
  | Action.reduce p => self.reduceStep p
  | Action.accept =>
      match self.stack with
      | \[s\] =>
          if A.incoming s = Symbol.NT A.startSymbol then
            if self.input.isEmpty then StepResult.accept else StepResult.fail
          else StepResult.error
      | \_ => StepResult.error
  | Action.fail => StepResult.fail

仮に`step`が`accept`を返しているのであれば以下の3つを取り出すことができるのではないでしょうか？

1.  `self.stack = [s]`: スタックに1つだけ状態がのっている
2.  `A.incoming s = Symbol.NT A.startSymbol`: 状態`s`に対応するシンボルが開始記号である
3.  `self.input.isEmpty`: 入力文字列をすべて消費しきっている

すくなくとも2から開始記号を取りたいところです。 また`input`から空を引いても`input`なので、3をうまく利用すると`→* input`が作れるかもしれません。

これまで同様に`cases`や`by_cases`を使って`StepResult.accept`にあたるまで分岐をしていきます。

\-  | accept => sorry
\+  | accept =>
\+      cases hstack : self.stack with
\+      | nil => trivial
\+      | cons s tail =>
\+          cases tail with
\+          | cons => trivial
\+          | nil =>
\+              by\_cases hincoming : A.incoming s = Symbol.NT A.startSymbol
\+              . by\_cases hempty : self.input.isEmpty
\+                . sorry                                   -- いまここにいる
\+                . simp \[hincoming, hempty\]
\+              . simp \[hincoming\]
   | fail => trivial

直前で得た仮定(証明)を使ってゴールを簡約します。

   . by\_cases hempty : self.input.isEmpty
\-    . sorry                                   -- いまここにいる
\+    . simp \[hincoming, hempty\]
\+      sorry
     . simp \[hincoming, hempty\]
   . simp \[hincoming\]

\- ⊢ match
\-     if A.incoming s = Symbol.NT A.startSymbol then
\-       if self.input.isEmpty = true then StepResult.accept else StepResult.fail
\-     else StepResult.error with
\-   | StepResult.progress next => next.SoundnessInvariant input
\-   | StepResult.accept => Symbol.NT A.startSymbol →\* input
\-   | StepResult.fail => True
\-   | StepResult.error => True
\+ ⊢ Symbol.NT A.startSymbol →\* input

これで目標としていた導出関係がゴールに設定されました。 手持ちの材料をながめて、この導出関係を構成できないか考えてみましょう。 これまで何度か行ったように`hinv`を分解して消費済み文字列と証明をとりだしましょう。

hinv : self.SoundnessInvariant input

def Interpreter.SoundnessInvariant
    (self : Interpreter A) (input : List G.Terminal) : Prop :=
  ∃ w, self.stack ⇒ w ∧ input = w ++ self.input

   . simp \[hincoming, hempty\]
\+    obtain ⟨w, hs, hw⟩ := hinv
     sorry

以下の3つが手に入りました。

w  : List G.Terminal
hs : self.stack ⇒ w
hw : input = w ++ self.input

ここで開始記号(非終端記号)からの導出なので`Derives.nonterminal`を使おうかと一瞬思うのですが、それには生成規則(`p : G.ProductionId`)が必要です。 そこで目先を変えて`StackDerives.cons`を眺めます。

inductive StackDerives :
    (stack : List A.NonInitState) → (w : List G.Terminal) → Prop where
  | cons (stack : List A.NonInitState) (s : A.NonInitState)
      (u v : List G.Terminal)
      (hs : StackDerives stack u) (hx : A.incoming s →\* v) :
      StackDerives (s :: stack) (u ++ v)

すると都合のいい`hx`をもった`⇒`の証明があれば、それを分解することで導出関係を取り出せそうです。

hs : self.stack ⇒ w
hstack : self.stack = \[s\]

`StackDerives (s :: stack) (u ++ v)`にあわせるために`hstack`で`hs`の`stack`を書き換えてから分解します。

   obtain ⟨w, hs, hw⟩ := hinv
\-  sorry
\+  rw \[hstack\] at hs
\+  cases hs with
\+  | cons \_ \_ u v hnil hx =>
\+      sorry

そろそろ必要な材料がそろったのではないでしょうか。 導出関係の左辺は書き換えるだけです。

\-- 今のゴール
⊢ Symbol.NT A.startSymbol →\* input

-- 使えそうな材料
hx : A.incoming s →\* v
hincoming : A.incoming s = Symbol.NT A.startSymbol

あとは`v`と`input`を紐づければ良さそうですね。

hw : input = u ++ v ++ self.input
hempty : self.input.isEmpty = true
u v : List G.Terminal
hnil : \[\] ⇒ u

`self.input`は`[]`なので一旦忘れてよくて、`u = []`が示せれば`input = v`になって証明完了です。

ということは`hnil : [] ⇒ u`から`u = []`を示したいのですが……

`⇒`に都合のいい定義がないかみてみると……

inductive StackDerives :
    (stack : List A.NonInitState) → (w : List G.Terminal) → Prop where
  | nil :
      StackDerives \[\] \[\]

あれ、これじゃないですか？

`hnil`がどちらのコンストラクタで作られたかは通常わかりませんが、ここでは`StackDerives [] u`ということがわかっています。 そのため`StackDerives.nil`であることがわかります。 このようなときに`cases hnil`と書くことで`u`を`[]`に確定できます。

   | cons \_ \_ u v hnil hx =>
\+      cases hnil
       sorry

手元でカーソルを動かすことで証明の変化をみることができます。

\- u v : List G.Terminal
\- hnil : \[\] ⇒ u
\- hw : input = u ++ v ++ self.input
\+ v : List G.Terminal
\+ hw : input = \[\] ++ v ++ self.input

無事に`u`を`[]`に確定することができました。

続いて`self.input`も`[]`に書き換えたいのですが、手元にある証明は以下のものです。

hempty : self.input.isEmpty = true

このまま使えてほしいところですが、`simp`で一度簡約します。

   cases hnil
\+  simp at hempty
   sorry

\- hempty : self.input.isEmpty = true
\+ hempty : self.input = \[\]

これで`hw`の書き換えができます。

   simp at hempty
\+  rw \[hempty\] at hw
   sorry

\- hw : input = \[\] ++ v ++ self.input
\+ hw : input = \[\] ++ v ++ \[\]

`[]`をつぶすために`hw`をさらに簡約します。

   rw \[hempty\] at hw
\+  simp at hw
   sorry

\- hw : input = \[\] ++ v ++ \[\]
\+ hw : input = v

改めてゴールと手元にある証明をながめます。

\-- 今のゴール
⊢ Symbol.NT A.startSymbol →\* input

-- 使えそうな材料
hx        : A.incoming s →\* v
hincoming : A.incoming s = Symbol.NT A.startSymbol
hw        : input = v

勝ち確です。

`hx`の左辺を`hincoming`で、右辺を`hw`で書き換えればよいでしょう。

   simp at hw
\+  rw \[hincoming, ← hw\] at hx
   sorry

ここで`←`という記号を使いました。 今回は`input`を`v`に書き換えるのではなく、`v`を`input`に書き換えたいので、`←`を使って等式の書き換えの方向を逆にしています。

\- hx : A.incoming s →\* v
\+ hx : Symbol.NT A.startSymbol →\* input

さいごに`exact`に放り込んで完了です。

   rw \[hincoming, ← hw\] at hx
\-  sorry
\+  exact hx

Q.E.D.

これで`step_invariant`の証明が完了しました。 当初はshiftとreduceについての証明をまとめるつもりでスタートした補題でしたが、受理した場合についてもあわせて証明することができました。 最終的に証明したかったSoundness定理の証明も目前です。

## Soundness定理の証明

いよいよ証明も大詰めです。 舞台を`Invariant.lean`から決戦の地`Theorem.lean`へ移動します。

ここいらでボスの顔を拝んでおきましょう。

theorem soundness
    (h : A.IncomingConsistent)
    (hparse : Interpreter.parse A input fuel = Interpreter.ParseResult.accepted) :
    Symbol.NT A.startSymbol →\* input := by
  sorry

ここまで証明してきた補題のなかでも、これら2つを使っていくことになります。

補題

証明したこと

`Interpreter.initial_invariant`

インタープリターの初期状態でSoundness不変条件が成立する

`Interpreter.step_invariant`

インタープリターが1ステップ処理を進めてもSoundness不変条件が保存される。また受理した場合には開始記号から入力文字列を導出できる

どうみてもインタープリターの実行ステップ数に対する数学的帰納法のために用意したような補題です。 というか、これだけ揃っていればSoundness定理なんて自明に導けるような気がします。

ですが、自明だとおもって今まで何度か痛い目をみています。 それではこの自明な性質をちゃんと証明しておきましょう。

インタープリターの実行ステップ数に対する数学的帰納法を考えるのであれば、明らかに使えそうな変数がありますね。 そうです、実行ステップ数の上限であり、再帰呼び出しのたびに1つずつ減る`fuel`です。

ひとつ注意を。 今回数学的帰納法で仮定するのは「`fuel`が`n`のときに受理するとしたら、開始記号から入力文字列を導出できる」という命題です。 「インタープリターが`n`ステップ実行したときに受理する」という命題ではありませんし、「`fuel`が`n`のときに受理すること」という命題でもありません。

不穏な感じがするので具体例で考えてみましょう。 ある入力文字列をインタープリターがちょうど![ k ](https://chart.apis.google.com/chart?cht=tx&chl=%20k%20)ステップで受理するとします。 このとき`fuel`の値を変えることにどのような意味があるのでしょうか。

`fuel`

インタープリターの実行結果

Soundness定理の証明

![ 0 ](https://chart.apis.google.com/chart?cht=tx&chl=%200%20)

`timeout`

前提が成立しない

![ 1 ](https://chart.apis.google.com/chart?cht=tx&chl=%201%20)

`timeout`

前提が成立しない

![ \\vdots ](https://chart.apis.google.com/chart?cht=tx&chl=%20%5Cvdots%20)

![ \\vdots ](https://chart.apis.google.com/chart?cht=tx&chl=%20%5Cvdots%20)

![ \\vdots ](https://chart.apis.google.com/chart?cht=tx&chl=%20%5Cvdots%20)

![ k-1 ](https://chart.apis.google.com/chart?cht=tx&chl=%20k-1%20)

`timeout`

前提が成立しない

![ k ](https://chart.apis.google.com/chart?cht=tx&chl=%20k%20)

`accepted`

開始記号から入力文字列を導出できることを示す必要がある

![ k+1 ](https://chart.apis.google.com/chart?cht=tx&chl=%20k%2B1%20)

`accepted`

開始記号から入力文字列を導出できることを示す必要がある

![ \\vdots ](https://chart.apis.google.com/chart?cht=tx&chl=%20%5Cvdots%20)

![ \\vdots ](https://chart.apis.google.com/chart?cht=tx&chl=%20%5Cvdots%20)

![ \\vdots ](https://chart.apis.google.com/chart?cht=tx&chl=%20%5Cvdots%20)

`fuel`が![ k ](https://chart.apis.google.com/chart?cht=tx&chl=%20k%20)未満のときは燃料切れになるため、Soundness定理の前提が成立しません。 よってSoundness定理が成立します。

問題は`fuel`が![ k ](https://chart.apis.google.com/chart?cht=tx&chl=%20k%20)以上になったときです。 このときは開始記号から入力文字列を導出できることを示す必要がでてきます。

より具体的に![ k = 4 ](https://chart.apis.google.com/chart?cht=tx&chl=%20k%20%3D%204%20)としてみましょう。 ちょうど4回のステップで初期状態から受理に遷移します。

初期状態
  ↓ progress
途中状態1
  ↓ progress
途中状態2
  ↓ progress
途中状態3
  ↓ accept
受理

ためしに最初の1ステップを取り除いてみます。

途中状態1
  ↓ progress
途中状態2
  ↓ progress
途中状態3
  ↓ accept
受理

途中状態1から処理を開始した場合、`fuel`が3でも受理できることがわかります。

さて、`fuel`についての数学的帰納法を考えると、`fuel`が4のときの証明では`fuel`が3のときの証明を利用できるのでした。 そこで`fuel`が3のときのSoundness定理の証明を、途中状態1からの実行に対して利用することができれば`fuel`が4のときの証明ができそうです。

ここでもう一つ注意を。 途中状態1ではすでに入力文字列の一部を消費しているかもしれません。 ここで本当の意味で任意のインタープリターを考えてしまうと、自由度が高くておそらく証明できない予感がします。

ところで我々が最終的に導出したいのは途中状態1における残りの文字列ではなく、元々の入力文字列です。

そこでSoundness不変条件の出番です。

初期状態でSoundness不変条件が成立することは`Interpreter.initial_invariant`で証明済みです。 また1ステップ処理を進めてもSoundness不変条件が保存されることは`Interpreter.step_invariant`で証明しました。 ということはSoundness不変条件が成り立っている任意のインタープリターを出発点として、脈々とSoundness不変条件を維持し続けているインタープリターの連鎖のようなものを考えることができます。 このような連鎖について、`fuel`以内に受理に至った場合に開始記号から元々の入力文字列を導出できることを証明しておきます。 そうすればあとは、そのような連鎖のうち初期状態から始まるものを取り出すことで、我々がもともと証明したかったSoundness定理が証明できそうです。

再び`fuel`の固定をやめて、ここまでの話を一般化してみましょう。 Soundness不変条件が成立している任意のインタープリターについて、`fuel`が`n`のときにSoundnessが成り立つと仮定します。 このとき`fuel`が`n + 1`の場合について、最初の1ステップの結果に応じて以下のように証明できそうです。

`step`の戻り値

証明の方針

`progress next`

`next`でもSoundness不変条件が成立するので、残りの`fuel`が`n`のときの帰納法の仮定を利用する

`accept`

`Interpreter.step_invariant`によって開始記号から入力文字列を導出できる

`fail`

受理したという前提と矛盾する

`error`

受理したという前提と矛盾する

実際に証明に移りましょう。 今回も一波乱ありそうな気がしますが、これが最後の証明になると信じて……

### Soundness定理の証明(1回目)

 theorem soundness
     (h : A.IncomingConsistent)
     (hparse : Interpreter.parse A input fuel = Interpreter.ParseResult.accepted) :
     Symbol.NT A.startSymbol →\* input := by
\-  sorry
\+  induction fuel with
\+  | zero => sorry
\+  | succ n ih => sorry

まず`zero`のケースですが、これは燃料切れで`parseFix`が`timeout`を返すはずなので`Interpreter.ParseResult.accepted`との矛盾に持ち込んで証明完了にしましょう。

   induction fuel with
\-  | zero => sorry
\+  | zero => simp \[Interpreter.parse, Interpreter.parseFix\] at hparse
   | succ n ih => sorry

続いて`fuel = n + 1`のときです。 `ih`は`n`のときに`soundness`が成り立つという仮定です。

ih :
  Interpreter.parse A input n = Interpreter.ParseResult.accepted →
  Symbol.NT A.startSymbol →\* input

hparse :
  Interpreter.parse A input (n + 1) = Interpreter.ParseResult.accepted

仮定`ih`では`n`、`hparse`では`n + 1`になっています。

先ほど考えた具体例では、4ステップで受理するときに最初の1ステップを取り除くことで残りの3ステップについて考えました。 同様にここでもインタープリターの処理を1ステップ進めてみましょう。

`parse`の実装では、初期状態のインタープリターを構成し、そこから`parseFix`を呼び出しています。

def parse (A : Automaton G) (input : List G.Terminal) (fuel : Nat) : ParseResult :=
  let initial : Interpreter A := { stack := \[\], input := input }
  initial.parseFix fuel

証明でも同様に初期状態のインタープリターを構成し、`step`の戻り値について場合分けをしてみます。

\-  | succ n ih => sorry
\+  | succ n ih =>
\+      let initial : Interpreter A := { stack := \[\], input := input }
\+      change initial.parseFix (n + 1) = Interpreter.ParseResult.accepted at hparse
\+      cases hstep : initial.step with
\+      | progress next =>
\+          simp \[Interpreter.parseFix, hstep\] at hparse
\+          sorry
\+      | accept => sorry
\+      | fail => sorry
\+      | error => sorry

`change`タクティクを使うことで、定義上等しい別の式に書き換えることができます。 ここでは`parse`の定義を踏まえて`hparse`の型を以下のように書き換えています。

\- Interpreter.parse A input (n + 1) = Interpreter.ParseResult.accepted
\+ initial.parseFix (n + 1) = Interpreter.ParseResult.accepted

といっても自由に書き換えができるわけではありません。

\-  change initial.parseFix (n + 1) = Interpreter.ParseResult.accepted at hparse
\+  change initial.parseFix n = Interpreter.ParseResult.accepted at hparse

おかしな書き換えをするとコンパイルエラーになります。

error: 'change' tactic failed, pattern
  initial.parseFix n = Interpreter.ParseResult.accepted
is not definitionally equal to target
  Interpreter.parse A input (n + 1) = Interpreter.ParseResult.accepted

賢い……

`progress`の場合にはさらに`Interpreter.parseFix`と`hstep`を使って`hparse`を簡約します。

まず`Interpreter.parseFix`の定義を展開します。

\- hparse : initial.parseFix (n + 1) = Interpreter.ParseResult.accepted
\+ hparse :
\+   (match initial.step with
\+    | Interpreter.StepResult.progress next => next.parseFix n
\+    | Interpreter.StepResult.accept => Interpreter.ParseResult.accepted
\+    | Interpreter.StepResult.fail => Interpreter.ParseResult.rejected
\+    | Interpreter.StepResult.error => Interpreter.ParseResult.error)
\+   = Interpreter.ParseResult.accepted

いま`cases`による場合分けで`progress next`であることが決まっているので`match`も簡約できます。

hstep : initial.step = Interpreter.StepResult.progress next

  hparse :
\-   (match initial.step with
\-    | Interpreter.StepResult.progress next => next.parseFix n
\-    | Interpreter.StepResult.accept => Interpreter.ParseResult.accepted
\-    | Interpreter.StepResult.fail => Interpreter.ParseResult.rejected
\-    | Interpreter.StepResult.error => Interpreter.ParseResult.error)
\-   = Interpreter.ParseResult.accepted
\+   next.parseFix n = Interpreter.ParseResult.accepted

1ステップ処理を進めたことで`hparse`の型に登場する`fuel`が`n + 1`から`n`になりました。 `ih`が要求する引数の型に登場する`fuel`も`n`なのでした。

ih : Interpreter.parse A input n = Interpreter.ParseResult.accepted → Symbol.NT A.startSymbol →\* input

`fuel`が`n`のときに受理されるという証明が手に入ったので、これを`ih`に渡すことで結論の`Symbol.NT A.startSymbol →* input`の証明を取り出しましょう。

   | progress next =>
       simp \[Interpreter.parseFix, hstep\] at hparse
\-      sorry
\+      exact ih hparse

error: Application type mismatch: The argument
  hparse
has type
  next.parseFix n = Interpreter.ParseResult.accepted
but is expected to have type
  Interpreter.parse A input n = Interpreter.ParseResult.accepted
in the application
  ih hparse

ん？？？

`ih`が要求する引数の型と`hparse`の型を確認します。

\-- ihが要求する引数の型
Interpreter.parse A input n = Interpreter.ParseResult.accepted
-- 比較しやすいようにparseを展開
initial.parseFix n = Interpreter.ParseResult.accepted

-- hparseの型
next.parseFix n = Interpreter.ParseResult.accepted

`ih`が要求する引数

`hparse`

処理を開始するインタープリター

`initial`

`next`

`fuel`

`n`

`n`

戻り値

`accepted`

`accepted`

もしかして`initial`と`next`って型は同じインタープリター(`Interpreter A`)だけど、それだけじゃだめ……?

そうですね。 Leanでは値に依存した型を定義できます。 実はこれまでにも何度か登場していますが、このように値に依存する型を依存型と呼びます。

今回の場合、`initial`と`next`はそれぞれ証明の"型"に登場する"値"です。 これらの値の型が同じ`Interpreter A`であったとしても、それらを使って構成した証明の型まで同じになるとは限りません。

実際、今回は`ih`が要求する引数の型と`hparse`の型が一致していません。

どこかがおかしいはずです。[Soundness定理の証明](#Soundness%E5%AE%9A%E7%90%86%E3%81%AE%E8%A8%BC%E6%98%8E)で最初に考えた証明の方針を思い出しましょう。

> Soundness不変条件が成立している任意のインタープリターについて、`fuel`が`n`のときにSoundnessが成り立つと仮定します。

考えた証明の方針では"任意のインタープリター"と言っています。 ところが今手元にある帰納法の仮定`ih`は、初期状態のインタープリターに対してだけ利用できます。

以前`Interpreter.pop_invariant`の証明でも似たようなことがありました。 そのときは`generalizing`を使ってインタープリターと消費済み文字列を一般化したのでした。

では今回もインタープリターを一般化してしまいましょう。

改めて`soundness`の引数を確認してみます。

theorem soundness
    (h : A.IncomingConsistent)
    (hparse : Interpreter.parse A input fuel = Interpreter.ParseResult.accepted) :
    Symbol.NT A.startSymbol →\* input := by

あれ……

そもそも一般化したいインタープリターが引数にいません。

### parseFixのSoundness

インタープリターの初期化は`parse`の中で行っているのでした。

def parseFix (self : Interpreter A) (fuel : Nat) : ParseResult :=
  match fuel with
  | 0 => ParseResult.timeout
  | n + 1 =>
      match self.step with
      | StepResult.progress next => parseFix next n
      | StepResult.accept => ParseResult.accepted
      | StepResult.fail => ParseResult.rejected
      | StepResult.error => ParseResult.error

def parse (A : Automaton G) (input : List G.Terminal) (fuel : Nat) : ParseResult :=
  let initial : Interpreter A := { stack := \[\], input := input }
  initial.parseFix fuel

一方の`parseFix`は任意のインタープリターを引数にとることができます。 "任意のインタープリター"はここにいました。

先ほどの4ステップで受理する例でいうと、`parseFix`では以下のいずれの実行も表現することができます。

初期状態 → 途中状態1 → 途中状態2 → 途中状態3 → 受理
           途中状態1 → 途中状態2 → 途中状態3 → 受理
                       途中状態2 → 途中状態3 → 受理
                                   途中状態3 → 受理

`parse`はこのうち初期状態から始まるものだけを取り出して利用していると考えることができます。ここでもやはり[Soundness定理の証明](#Soundness%E5%AE%9A%E7%90%86%E3%81%AE%E8%A8%BC%E6%98%8E)で最初に考えた証明の方針を思い出しましょう。

> このような連鎖について、`fuel`以内に受理に至った場合に開始記号から元々の入力文字列を導出できることを証明しておきます。 そうすればあとは、そのような連鎖のうち初期状態から始まるものを取り出すことで、我々がもともと証明したかったSoundness定理が証明できそうです。

我々が考えていた証明をきちんと言語化すると、まず`parseFix`についてSoundnessを証明する必要があるということです。

ということで補題をもうひとつ用意しましょう。

\-theorem soundness
+theorem Interpreter.parseFix\_soundness
\+    (self : Interpreter A)
     (h : A.IncomingConsistent)
\-    (hparse : Interpreter.parse A input fuel = Interpreter.ParseResult.accepted) :
\+    (hparse : self.parseFix fuel = Interpreter.ParseResult.accepted) :
     Symbol.NT A.startSymbol →\* input := by
   sorry

`soundness`をベースに、引数として任意のインタープリターを受け取ることができるようにします。

ただし任意のインタープリターといっても、Soundness不変条件が成立している必要があります。 こちらも前提に追加しておきましょう。

 theorem Interpreter.parseFix\_soundness
     (self : Interpreter A)
     (h : A.IncomingConsistent)
\+    (hinv : self.SoundnessInvariant input)
     (hparse : self.parseFix fuel = Interpreter.ParseResult.accepted) :
     Symbol.NT A.startSymbol →\* input := by
   sorry

`self`がどのような状態になっているかはわかりませんが、結論は`soundness`と同じで`Symbol.NT A.startSymbol →* input`です。 そもそもこの命題には文法の開始記号は登場しますが、インタープリターの初期状態は登場しません。 任意のインタープリターとはいっても制約があり、その制約が`hinv`というかたちで`self`と`input`の関係として与えられています。

では補題を証明していきます。 おおまかな流れは`soundness`と同じです。 まず`fuel`に対する帰納法を用います。 ここで`self`が命題の引数にあるので、`generalizing self`と一般化することができるようになっているのがポイントです。

 theorem Interpreter.parseFix\_soundness
     (self : Interpreter A)
     (h : A.IncomingConsistent)
     (hinv : self.SoundnessInvariant input)
     (hparse : self.parseFix fuel = Interpreter.ParseResult.accepted) :
     Symbol.NT A.startSymbol →\* input := by
\-  sorry
\+  induction fuel generalizing self with
\+  | zero => simp \[Interpreter.parseFix\] at hparse
\+  | succ n ih => sorry

`zero`のときの証明は先ほどとほとんど同じなので説明は割愛します。

問題は`succ`の場合です。 `ih`の型を確認してみましょう。

ih :
  ∀ (self : Interpreter A),
    self.SoundnessInvariant input →
    self.parseFix n = Interpreter.ParseResult.accepted →
    Symbol.NT A.startSymbol →\* input

これを読み下すと、こうなります。

「任意のインタープリター`self`について、`input`とのあいだにSoundness不変条件が成立しているものとする。`fuel`を`n`としてインタープリターの処理を開始し受理に至るのであれば、開始記号から`input`を導出できる。」

よさそうです。

実はこの命題には「`self`がもともと`input`を与えられて処理を開始したインタープリターである」とは書いてないのですが、この話をするとおそらく混乱するので、いったん読み飛ばしてください。

証明を続けます。 `soundness`と同様に`step`の戻り値について場合分けを行います。

   induction fuel generalizing self with
   | zero => simp \[Interpreter.parseFix\] at hparse
\-  | succ n ih => sorry
\+  | succ n ih =>
\+      cases hstep : self.step with
\+      | progress next => sorry
\+      | accept => sorry
\+      | fail => sorry
\+      | error => sorry

今回はインタープリターが引数として渡されていて、`hparse`のなかにも入っているので`let initial : Interpreter A :=`や`change`は不要です。

#### progressの場合

先ほどと同様に`hparse`を簡約します。

   cases hstep : self.step with
\-  | progress next => sorry
\+  | progress next =>
\+      simp \[Interpreter.parseFix, hstep\] at hparse
\+      sorry
   | accept => sorry
   | fail => sorry
   | error => sorry

\- hparse : self.parseFix (n + 1) = Interpreter.ParseResult.accepted
\+ hparse : next.parseFix n = Interpreter.ParseResult.accepted

さて、先ほどはここで`ih`に`hparse`を渡そうとして失敗したのでした。 はたして今回はどうでしょうか。

ih :
  ∀ (self : Interpreter A),
    self.SoundnessInvariant input →
    self.parseFix n = Interpreter.ParseResult.accepted →
    Symbol.NT A.startSymbol →\* input

`ih`の第1引数には`next`を渡します。

ih next :
  next.SoundnessInvariant input →
  next.parseFix n = Interpreter.ParseResult.accepted →
  Symbol.NT A.startSymbol →\* input

今度は`ih next`が要求する第2引数の型と`hparse`の型が一致しているので進めそうです。

`ih next`が要求する引数の型

手元にある証明

`next.SoundnessInvariant input`

?

`next.parseFix n = Interpreter.ParseResult.accepted`

`hparse`

残りは`next.SoundnessInvariant input`がほしいのですが、これは`Interpreter.step_invariant`でつくれるはずです。

theorem Interpreter.step\_invariant
    (self : Interpreter A) (input : List G.Terminal)
    (h : A.IncomingConsistent)
    (hinv : self.SoundnessInvariant input) :
    match self.step with
    | Interpreter.StepResult.progress next => next.SoundnessInvariant input
    | Interpreter.StepResult.accept => Symbol.NT A.startSymbol →\* input
    | Interpreter.StepResult.fail => True
    | Interpreter.StepResult.error => True := by

必要な引数はすべて`Interpreter.parseFix_soundness`の引数として与えられています。 つづく`accept`の場合にも利用できそうなので、`cases`による場合分けの前に用意しておきましょう。

   | succ n ih =>
\+      have hs := Interpreter.step\_invariant self input h hinv
       cases hstep : self.step with
       | progress next =>
           simp \[Interpreter.parseFix, hstep\] at hparse
           sorry

`hs`の型は以下のようになっています。

hs :
  match self.step with
  | Interpreter.StepResult.progress next => next.SoundnessInvariant input
  | Interpreter.StepResult.accept => Symbol.NT A.startSymbol →\* input
  | Interpreter.StepResult.fail => True
  | Interpreter.StepResult.error => True

そのため`cases`のあとであれば`hstep`をつかって簡約することができますね。

   | progress next =>
       simp \[Interpreter.parseFix, hstep\] at hparse
\+      simp \[hstep\] at hs
       sorry

  hs :
\-   match self.step with
\-   | Interpreter.StepResult.progress next => next.SoundnessInvariant input
\-   | Interpreter.StepResult.accept => Symbol.NT A.startSymbol →\* input
\-   | Interpreter.StepResult.fail => True
\-   | Interpreter.StepResult.error => True
\+   next.SoundnessInvariant input

先ほどの表がこれで埋まります。

`ih next`が要求する引数の型

手元にある証明

`next.SoundnessInvariant input`

`hs`

`next.parseFix n = Interpreter.ParseResult.accepted`

`hparse`

これで`ih`から`Symbol.NT A.startSymbol →* input`の証明が取り出せます。

   | progress next =>
       simp \[Interpreter.parseFix, hstep\] at hparse
       simp \[hstep\] at hs
\-      sorry
\+      exact ih next hs hparse

#### acceptの場合

`progress`の場合と同様に`hstep`で`hs`を簡約します。

\-  | accept => sorry
\+  | accept =>
\+      simp \[hstep\] at hs
\+      sorry

  hs :
\-   match self.step with
\-   | Interpreter.StepResult.progress next => next.SoundnessInvariant input
\-   | Interpreter.StepResult.accept => Symbol.NT A.startSymbol →\* input
\-   | Interpreter.StepResult.fail => True
\-   | Interpreter.StepResult.error => True
\+   Symbol.NT A.startSymbol →\* input

これはまさしくほしかったものなので、これで証明完了です。

   | accept =>
       simp \[hstep\] at hs
\-      sorry
\+      exact hs

`Interpreter.step_invariant`の結論に`match`を使っておいたのが地味に便利です。

#### failとerrorの場合

これは受理しているという前提と矛盾するので、矛盾を指摘しておわりです。

\-  | fail => sorry
\-  | error => sorry
\+  | fail => simp \[Interpreter.parseFix, hstep\] at hparse
\+  | error => simp \[Interpreter.parseFix, hstep\] at hparse

`Interpreter.parseFix_soundness`の証明は完了です。

### Soundness定理の証明(2回目)

やっとここまで来れました。

RPGなんかでもラスボスを倒す前に中ボスがでてくるのはお約束なので、よしとしましょう。

今度こそSoundness定理を証明します。

あらためて証明したい定理はこちら。

theorem soundness
    (h : A.IncomingConsistent)
    (hparse : Interpreter.parse A input fuel = Interpreter.ParseResult.accepted) :
    Symbol.NT A.startSymbol →\* input := by
  sorry

今回あたらしく手に入れた補題はこう。

theorem Interpreter.parseFix\_soundness
    (self : Interpreter A)
    (h : A.IncomingConsistent)
    (hinv : self.SoundnessInvariant input)
    (hparse : self.parseFix fuel = Interpreter.ParseResult.accepted) :
    Symbol.NT A.startSymbol →\* input := by

結論がおなじなので、うまいこと`parseFix_soundness`を呼び出せれば完了です。 まずは`self`に相当する初期状態のインタープリターを用意します。

 theorem soundness
     (h : A.IncomingConsistent)
     (hparse : Interpreter.parse A input fuel = Interpreter.ParseResult.accepted) :
     Symbol.NT A.startSymbol →\* input := by
\+  let initial : Interpreter A := { stack := \[\], input := input }
   sorry

`(h : A.IncomingConsistent)`については`soundness`の引数`h`をそのまま渡せばいいでしょう。

`(hinv : self.SoundnessInvariant input)`つまり`(hinv : initial.SoundnessInvariant input)`については、初期状態のインタープリターなので`initial_invariant`という補題が使えます。

theorem Interpreter.initial\_invariant
    (A : Automaton G) (input : List G.Terminal) :
    ({ stack := \[\], input := input } : Interpreter A).SoundnessInvariant input :=
  ⟨\[\], StackDerives.nil (A := A), rfl⟩

   let initial : Interpreter A := { stack := \[\], input := input }
\+  have hinv := Interpreter.initial\_invariant A input
   sorry

`(hparse : self.parseFix fuel = Interpreter.ParseResult.accepted)`についても`soundness`の引数`hparse`をそのまま渡せばいいでしょう。

これで引数はすべてそろったはずです……

   let initial : Interpreter A := { stack := \[\], input := input }
   have hinv := Interpreter.initial\_invariant A input
\-  sorry
\+  exact Interpreter.parseFix\_soundness initial h hinv hparse

やったか?

コンパイルも通るようなので証明完了です。

せっかくなので`soundness`の証明全体を載せておきましょう。

theorem soundness
    (h : A.IncomingConsistent)
    (hparse : Interpreter.parse A input fuel = Interpreter.ParseResult.accepted) :
    Symbol.NT A.startSymbol →\* input := by
  let initial : Interpreter A := { stack := \[\], input := input }
  have hinv := Interpreter.initial\_invariant A input
  exact Interpreter.parseFix\_soundness initial h hinv hparse

3行じゃねぇか……

そういえば先ほど`parseFix_soundness`について議論しているときに読み飛ばしてもらった話がありました。

> 実はこの命題には「`self`がもともと`input`を与えられて処理を開始したインタープリターである」とは書いてないのですが、この話をするとおそらく混乱するので、いったん読み飛ばしてください。

今ならこの謎の答えもわかるでしょう。 `parseFix_soundness`の外側で我々の手で`input`を与えられて処理を開始するインタープリターを構成していたのでした。

これでSoundness定理の証明は完了です。

ところでこの長い長い長い証明のあいだ、ずっと引数として受け取るだけで済ませてきたものがあります。

h : A.IncomingConsistent

この証明はどこからくるのでしょうか。

つづく……?

## ところで、この構文解析表って正しそうですか？

久しぶりに出発地であった`Example.lean`に戻りましょう。

これまで任意の文法とオートマトンについて議論してきましたが、ここからは記事の冒頭で定義した具体的な文法とオートマトンについて考えます。

今回の実装では![ incoming ](https://chart.apis.google.com/chart?cht=tx&chl=%20incoming%20)関数も外からparser generatorによって与えられるという形にしています。 そのため`actionTable`や`gotoTable`といった他のオートマトンの要素と整合しているかについてチェックをする必要があります。

def A : Automaton G where
  incoming
    | s1  => T Terminal.number
    | s2  => T Terminal.lparen
    | s3  => NT line
    ...

  actionTable
    | init,        some Terminal.number => shift s1
    ...
    | \_,           \_                    => fail

  gotoTable
    | init,        line   => some s3
    ...
    | \_,           \_      => none

たとえば`actionTable`の最初のエントリーをみてみましょう。

| init, some Terminal.number => shift s1

初期状態で`NUMBER`をshiftすると状態1に遷移します。 ここで状態1に対する![ incoming ](https://chart.apis.google.com/chart?cht=tx&chl=%20incoming%20)関数の定義をみてみると

| s1 => T Terminal.number

ちゃんと![ incoming(s1) = NUMBER ](https://chart.apis.google.com/chart?cht=tx&chl=%20incoming%28s1%29%20%3D%20NUMBER%20)になっています。

では`gotoTable`の最初のエントリーについてはどうでしょうか。

| init, line => some s3

| s3 => NT line

こちらも問題なさそうです。 あとはこれをすべてのエントリーについて確認すればよいわけです。

`IncomingConsistent`の定義も再掲しておきましょう。

def Automaton.IncomingConsistent {G : Grammar} (A : Automaton G) : Prop :=
  (∀ (state : State A.NonInitState)
     (t : G.Terminal)
     (s : A.NonInitState),
    A.actionTable state (some t) = Action.shift s →
    A.incoming s = Symbol.T t) ∧
  (∀ (state : State A.NonInitState)
     (nt : G.NonTerminal)
     (s : A.NonInitState),
    A.gotoTable state nt = some s →
    A.incoming s = Symbol.NT nt)

いままで所与のものとしてあつかってきましたが、今回は証明の対象です。 具体的なオートマトンに関する定理なので、オートマトンの定義と同じ`Example.lean`に記述します。

theorem incoming\_consistent : A.IncomingConsistent := by
  sorry

証明すべき命題はshiftに関する整合性とgotoに関する整合性の論理積(`∧`)なので、`And.intro`を使って2つに分けます。

 theorem incoming\_consistent : A.IncomingConsistent := by
\-  sorry
\+  apply And.intro
\+  . sorry
\+  . sorry

### shiftに関する整合性

まずは左側の命題です。

∀ (state : State A.NonInitState)
  (t : G.Terminal)
  (s : A.NonInitState),
  A.actionTable state (some t) = Action.shift s →
  A.incoming s = Symbol.T t

`intro`というタクティクを使って引数に名前をつけていきます。

   apply And.intro
\-  . sorry
\+  . intro state t s hshift
\+    sorry
   . sorry

それぞれの型はこんなかんじです。

state : State A.NonInitState
t : G.Terminal
s : A.NonInitState
hshift : A.actionTable state (some t) = Action.shift s

ゴールはこう。

⊢ A.incoming s = Symbol.T t

すべての状態`state`、すべての終端記号`t`、初期状態以外のすべての状態`s`について考える必要がありますが、いうてたかだか有限個です。 全部場合分けをすればいいでしょう。

`state`は初期状態とそれ以外に分解できます。

   . intro state t s hshift
\-    sorry
\+    cases state with
\+    | init => sorry
\+    | nonInit q => sorry

まずは初期状態の場合です。 さらに終端記号について場合分けをします。

\-  | init => sorry
\+  | init =>
\+      cases t with
\+      | number => sorry
\+      | plus => sorry
\+      | lparen => sorry
\+      | times => sorry
\+      | rparen => sorry
\+      | nl => sorry

#### NUMBERの場合

先ほどみたこういうケースです。

| init, some Terminal.number => shift s1

このとき`hshift`の型は以下のようになっています。

hshift : A.actionTable init (some Terminal.number) = Action.shift s

`actionTable`のエントリーを実際にみてみると`shift s1`になっています。

actionTable
  | init,        some Terminal.number => shift s1

なので

hshift : Action.shift s1 = Action.shift s

`cases`を使って等式の証明`hshift`を分解します。

\-  | number => sorry
\+  | number =>
\+      cases hshift
\+      sorry

`Action.shift s1 = Action.shift s`が成立しているので、`s`は`s1`に決まります。 あわせてゴールも変化します。

\- ⊢ A.incoming s = Symbol.T Terminal.number
\+ ⊢ A.incoming s1 = Symbol.T Terminal.number

これは`incoming`の定義から明らかですね。

incoming
  | s1  => T Terminal.number

   | number =>
       cases hshift
\-      sorry
\+      rfl

#### '+'の場合

続いて初期状態で`'+'`をshiftするケースですが、初期状態で`'+'`をshiftすることなんてあるんでしょうか。 `actionTable`の定義を確認すると、この場合は`fail`です。

actionTable
  | init,        some Terminal.number => shift s1
  | init,        some Terminal.lparen => shift s2
  ...
  | \_,           \_                    => fail

ということは`hshift`の型に登場する`actionTable`の定義を展開すると以下のようになります。

hshift : Action.fail = Action.shift s

明らかに矛盾しています。

\-  | plus => sorry
\+  | plus => cases hshift

矛盾を導いたので証明完了です。

#### 残りの場合

あとはこれを高々有限回やるだけですが、さすがにちょっと面倒です。

`actionTable`の戻り値

証明に必要な操作

`shift`

`cases hshift`のあとに`rfl`

`shift`以外

`cases hshift`

`NUMBER`と`'+'`のケースでは`cases hshift`を実行して、ゴールが残っていたら`rfl`を実行しました。 この操作をまとめて書いてすべてのケースに対して実行したいです。

こういうときに便利なのが`<;>`です。 これは2つのタクティクを組み合わせるための演算子です。 左側のタクティクを実行して生成されたすべてのゴールに対して、右側のタクティクを実行します。

\-  | init =>
\-      cases t with
\-      | number =>
\-          cases hshift
\-          rfl
\-      | plus => cases hshift
\-      | lparen => sorry
\-      | times => sorry
\-      | rparen => sorry
\-      | nl => sorry
\+  | init => cases t <;> cases hshift <;> rfl

`nonInit`の場合も同様に書くことができます。

   cases state with
   | init => cases t <;> cases hshift <;> rfl
\-  | nonInit q => sorry
\+  | nonInit q => cases q <;> cases t <;> cases hshift <;> rfl

これですべての組み合わせについて証明ができました。

### gotoに関する整合性

こちらもやることはまったく同じです。 終端記号のかわりに非終端記号について場合分けをします。

\-  . sorry
\+  . intro state nt s hgoto
\+    cases state with
\+    | init => cases nt <;> cases hgoto <;> rfl
\+    | nonInit q => cases q <;> cases nt <;> cases hgoto <;> rfl

これで`incoming_consistent`の証明が完了しました。

ということは……?

### Soundness定理の適用

`incoming_consistent`の証明が手に入りました。 あとは`soundness`に`incoming_consistent`を渡すだけです。 与えられた構文解析表についてSoundnessが成り立つことはもはや自明でしょう。

今度こそ自明だと思います。

念のため証明しておきます。

`Example.lean`に`Theorem.lean`をimportしておきましょう。

 import Soundness.Interpreter
 import Soundness.Invariant
+import Soundness.Theorem

今回証明したい定理は以下の通りです。

theorem example\_soundness
    (input : List G.Terminal)
    (fuel : Nat)
    (hparse : Interpreter.parse A input fuel = Interpreter.ParseResult.accepted) :
    Symbol.NT A.startSymbol →\* input := by
  sorry

`soundness`との違いは文法`G`とオートマトン`A`が具体的な値に決まっていることと、前提から`A.IncomingConsistent`がなくなったことです。

入力文字列`input`と`fuel`については任意の値をとることができます。

では証明しましょう。

 theorem example\_soundness
     (input : List G.Terminal)
     (fuel : Nat)
     (hparse : Interpreter.parse A input fuel = Interpreter.ParseResult.accepted) :
     Symbol.NT A.startSymbol →\* input := by
\-  sorry
\+  exact soundness incoming\_consistent hparse

予想通り`soundness`に当てはめるだけでした。

> 「もとの文法はこういう文法なんですが、ここにある構文解析表って『正しい』と思いますか？」と。

最初の質問からずいぶんと長い時間がたっている気がしますが、いまなら胸を張ってこう答えられます。

「Soundnessについては大丈夫です」

## おわりに

論文の定義する「正しい」parserが満たすべき三つの性質を振り返ってみましょう。

1.  Soundness (parserが文字列を受理したなら、その文字列は文法![ G ](https://chart.apis.google.com/chart?cht=tx&chl=%20G%20)に属すること)
2.  Safety (内部でエラーが起こらないこと)
3.  Completeness (文法![ G ](https://chart.apis.google.com/chart?cht=tx&chl=%20G%20)に属するすべての文字列を受理すること)

今回はこのうちSoundnessの証明をしました。

どうやら先は長そうです。

### 何を保証できるのか、どこまで保証できるのか

自分がつくっているparser generatorとLeanなどによる実装の世界をどうやってつなぐのか。 そしてそれらをつないだときに何が保証されて、何は保証されないのか、実際のところ定理証明系はどのくらい有効なのか。 これは定理証明系に興味をもったときに気になるポイントの一つではないでしょうか。

はじめてLeanで証明を書いてみて、「ドメインと設計による……」という身もふたもない感想を持ちました。 しかし今回の証明や実装、parser generatorという領域に関していえば、かなり使えるのではないかという感触をもちました。

まずは今回実装したものをファイルごとに整理してみましょう。 役割ごとに分類をすると以下のようなグループに分けることができます。

-   文法やインタープリターといったドメインを表現するためのモデル
    -   検証の対象を表したモデル
        -   `Grammar.lean`
        -   `Automaton.lean`
    -   検証の対象からは独立したモデル
        -   `Interpreter.lean`
-   定理や補題などに関するもの
    -   `Theorem.lean`
    -   `Invariant.lean`
-   実際に検証したい文法とオートマトン
    -   `Example.lean`

もともとの目的は文法とオートマトンが与えられて、そのオートマトンが正しいかどうかを判定したいというものでした。 そのため文法とオートマトンを表現するためのモデルとして`Grammar.lean`と`Automaton.lean`が必要です。 そしてparserに関する定理を示すためにオートマトンを実行するモデルとして`Interpreter.lean`が必要になりました。

自分の手で証明などを確認するために補題をあつめた`Invariant.lean`を用意し、一番大きな定理である`soundness`を定義して証明する場所として`Theorem.lean`を用意しました。

実際に検証したい具体的な文法とオートマトンを表現するための場所として`Example.lean`を用意しました。 与えられたオートマトンに`soundness`が成り立つことを示すために`theorem example_soundness`を定義して証明したのもこのファイルです。

ここから2つのアプローチが思い付きます。 なお以下ではSoundnessだけでなくSafetyやCompletenessについても同様に証明できたものとして話を進めます。

#### アプローチ1: parser generatorからExample.leanを出力する

1つは`Example.lean`相当のものをお手元のparser generatorから出力して、Leanでコンパイルをして`theorem example_soundness`相当の定理が証明できることを確かめるという方法です。

`Example.lean`はご覧のようにparser generatorから簡単に出力することができる構造をしています。

inductive Terminal where
  | number -- NUMBER
  | plus   -- '+'
  ...
  | nl     -- NL

abbrev G : Grammar where
  prod
    | r1 => ⟨line,   \[T Terminal.nl, NT expr\]⟩                         -- line   → expr NL
    ...
    | r7 => ⟨factor, \[T Terminal.rparen, NT expr, T Terminal.lparen\]⟩  -- factor → '(' expr ')'

def A : Automaton G where
  incoming
    | s1  => T Terminal.number
    ...
    | s13 => NT factor

  actionTable
    | init,        some Terminal.number => shift s1
    | init,        some Terminal.lparen => shift s2
    ...
    | \_,           \_                    => fail

  gotoTable
    | init,        line   => some s3
    ...
    | \_,           \_      => none

またその証明もリファクタリングをしたおかげで、文法ファイルの変更の影響をうけないようになっています。

theorem example\_soundness
    (input : List G.Terminal)
    (fuel : Nat)
    (hparse : Interpreter.parse A input fuel = Interpreter.ParseResult.accepted) :
    Symbol.NT A.startSymbol →\* input := by
  exact soundness incoming\_consistent hparse

この場合は`Grammar.lean`や`Interpreter.lean`が十分に現実的なモデルになっているという前提を置いたうえで、次のような点が保証されます。

-   オートマトンが文法と整合しているかどうか
-   定理が正しいこと

一方以下の点は保証されていません。

-   parser generatorが正しく`Example.lean`を生成しているかどうか
-   最終的にparser generatorが用意したインタープリターで実行する場合は、そのインタープリターの正しさ
-   なにをもって「正しい」とするかの定義
-   `Interpreter.lean`などのモデルが十分にドメインを反映できているか

しかしparser generatorに正しく`Example.lean`を生成させるのは、正しいオートマトンをつくることに比べれば簡単なはずです。 またドメインを反映できているかについていえば、parserやオートマトンはわりと分がいいジャンルだと思います。 教科書によくある典型的な定義というものが存在しているからです。 実際は文法ファイルの文法が拡張されていたり、アクションのなかでlexerやparserに影響するコードが実行されていたりするので、全く苦労がないとは言えませんが、それでもメンタルモデルが構築しやすいジャンルだと言えるでしょう。

#### アプローチ2: 文法やオートマトンに求められる性質だけを検証する

定理`soundness`の証明の構造はおおざっぱに3つにまとめられます。

1.  文法やオートマトンが満たすべき性質を明らかにする
2.  二項関係や不変条件を定義する
3.  様々な補題などを証明して、1の性質が満たされると`soundness`が成り立つことを証明する

ところでparser generatorからすると2と3を前提に、自分で1をチェックすることでその恩恵を受けることもできます。 `soundness`の場合であれば、オートマトンと![ incoming ](https://chart.apis.google.com/chart?cht=tx&chl=%20incoming%20)が整合していることが示せればいいわけです。 そしてそれはLeanでなくてもチェックすることができます。

states.states.each do |state|
  \# shiftに関する整合性
  grammar.terms.each do |t|
    s = machine.action(state.id, t.number)
    next unless s.positive? \# shift

    raise "inconsistent incoming" unless incoming.fetch(s) == t.number
  end

  \# gotoに関する整合性
  state.nterm\_transitions.each do |transition|
    nt = transition.next\_sym
    s = machine.goto(state.id, nt.number)

    raise "inconsistent incoming" unless incoming.fetch(s) == nt.number
  end
end

このコードが正しいことは別途テストなどの方法で確認する必要はありますが、自分でLeanによる証明などを持つ必要はなくなります。

ではどっちのアプローチのほうがよいのでしょうか。

私としては1番のアプローチのほうがよいと思っています。

-   parser generatorを進化させるときに、必要に応じて手元の証明やモデルも更新できる
-   論文を読むだけではわからない行間であっても、手元の証明やモデルをいじることでわかるようになる(ことがある)
-   parser generatorに何かを実装するまえに抽象的に実験できる(気がする)
-   普段と違うプログラミング言語で遊ぶと楽しい

なんだか個人的な理由が多いような気もしますが、今の時代モチベーションが大切ということで。

### Soundnessにはまだ続きがある

今回実装するにあたってSafetyとCompleteness以外にも省略した要素があります。 それはsemantic valueとsemantic actionに関する証明です。

なんと驚くべきことに論文ではsemantic valueとsemantic actionについても証明の範囲に取り込んでいます。

論文の[3.1 Soundness](https://gallium.inria.fr/~fpottier/publis/jourdan-leroy-pottier-validating-parsers.pdf#page=8)には以下のように書かれています(拙訳、抜粋)。

> より正確には、parserが![ w ](https://chart.apis.google.com/chart?cht=tx&chl=%20w%20)を受理し、semantic value ![ v ](https://chart.apis.google.com/chart?cht=tx&chl=%20v%20)を生成したならば、![ v ](https://chart.apis.google.com/chart?cht=tx&chl=%20v%20)は開始記号![ S ](https://chart.apis.google.com/chart?cht=tx&chl=%20S%20)から![ w ](https://chart.apis.google.com/chart?cht=tx&chl=%20w%20)へのこの導出に対応するsemantic valueである。

論文ではここまで証明しています。

### 今後の展望

実際に実装をはじめてみるとなかなか面白いもので、自分の手元で好きにいじれるモデルと証明がほしくなってくるものです。 そこで今後実装していきたい機能などを書き出して、今回のお話を終わりたいと思います。

-   残り2つSafetyとCompletenessを証明する
-   Lramaから`Example.lean`相当のファイルを生成できるようにする
-   semantic actionについても検証できるようにする
-   `%left`、`%prec`やParameterizing rulesなど実際の文法ファイルに存在する機能を`Grammar.lean`に実装する
-   ローカル変数テーブルの管理など実質スタックで管理しているデータ構造について検証できるようにする

今年一年、大変お世話になりました。 どうぞ良いお年をお迎えください。

かねこ

* * *

1.  Jacques-Henri Jourdan, François Pottier, Xavier Leroy, [Validating LR(1) Parsers](https://gallium.inria.fr/~fpottier/publis/jourdan-leroy-pottier-validating-parsers.pdf), ESOP 2012.[↩](#fnref:1)
2.  実は「合致していない」と回答してくれるという性質は暗黙に停止性を要求しているのですが、本記事で取り上げる論文ではparserの停止性は保証していません。正確に「正しい」を定義することの難しさを表すよい例だと思ったので、校正で指摘を受けたうえであえて修正していません。[↩](#fnref:2)
3.  本記事では[CompCert 3.5に含まれるMenhirLib](https://github.com/AbsInt/CompCert/tree/v3.5/cparser/MenhirLib)を参考にしています。[↩](#fnref:3)
4.  本記事ではLean 4.36.0を使用しています。[↩](#fnref:4)
5.  ここで定義する機構は具体的なparserから離れた抽象的な機械をイメージしています。そのためparserという用語を避け、インタープリターと呼ぶことにします。[↩](#fnref:5)
6.  parserの実行ステップ数の上限のことを`fuel`(燃料)と呼びます。もとの論文でも`fuel`と呼ばれています。[↩](#fnref:6)
7.  Leanでは`sorry`を使うことで証明を後回しにすることができます。警告は出ますが、コンパイルは通ります。もちろん最終的にはすべての`sorry`を取り除く必要があります。[↩](#fnref:7)
8.  世の中には2種類の言語があります。自分で演算子を追加できる言語とそうでない言語です。[↩](#fnref:8)
9.  reduceのときにスタックからpopする順番にあわせて生成規則の右辺を逆順に保持しています。ここでは文法上の導出関係を考えているので、`reverse`を使ってもとの順番に戻しています。[↩](#fnref:9)
10.  図ではスタックのトップを右端にしていますが、数式ではLeanの実装にあわせてリストの先頭をスタックのトップとしています。[↩](#fnref:10)
11.  先ほどと同様に図と数式ではスタックの向きが逆になっています。[↩](#fnref:11)
12.  Leanでは命題![ P ](https://chart.apis.google.com/chart?cht=tx&chl=%20P%20)、![ Q ](https://chart.apis.google.com/chart?cht=tx&chl=%20Q%20)について、![ P \\to Q ](https://chart.apis.google.com/chart?cht=tx&chl=%20P%20%5Cto%20Q%20)の証明は![ P ](https://chart.apis.google.com/chart?cht=tx&chl=%20P%20)の証明を引数として受け取り![ Q ](https://chart.apis.google.com/chart?cht=tx&chl=%20Q%20)の証明を返す関数になります。詳しくはLean公式の入門書[Theorem Proving in Lean 4 —— 3.1. Propositions as Types](https://lean-lang.org/theorem_proving_in_lean4/Propositions-and-Proofs/#propositions-as-types)を参照してください。[↩](#fnref:12)
13.  ここではLeanにならって![ 0 ](https://chart.apis.google.com/chart?cht=tx&chl=%200%20)も自然数に含めることにします。[↩](#fnref:13)
14.  Leanの公式入門書[Functional Programming in Lean —— Induction on Other Datatypes](https://lean-lang.org/functional_programming_in_lean/Interlude___-Tactics___-Induction___-and-Proofs/#induction-other-types)も参照してください。[↩](#fnref:14)
15.  このお話はそもそも構文解析表が文法を正しく表しているかという問題に厳密に回答しようとしたところから始まったことを思い出してください。[↩](#fnref:15)