---
title: "複数の処理がつながるゲームロジックを、イベント駆動で設計した話"
source: "https://developers.cyberagent.co.jp/blog/archives/68119/"
publishedDate: "2026-12-18"
category: "frontend"
feedName: "CyberAgent Developers Blog"
author: "Kenty"
---

## はじめに

こんにちは。株式会社アプリボットでバックエンドエンジニアをしている kenty です。

ソーシャルゲームでは、1つの操作が、裏でいくつもの処理につながっています。ステージクリアを例にすると、プレイヤーの画面では1回のタップで済みます。その裏で、報酬の付与、経験値の加算、レベルアップ、ステージの解放が、決まった順番で動いています。

この記事では、こうした処理の連鎖を、「ステージをクリアした」という出来事をイベントとして発行し、各ロジックがそれを受け取って動く、という形で設計した話を紹介します。

## 目次

-   [はじめに](#はじめに)
-   [背景](#背景)
-   [設計の考え方](#設計の考え方)
    -   [コマンドとイベントの違い](#コマンドとイベントの違い)
-   [イベントで連鎖を処理する仕組み](#イベントで連鎖を処理する仕組み)
    -   [設計の全体像](#設計の全体像)
    -   [イベント連鎖の処理](#イベント連鎖の処理)
    -   [拡張のしやすさ](#拡張のしやすさ)
-   [さいごに](#さいごに)

## 背景

ステージクリアの例のように、1つの出来事は、別の出来事を生みます。クリアが報酬の付与を、経験値の加算がレベルアップを、レベルアップがステージの解放を呼ぶように、連鎖は一段では終わりません。

プレイヤーは、操作の直後に結果を画面で見ます。そのため、連鎖で起きた変化は、同じリクエストのレスポンスへ同期的に反映する必要があります。結果を非同期に別の経路で返すと、画面の表示と実際の状態がずれてしまいます。

ゲームは運営を続けるあいだ、機能が増え続けます。新しい機能は、すでに起きた出来事をきっかけにしたくなります。たとえば、ステージクリアをきっかけに、連続クリアのボーナスを足したい、といった具合です。

このような事情のもとで、ロジック同士が直接呼び合う作りにすると、次の問題が起きます。

1つ目は、密結合です。呼び出し元が後続のすべてのロジックに依存するため、後続が増えるたびに、クリアの処理を変更しなければなりません。Service同士の依存はドメインをまたいで広がり、結合度が上がります。

2つ目は、実行順序と終了条件が定まらないことです。あるロジックの結果から別の出来事が生まれると、どこまで実行するのかが分からなくなります。

3つ目は、「最後に1回だけ」実行したいロジックを置く場所がないことです。一連の処理の最終状態を見て集計するような処理が、出来事のたびに呼ばれるロジックと、同じ扱いになってしまいます。

そこで、次の5つを満たす設計にしました。

-   出来事を起こす側が、その後の処理を気にしなくてよいこと
-   同じリクエストの中で、順番に確実に処理できること
-   新しい出来事が起きなくなるまで処理を続け、終わらなければ気づけること
-   出来事には事実だけを入れ、最後の処理は1回だけ実行されること
-   出来事を溜めるキューを、トランザクションごとに用意すること

## 設計の考え方

これらを満たすために、イベント駆動を使います。

イベント駆動は、システム内で「何かが起きた」という事実（出来事）をイベントとして発行し、そのイベントに関心のある処理が購読して反応する設計です。

たとえば、ステージをクリアした処理は `StageCleared` というイベントを発行します。報酬の付与や経験値の加算は、そのイベントを受け取って動きます。経験値が増えてレベルが上がると、今度は `LevelRaised` というイベントが発行され、ステージの解放などがそれを受け取って動きます。発行側は、どの処理が反応するかを知りません。

![direct\_vs\_event\_v2.png](https://developers.cyberagent.co.jp/blog/wp-content/uploads/2026/12/direct_vs_event_v2_v2.png)

状態を変更する処理と、その状態変化をきっかけに動く処理を分離できることが、イベント駆動を採用する大きな理由です。

イベント駆動と聞くと非同期処理を想像するかもしれませんが、今回の目的は処理を非同期にすることではありません。イベントは外部のメッセージ基盤には送らず、トランザクションごとのメモリ上のキューに積みます。処理は同期的に行い、発行側と購読側は互いを知らない形にします。

Serviceは起きた事実をイベントとして発行するだけで、別ドメインのServiceを直接呼びません。たとえば、ステージクリアの処理を担うServiceは、クリアの事実を `StageCleared` として発行します。新しい機能は、そのイベントを購読する形で足します。

混同しやすいものに、コマンドがあります。コマンドは「報酬を付与せよ」のように、相手に処理を頼むメッセージです。この設計では、コマンドはキューに入れません。

### コマンドとイベントの違い

観点

コマンド

イベント

意味

相手に処理を依頼する

すでに起きた事実を伝える

名前の形

命令形（〜する、〜せよ）

過去形（〜した）

送り手の前提

誰が処理するかを知っている

誰が反応するかを知らない

受け手の数

原則1つ

0人でも、複数人でもよい

実行されたかの責任

送り手が気にする

送り手は気にしない（受け手が自分で反応する）

コマンドをキューに入れると、まず送り手が受け手を知ることになります。「報酬を付与せよ」と書けば、送り手は報酬の処理を知っていなければなりません。後から別の処理を加えたくなったときも、送り手を書き換える必要があります。また、依頼した処理が実行されたかどうかを、送り手は把握できません。送り手は「誰かがやってくれるはず」と投げっぱなしにするため、受け手が実行しなかったときに気づけないからです。

さらに、依頼は受け手が1つだという前提で作られます。最初は1つの処理でも、後で同じ依頼に別の処理を反応させたくなると、設計を作り直すことになります。失敗したときの扱いも曖昧になります。依頼は、失敗したときに誰がどう戻すかを送り手が決めなければなりません。一方、事実として発行されたイベントなら、起きたことは残り、後続の処理だけを失敗として扱えます。

連鎖の扱いは、新しいイベントが起きなくなるまで処理を続ける、というものです。イベントから生まれたイベントも、すべて処理します。新しいイベントが出なくなったところで、連鎖は終わります。一定の回数（ラウンド）を超えても終わらない連鎖は、実装のミスとして、エラーで止めます。

後続の処理は、非同期処理や外部のメッセージキューには流しません。同じリクエストの中で同期的に動かすので、結果をそのままレスポンスに載せられます。

すべてのイベントを処理したあとに1回だけ行う処理は、イベントの購読とは別の枠（後述のFinalizer）に分けます。

## イベントで連鎖を処理する仕組み

ここからは、設計の全体像、イベント連鎖の処理、拡張のしやすさの順に説明します。

### 設計の全体像

仕組みは、Event を Queue、Dispatcher、Subscriber、Finalizer が扱う構成です。

![components\_ext\_en.png](https://developers.cyberagent.co.jp/blog/wp-content/uploads/2026/12/components_ext_en_v2.png)

-   `Event` はドメインで起きた事実を表す
-   `Queue` は1回のトランザクションで発行されたイベントを順番に保持する
-   `Dispatcher` はキューが空になるまでイベントを配送する
-   `Subscriber` は関心のあるイベントに反応し、必要な処理を実行する
-   `Finalizer` はすべてのイベント処理が終わったあと、最後に1回だけ処理する

イベントを中心にすべてを抽象化しない点が、この設計の要点です。「イベントが起きるたびに反応する処理」と「最後に1回だけ確定する処理」では、ライフサイクルが異なります。その違いを Subscriber と Finalizer という別の仕組みで表現しました。

イベントになるには、`Event` インタフェースを実装します。このインタフェースは非公開のメソッドを持つため、イベントの定義は同じパッケージの中で行います。実装は値レシーバの `value()` です。

イベントは、`StageCleared` や `LevelRaised` のように、すでに起きた事実として定義します。たとえば `StageCleared` は、「どのステージをクリアしたか」だけを持つ値です。報酬や次のステージの情報は持たせません。`LevelRaised` も同じように、レベルが上がった事実だけを持つ値です。

```
// pkg/domain/event/event.go
// Event はドメインで起きた事実を表す値
type Event interface {
	// value は自分の値を返す。値レシーバなので、ポインタで発行されても値のコピーが返る
	value() Event
}

// pkg/domain/event/stage_cleared.go
// StageCleared は、ステージをクリアした事実
type StageCleared struct {
	StageId int32
}

func (e StageCleared) value() Event { return e }

// pkg/domain/event/level_raised.go
// LevelRaised は、レベルが上がった事実
type LevelRaised struct {
	Level int32
}

func (e LevelRaised) value() Event { return e }
```

イベントには、次の処理を指示する情報を持たせません。

-   報酬を付与する
-   次のステージを解放する
-   最後に処理する

これらは事実ではなく、受け取る側の都合だからです。同じイベントを見て、報酬を付与する機能もあれば、ステージを解放する機能もあります。イベント側が用途や実行タイミングを知り始めると、発行側と購読側が再び結合してしまいます。

また、イベントに更新対象のオブジェクトへのポインタを載せて、購読側から書き換えることもしません。イベントは戻り値の代わりではなく、何が起きたかを伝える値として扱います。

Service は、起きた事実を `Publish` でキューに積みます。Service は、どの処理が反応するかを知りません。

```
// pkg/domain/service/stage/service.go
// 発行側: ステージクリアの処理は、起きた事実を発行するだけ
func (s *stageService) Clear(ctx context.Context, tx database.RWTx, userId string, stageId int32) error {
	// ... クリア状態を保存する
	s.publisher.Publish(ctx, StageCleared{StageId: stageId})
	return nil
}
```

キューは、`Publish` でイベントを積み、`Drain` で取り出します。キューは、リクエスト単位ではなく、トランザクションの試行ごとに新しく作ります。

```
// pkg/domain/event/queue.go
// Queue はトランザクション 1回分のドメインイベントを発行順に溜めるキュー
type Queue struct {
	events []Event
}

// Publish はイベントを末尾に積む
func (q *Queue) Publish(e Event) {
	if q == nil {
		return
	}
	if e != nil {
		e = e.value()
	}
	q.events = append(q.events, e)
}

// Drain は溜まっているイベントを発行順に取り出し、キューを空にする
func (q *Queue) Drain() []Event {
	if q == nil || len(q.events) == 0 {
		return nil
	}
	events := q.events
	q.events = nil
	return events
}
```

この単位にした理由は、トランザクションのリトライとイベント処理の単位をそろえるためです。データベース側の競合などでトランザクションが再実行されたとき、前の試行で発行したイベントがキューに残っていると、同じ後続処理を二重に実行する可能性があります。試行ごとにキューを作り直せば、その試行で発行されたイベントだけを処理できます。

### イベント連鎖の処理

配送は、トランザクションの中で行います。`Transaction` は、キューの作成、業務の処理、配送、Finalizer の順に動かします。

```
// pkg/facade/tx/facade.go
// Transaction は fn を実行し、そのあと同じトランザクションで配送と Finalizer を行う（抜粋）
func (f *facadeImpl) Transaction(ctx context.Context, fn func(ctx context.Context, tx database.RWTx) error) error {
	return f.txManager.Transaction(ctx, func(ctx context.Context, tx database.RWTx) error {
		// 1. 試行ごとに新しいキューを作り、ctx に載せる（userId はこのリクエストのユーザー）
		queue := event.NewQueue()

		// 2. 業務の処理を実行する（この中で Publish が積まれる）
		if err := fn(ctx, tx); err != nil {
			return err
		}

		// 3. キューが空になるまで配送する
		events, err := f.dispatcher.Run(ctx, tx, userId, queue)
		if err != nil {
			return err
		}

		// 4. 配送された全イベントを渡して、Finalizer を 1回ずつ動かす
		for _, fin := range f.finalizers {
			if err := fin.Finalize(ctx, dispatch.Delivery{Tx: tx, UserId: userId, Events: events}); err != nil {
				return err
			}
		}
		// 5. Finalizer のあとにイベントが積まれていたら、実装ミスとして止める
		if leaked := queue.Drain(); len(leaked) > 0 {
			return fmt.Errorf("Finalizer はイベントを発行できません: types=%v", event.TypeNames(leaked))
		}
		return nil
	})
}
```

`Dispatcher` は、キューに入っているイベントをまとめて取り出し、すべての Subscriber へ渡します。その処理中に発行されたイベントは、次のラウンドで配送します。流れは次のとおりです。

![event\_chain.png](https://developers.cyberagent.co.jp/blog/wp-content/uploads/2026/12/event_chain_v2.png)

-   ラウンド1：`StageCleared` を受け取り、報酬を付与します。経験値が増えてレベルが上がると、`LevelRaised` を発行します
-   ラウンド2：`LevelRaised` を受け取り、ステージを解放します
-   ラウンド3：新しいイベントがなくなり、連鎖が収束します
-   収束後：Finalizer が 1回だけ動きます

```
// pkg/facade/dispatch/dispatcher.go
func (d *Dispatcher) Run(ctx context.Context, tx database.RWTx, userId string, queue *event.Queue) ([]event.Event, error) {
	var delivered []event.Event
	for range maxRounds {
		events := queue.Drain()
		if len(events) == 0 {
			return delivered, nil
		}
		delivered = append(delivered, events...)
		for _, h := range d.subscribers {
			if err := h.Handle(ctx, Delivery{Tx: tx, UserId: userId, Events: events}); err != nil {
				return nil, err
			}
		}
	}
	// maxRounds を使い切ってもキューが空にならなければ、実装のミスとして止める
	if events := queue.Drain(); len(events) > 0 {
		return nil, fmt.Errorf("イベントの連鎖が上限を超えました: maxRounds=%d, types=%v",
			maxRounds, event.TypeNames(events))
	}
	return delivered, nil
}
```

再帰的にその場で Subscriber を呼ぶのではなく、ラウンド単位の幅優先にしたことで、処理順を追いやすくしています。1ラウンドでは、発行順を保ったイベント列を、登録順にすべての Subscriber へ渡します。Subscriber 内で発行されたイベントは現在のラウンドへ割り込まず、次のラウンドへ進みます。このルールにより、同じ入力に対する実行順が安定します。

一方で、イベント連鎖には停止条件が必要です。同じ種類のイベントを無条件に再発行する Subscriber があると、キューは永遠に空になりません。そこで、Dispatcher にはラウンド数の上限を設け、収束しなければ実装上のエラーとしてトランザクションを失敗させます。

購読は、`dispatch` パッケージの `Subscriber` として作ります。`On` は、型で絞ったイベントだけを受け取る `Subscriber` を作る関数です。購読するイベントの型は、渡す関数の引数 `events []T` から決まります。`SubscriberFunc` は、関数を `Subscriber` として使うためのアダプタです。Dispatcher はイベントを絞らず、登録されたすべての Subscriber にそのラウンドのイベントをまとめて渡します。型で絞るのは受け取る側で、`event.OfType` がその役割を担います。

```
// pkg/domain/event/filter.go
// OfType は events から型 T のものだけを発行順に取り出す
func OfType[T Event](events []Event) []T {
	var matched []T
	for _, e := range events {
		if t, ok := e.(T); ok {
			matched = append(matched, t)
		}
	}
	return matched
}
```

```
// pkg/facade/dispatch/subscriber.go
// On は型 T のイベントだけを fn に渡す Subscriber を作る。
// 1ラウンド分に該当イベントが 1 件もなければ fn は呼ばれない
func On[T event.Event](fn func(ctx context.Context, d Delivery, events []T) error) Subscriber {
	return SubscriberFunc(func(ctx context.Context, d Delivery) error {
		matched := event.OfType[T](d.Events)
		if len(matched) == 0 {
			return nil
		}
		return fn(ctx, d, matched)
	})
}
```

ステージクリアの例では、報酬の購読とステージ解放の購読を次のように作り、Dispatcher に登録します。

```
// pkg/facade/dispatch/subscriber/reward.go
// 報酬の購読: StageCleared を受けて報酬を付与し、レベルが上がれば LevelRaised を発行する
func NewRewardSubscriber(rewardService RewardService, publisher domain_event.Publisher) dispatch.Subscriber {
	return dispatch.On(func(ctx context.Context, d dispatch.Delivery, events []StageCleared) error {
		for _, e := range events {
			level, leveledUp, err := rewardService.GrantStageReward(ctx, d.Tx, d.UserId, e.StageId)
			if err != nil {
				return err
			}
			if leveledUp {
				publisher.Publish(ctx, LevelRaised{Level: level})
			}
		}
		return nil
	})
}

// pkg/facade/dispatch/subscriber/subscribers.go
// 購読の登録をまとめる関数。並び順がそのまま各ラウンド内の実行順になる
func NewSubscribers(
	rewardService RewardService,
	stageService StageService,
	publisher domain_event.Publisher,
) []dispatch.Subscriber {
	return []dispatch.Subscriber{
		NewRewardSubscriber(rewardService, publisher),
		NewStageUnlockSubscriber(stageService),
	}
}

// 組み立ては DI でまとめて行う
dispatcher := dispatch.NewDispatcher(NewSubscribers(rewardService, stageService, publisher))
```

Subscriber は、関心のあるイベントだけを受け取ります。発行側の Service は Subscriber を知らず、イベントを発行するための Publisher だけを知っています。別ドメインの Service を直接注入する必要もありません。後続の処理を追加するときも、発行側を変えずに新しい Subscriber を登録できます。Subscriber は、ラウンドごとに、そのラウンドで配送するイベントをまとめて渡されます。連鎖が 3ラウンド続けば、同じ Subscriber が 3回呼ばれることもあります。

処理の中には、トランザクション内で起きたことをすべて見たうえで、最後に 1回だけ実行したいものがあります。たとえば、複数の状態変化を反映したあとに、最終状態から結果を集計する処理です。これを Subscriber の内部でフラグ管理して実現しようとすると、「最後」がどこかを Subscriber 自身が判断しなければなりません。そこで、イベント配送の仕組みとは別に、トランザクションのライフサイクルとして `Finalizer` を用意しました。`Finalizer` には、そのトランザクションで配送された全イベントを発行順に渡します。

```
// pkg/facade/tx/finalizer.go
// FinalizeOn は型 T のイベントが 1 件でも配送されていた場合にだけ fn を呼ぶ Finalizer を作る
func FinalizeOn[T event.Event](fn func(ctx context.Context, d dispatch.Delivery, events []T) error) Finalizer {
	return FinalizerFunc(func(ctx context.Context, d dispatch.Delivery) error {
		matched := event.OfType[T](d.Events)
		if len(matched) == 0 {
			return nil
		}
		return fn(ctx, d, matched)
	})
}
```

Finalizer からのイベント発行は禁止しました。Finalizer はすでにイベント配送が収束したあとの処理だからです。ここから新しいイベントを発行できると、それを配送するために再び Subscriber を動かす必要があり、「最後に 1回」という前提が成り立たなくなります。Finalizer 後にキューへイベントが積まれていた場合は、実装ミスとしてエラーにします。

### 拡張のしやすさ

たとえば、ステージクリアをきっかけに「連続クリアボーナス」を追加するとします。ステージクリアを処理するServiceは、これまでどおり `StageCleared` を発行するだけです。新しい機能は、そのイベントに反応するSubscriberとして追加します。発行側へボーナス機能のServiceを注入したり、条件分岐を増やしたりする必要はありません。連続クリアボーナスの処理から新しいイベントが発行された場合も、既存のDispatcherが次のラウンドで配送します。新しい連鎖を追加するために、もとのゲームロジックの流れを書き換える必要はありません。既存の処理を変更せずにSubscriberを追加できるうえ、不要になった処理を登録から外すこともできます。ゲームのルールやイベントごとの差分を、メインとなる処理から分離したまま扱えます。

```
// pkg/facade/dispatch/subscriber/clear_streak_bonus.go
// ステージクリアを処理する Service も、既存の Subscriber も変更しない。
// 新しい Subscriber を 1 つ定義して、
func NewClearStreakBonusSubscriber(bonusService BonusService) dispatch.Subscriber {
	// 購読するイベントは、この引数の型で決まる
	return dispatch.On(func(ctx context.Context, d dispatch.Delivery, events []StageCleared) error {
		for _, e := range events {
			if err := bonusService.AddStreakBonus(ctx, d.Tx, d.UserId, e.StageId); err != nil {
				return err
			}
		}
		return nil
	})
}

// pkg/facade/dispatch/subscriber/subscribers.go
// 登録の関数に、引数と 1 行を足す
func NewSubscribers(
	rewardService RewardService,
	stageService StageService,
	bonusService BonusService, // ← 追加
	publisher domain_event.Publisher,
) []dispatch.Subscriber {
	return []dispatch.Subscriber{
		NewRewardSubscriber(rewardService, publisher),
		NewStageUnlockSubscriber(stageService),
		NewClearStreakBonusSubscriber(bonusService), // ← 追加
	}
}
```

ただし、Subscriberを追加すれば何でも解決できるわけではありません。イベントとして表すべき事実なのか、最後に1回だけ行う処理なのかを判断し、Subscriber と Finalizer を使い分けます。

## さいごに

この記事では、連鎖するゲームロジックを、イベント駆動で設計した話を紹介しました。

-   イベントを発行する側と購読する側を疎結合にし、後続の処理を知らないまま機能を足せるようにした
-   連鎖は、新しいイベントが起きなくなるまで同じリクエストの中で同期的に処理する
-   最後に1回だけ実行したい処理は、Finalizerとして、イベントの購読から分けた

イベント駆動は、処理を疎結合にする一方で、実行の流れが見えにくくなる面もあります。イベントの意味、配送順、終了条件を最初に決めておくことが、この設計の土台でした。

同じようにゲームロジックの連鎖に悩んでいる方の参考になればうれしいです。最後まで読んでいただき、ありがとうございました。