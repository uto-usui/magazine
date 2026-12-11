---
title: "Jotaiで複雑なフロントエンドを構築する実践テクニック"
source: "https://ics.media/entry/261210/"
publishedDate: "2026-12-09"
category: "frontend"
feedName: "ICS MEDIA"
author: "matsumoto"
---

[Jotaiジョウタイ](https://jotai.org/)はReactアプリケーションの状態管理ライブラリです。ICSでは2022年から複数のプロジェクトでJotaiを採用してきました。2026年現在、状態管理ライブラリには[Redux Toolkitリダックスツールキット](https://redux.js.org/toolkit/)、[Zustandツーシュタント](https://zustand.docs.pmnd.rs/)、[XStateエックスステート](https://stately.ai/docs/xstate)、[MobXモブエックス](https://mobx.js.org/README.html)など、さまざまな選択肢があります。その中でもICSでは、Jotaiの「小さな状態の部品（Atomアトム）を組み合わせて複雑なアプリケーションロジックを構築できる」という特徴を重視しています。 本記事では、複雑なフロントエンドアプリケーションを構築するうえで役立つ、実践的なJotaiの活用ノウハウを紹介します。

### 状態管理をただの「データを入れる場所」にしていませんか？

どの状態管理ライブラリでもチュートリアルの最初に出てくるのはカウンターのようなごく簡単な例です。

```
// カウント値を格納するAtomを初期値0で定義
const countAtom = atom(0);

export const App = () => {
  // Atomの値と更新関数を取得
  const [count, setCount] = useAtom(countAtom);
  // 更新関数で値を+1する
  const increment = () => setCount(count + 1);

  // 値と加算ボタンを表示
  return (
    <p>
      count: {count}
      <button onClick={increment}>+1</button>
    </p>
  );
};
```

この使い方自体は何も間違っていません。しかし、単にデータを保持してコンポーネントから読み書きするだけであれば、概念的にはグローバル変数と大差なく、React標準の`useState()`フックやContextで十分です。状態の置き場所を移しただけでは、状態間の関係や更新制約などの複雑なロジックは引き続きコンポーネントやカスタムフックに残り、なんの課題も解決しません。

では、「単なるデータの入れ物」ではない状態管理ライブラリの使い方とはどのようなものでしょうか？

### JotaiでロジックをReactの外に出そう

単一の商品を購入できる、シンプルなショッピングカートを考えます。このコードはすべてJotaiのAtomで書かれ、Reactのコンポーネントやカスタムフックは登場しないことに注目してください。

▼ `orderState.ts`

```
// 注文数
const countAtom = atom(0);
// 商品ID
const itemIdAtom = atom<string | undefined>(undefined);

// 商品情報：商品IDが変わったときだけAPIから再取得する
const itemAtom = atom(async get => {
  const itemId = get(itemIdAtom);
  if (!itemId) return;
  return await fetchItem(itemId); // items/{itemId}をGETして返却
});

// 合計金額：注文数か商品が変わったときに再計算する
const totalPriceAtom = atom(async get => {
  const count = get(countAtom);
  if (count <= 0) return 0;
  const item = await get(itemAtom);
  if (!item) return 0;
  return item.price * count;
});
```

この例でAtomは4つありますが、純粋にデータを保持する「箱」は注文数と商品IDの2つだけです。商品情報や合計金額は、他のAtomに依存して値を導出するロジックとして定義されています。

Jotaiでは、データを保持する箱もそれを組み合わせて値を導出する処理も、すべてAtomとして扱います。Atom同士の依存関係にもとづいて必要な再計算を行うことはJotaiが保証してくれます。ロジックは「注文数が変わったら合計金額を更新する」といった**手続きではなく**、「合計金額は注文数と商品の単価で決まる」という**仕様の宣言として記述できます**。Atomを使う側は、そのAtomが値を直接保持する箱なのか他のAtomから値を導出しているのか、基本的に意識する必要がありません。

もちろんこの程度の例であればコンポーネントやカスタムフックの中に同じロジックを実装することも難しくありません。しかし、アプリケーションが大きくなり、多数の状態や非同期処理が互いに関係するようになると、それらの整合性を維持することはしだいに難しくなります。複雑なカスタムフックの組み合わせや連鎖する`useEffect()`フックの実行タイミングに悩まされた経験をもつ方も多いはずです。

Jotaiの魅力はデータの置き場所を提供することだけではありません。**状態とロジックを組み合わせ、アプリケーションロジックそのものを宣言的に定義する手段**を提供してくれるのです。

### 基本の考え方：ロジックはAtomの依存グラフで組み立てる

まずおさえておきたいのが、ReactとJotaiの役割分担です。Reactの考え方を表す次の式を見たことはありませんか？

```
view = f(state)
```

画面表示（`view`）は状態（`state`）から関数によって一意に導出される、という考え方です。シンプルで美しい式ですが、**複雑なアプリケーションにおいて状態やロジックをどのように構造化すればよいかまでは教えてくれません**。 Jotaiは、アプリケーションの状態とそれを導出するロジックを、小さなAtomの組み合わせとして構築する手段を提供します。このロジックをReactの外に切り出すことで、Reactコンポーネントは画面表示やユーザー入力、DOMの操作といったUI本来の役割に専念できます。

![Reactではイベントとpropsが共通祖先を経由し、JotaiではUIからAtomを更新して導出値を別のUIへ渡す比較図](https://ics.media/entry/261210/images/261210_jotai_logic_extraction.png)

Reactでは、コンポーネントの状態は親コンポーネントからpropsで子孫のコンポーネントに流すのが基本です。複数のコンポーネントで状態を連携するには、それらの[共通の祖先で状態を統合・管理する](https://ja.react.dev/learn/sharing-state-between-components#lifting-state-up-by-example)必要があります。しかし、アプリケーションにおける状態同士の関係は、必ずしも画面の親子構造と一致するわけではありません。

Jotaiの世界でAtomに切り出された小さな状態とロジックは、Reactのコンポーネントツリーとは独立した依存関係（依存グラフ）として表現されます。値がどのコンポーネントにどう接続されるかはいったん忘れて構いません。最終的に画面表示のために必要な値（ここでは商品名や個数、合計金額など）を**小さなAtomの組み合わせとしてどのように保持・導出・更新するかだけ**を設計し、テストできます。

![Jotaiの状態グラフとReactのコンポーネントツリーの連携、およびそれぞれの責務とテスト対象](https://ics.media/entry/261210/images/261210_jotai_state_and_ui_responsibilities.png)

複雑な機能を実装する際には、設計段階でAtomの依存グラフを大まかに描いてみましょう。何を状態として保持するのか、何をそこから導出するのか、どのような操作によって状態が変化するのか……。これらを整理しておくことで、実装時の曖昧さを減らし、レビューやテストでの認識も合わせやすくなります。AIに実装を任せる場合も同様です。Atomの構成や依存関係を先にAIと議論しておくだけでも、その後のチェックがぐっと楽になります。

### POINT：基底Atomは必要最小限にしてそれ以外はすべてを導出する

Reactの公式ドキュメントでは、[既存のstateから計算できる値を冗長なstateとして保持しないこと](https://ja.react.dev/learn/managing-state#choosing-the-state-structure)が推奨されています。たとえば、姓と名からフルネームを表示する場合、フルネームを独立したstateとして保持する必要はありません。

▼ `useState()`フックの場合（よくない例）

```
const NotGood = () => {
  const [firstName, setFirstName] = useState("Tarou");
  const [lastName, setLastName] = useState("Yamada");
  const [fullName, setFullName] = useState("Tarou Yamada");

  // ... firstName, lastNameの入力欄とfullNameの表示
};
```

▼ `useState()`フックの場合（よい例）

```
const Good = () => {
  const [firstName, setFirstName] = useState("Tarou");
  const [lastName, setLastName] = useState("Yamada");

  const fullName = `${firstName} ${lastName}`; // Tarou Yamada

  // ... firstName, lastNameの入力欄とfullNameの表示
};
```

Jotaiでも同様です。状態設計の最初の原則は、実際に値を保持する基底Atom（プリミティブAtom）を最小限にし、それ以外の値は派生Atomで導出することです。冗長な基底Atomはそれだけ状態の更新箇所を増やします。更新漏れやタイミングのずれによって不整合が生じる余地も増えるため、導出可能なものはすべて導出することを徹底します。AIの好きな「正本」という考え方ですね。

```
const firstNameAtom = atom("Tarou");
const lastNameAtom = atom("Yamada");
// 派生Atomで導出
const fullNameAtom = atom(
  get => `${get(firstNameAtom)} ${get(lastNameAtom)}`
);
```

一方で、基底Atomをただ減らせばよいというわけでもありません。アプリケーションの要件を満たすために必要な状態は漏れなく洗い出します。 たとえば、テキストエディターの入力内容をAPIで保存する処理を考えてみます。

```
// テキストエディターの内容
const textAtom = atom("");

// APIを呼び出して保存する処理
const saveActionAtom = atom(undefined, async get => {
  await saveText(get(textAtom));
});
```

ここに2つの要件を追加します。

-   要件1：保存完了まで次の保存はできないようにする
-   要件2：前回保存時と内容が変わっていない場合はAPIの呼び出しをスキップする

これを実現するには以下のように2つの基底状態の追加が必須です。

```
// テキストエディターの内容
const textAtom = atom("");
// 追加：前回保存時の値
const lastSavedTextAtom = atom<string | undefined>(
  undefined
);
// 追加：保存処理中か？
const isProcessingAtom = atom(false);

// APIを呼び出して保存する処理
const saveActionAtom = atom(undefined, async (get, set) => {
  if (get(isProcessingAtom)) return;
  const text = get(textAtom);
  if (text === get(lastSavedTextAtom)) return;
  set(isProcessingAtom, true);
  try {
    await saveText(text);
    set(lastSavedTextAtom, text);
  } finally {
    set(isProcessingAtom, false);
  }
});
```

「保存処理中か？」と「前回保存した内容」はどちらも現在の入力内容からは導出できません。そのため、何らかの形で基底状態として保持する必要があります。 一方「未保存の変更があるか？」「保存可能か？」といった情報は、これらの基底Atomから導出できます。

状態の持ち方やAtomの分割方法にはいくつかの選択肢がありますが、要件を満たすために保持しなければならない情報そのものは減らせません。これがこのアプリケーションの要件がもつ本質的な複雑さです。**最小の基底状態を漏れなく洗い出す設計作業 = アプリケーションが本来もつ複雑性を明らかにするプロセス**と言えます。

### POINT：Read（導出）とWrite（アクション）を分離する

Jotaiでは1つのAtomに値の読み取りと書き込みの両方を定義できます。基底Atomをそのまま公開し、各コンポーネントから自由に読み書きすることも可能です。たとえば、アプリケーションのテーマを管理するAtomを考えてみましょう。

```
type Theme = "dark" | "light";
export const themeAtom = atom<Theme>("dark");

const App = () => {
  const [theme, setTheme] = useAtom(themeAtom);
  const toggleTheme = () => {
    setTheme(theme === "dark" ? "light" : "dark");
  };

  return (
    <>
      <p>現在のテーマ：{theme}</p>
      <button onClick={toggleTheme}>テーマ変更</button>
    </>
  );
};
```

シンプルな実装ですが、アプリケーションが大きくなるとこのAtomはさまざまな場所から参照されるようになります。ここでもし意図しないタイミングでテーマが切り替わってしまうバグが見つかったらどうでしょうか？　多数の参照箇所の中から、誤って値を更新している箇所を探すことになります。

この問題への対応として、本記事では次のように値の読み取り（Read）と状態を変更するアクション（Write）を別々のAtomに分離することを推奨します。

```
// 基底Atomは公開しない
const themeBaseAtom = atom<Theme>("dark");

// 読み取り専用
export const themeAtom = atom(get => get(themeBaseAtom));
// 書き込み専用
export const changeThemeActionAtom = atom(
  undefined,
  (get, set, value: Theme) => set(themeBaseAtom, value)
);
```

Atomを利用するコンポーネントも`useAtom`の代わりに`useAtomValue`または`useSetAtom`を使います。

```
const Button = () => {
  const theme = useAtomValue(themeAtom);
  // 下略...
};

const ThemeSwitch = () => {
  const theme = useAtomValue(themeAtom);
  const setTheme = useSetAtom(changeThemeActionAtom);
  // テーマの切り替え。このロジックもthemeToggleActionAtomのようなアクションAtomに切り出しても良い
  const toggleTheme = () => {
    setTheme(theme === "dark" ? "light" : "dark");
  };
  // 下略...
};
```

![基底Atomの直接公開と、読み取り専用Atom・更新アクションへの分離の比較](https://ics.media/entry/261210/images/261210_jotai_read_write_separation.png)

Atomの数は増えましたが、アプリケーションが保持する状態（＝本質的な複雑さ）は増えていません。この構成であれば、テーマが切り替わる原因を調査する際には`changeThemeActionAtom`の呼び出し元を追跡すれば済みます。

`features`ディレクトリやパッケージ単位でモジュールを管理している場合は、必要なAtomだけを外部に公開することでさらに変更経路を限定できます。たとえば、テーマを切り替えるUIと現在のテーマだけを機能モジュールから公開する構成です。

▼ `features/theme/index.ts`

```
// テーマを切り替えるUI
export { ThemeSwitch } from "./ThemeSwitch";
// 現在のテーマ
export { themeAtom } from "./themeState";
```

他の機能モジュールは現在のテーマを自由に参照できますが、変更は提供されたUI以外では行えません。一般に状態は広く参照されても更新を行うルートは限られます。読み書きを分離して正しく公開範囲を制限することで機能単位に安全な状態管理を実現できるようになります。古典的なカプセル化の考え方ですが、現代のReactアプリケーションにおいても有効です。

### POINT：非同期ロジックではUIのために正しく「嘘」をつく

Jotaiの特徴のひとつは非同期処理も同期処理と同様に依存グラフの一部として扱えることです。 先ほどのショッピングカートにクーポンによる割引機能を追加してみましょう。商品情報とクーポン情報はそれぞれAPIから取得し、対象の商品カテゴリが一致する場合に割引を適用します。

```
// 基底Atom
const itemIdAtom = atom("");
const countAtom = atom(0);
const couponCodeAtom = atom("");

// 商品情報
const itemAtom = atom(async get => {
  const id = get(itemIdAtom);
  return id ? await fetchItem(id) : undefined;
});

// クーポン情報
const couponAtom = atom(async get => {
  const code = get(couponCodeAtom);
  return code ? await fetchCoupon(code) : undefined;
});

// 合計金額
const totalPriceAtom = atom(async get => {
  const count = get(countAtom);
  if (count <= 0) return 0;

  const [item, coupon] = await Promise.all([
    get(itemAtom),
    get(couponAtom)
  ]);
  if (!item) return 0;

  // クーポンの対象アイテムなら割引を適用
  const discount =
    coupon?.category === item.category
      ? coupon.discount
      : 0;

  return count * item.price * (1 - discount);
});
```

非同期処理を含んでいても`async`/`await`が入るだけで、実装自体はほとんど変わりません。途中で商品やクーポンを何度変更しても、複数のHTTPリクエストの応答順序が入れ替わっても最終的な導出結果は常に一意に定まります。

しかし、このAtomをそのままUIに接続すると別の問題が生じます。

![商品とクーポンを変更するたびにローディング表示へ切り替わる流れ](https://ics.media/entry/261210/images/261210_jotai_repeated_suspense.png)

非同期Atomの値が未確定の場合、それを参照するコンポーネントはサスペンド（一時的にレンダリングを中断）します。これは**状態の整合性という観点では誠実な振る舞い**です。新しい合計金額がまだわからないため、**古い金額を表示し続けたり、適当な途中値を表示したりすることは嘘になってしまうから**です。

しかし、操作のたびに表示がローディングに切り替わるのは、必ずしもよいユーザー体験とはいえません。実用的なアプリケーションでは、ローディングと合わせて古い表示を維持したり、暫定的な値を利用したりする「嘘」をつくことも必要です。

Reactの`<Suspense>`は、コンポーネントがサスペンドしたときに、代わりにローディング表示などを出す仕組みです。馴染みのない方は以前の記事[『useStateとuseEffectだけじゃもったいない！ユーザー体験を改善するReactの便利機能』](https://ics.media/entry/260903/)も参照してください。

この「嘘」をJotaiで扱う際に重要なのは、依存グラフのどこでどのような嘘を許容するかです。Jotaiには`unwrap()`というユーティリティー関数があり、非同期Atomを同期的に値を取得できるAtomに変換できます。この関数を使うと、次のように合計金額の読み取り時のサスペンドを回避できます。

※Jotai 2系には類似の機能として`loadable()`関数がありますが、[Jotai 3では標準パッケージから削除されています](https://jotai.org/docs/utilities/async#loadable)。本記事では`unwrap()`関数に統一して解説します。

```
// 基底Atom
const itemIdAtom = atom("");
const countAtom = atom(0);

// 商品情報：unwrapを使って再取得中もサスペンドを回避
const itemAtom = unwrap(
  atom(async get => {
    const id = get(itemIdAtom);
    return id ? await fetchItem(id) : undefined;
  }),
  // 取得中は前回の値を返す
  prev => prev
);

// 合計金額：itemAtomが同期Atomになったのでこれも同期的に計算できる
const totalPriceAtom = atom(get => {
  const count = get(countAtom);
  if (count <= 0) return 0;
  const item = get(itemAtom);
  if (!item) return 0;
  return count * item.price;
});

function App() {
  const totalPrice = useAtomValue(totalPriceAtom);
  // サスペンドしない☺️
  return <p>合計金額：{totalPrice}</p>;
}
```

この修正は一見すると合理的に見えます。とくに待ち時間がごく短い場合、`<Suspense>`を使って読み込み中の表示を設計するよりも簡単で魅力的な方法です。しかし、この対応は「取得中は暗黙に古いアイテムを返す」という**嘘をロジックに持ち込んでいる**ことに注意が必要です。

この問題を示すために、注文を確定するアクションを追加します。注文には`itemId`と`count`があれば十分なので、以下のようなコードになります。注文APIが正常に応答したら、合計金額を表示して完了メッセージを出すことにします。

```
// 現在の注文情報
const orderAtom = atom(get => {
  const id = get(itemIdAtom);
  const count = get(countAtom);
  if (!id || count <= 0) return undefined;
  const totalPrice = get(totalPriceAtom);
  return { id, count, totalPrice };
});

// 注文処理：現在の注文情報をもとに注文APIを呼び出す
const orderActionAtom = atom(undefined, async get => {
  const order = get(orderAtom);
  if (!order) return;
  await sendOrder(order.id, order.count);
  showToast(`注文完了！　合計金額：${order.totalPrice}円`);
});
```

この注文処理を商品の変更直後に呼び出すとどうなるでしょうか？

1.  ユーザーがリンゴ（100円）を3個カゴに入れる。合計金額は300円
2.  商品をメロン（2000円）に切り替え、商品情報の取得中に注文ボタンを押す。画面にはまだリンゴの商品情報と合計金額300円が残っているが、メロン3個の注文が送信される
3.  商品情報の取得が完了し、カートの表示はメロン・合計金額6000円に切り替わる。その後、注文も完了するが、トーストには注文時に取得した金額で「注文完了！　合計金額：300円」と表示される

![商品情報の取得中に注文すると、カートがメロン3個6000円に更新された後も完了トーストには注文時の300円が表示される流れ](https://ics.media/entry/261210/images/261210_jotai_stale_order.png)

問題点を示すためのいささか恣意的な例ですが、成立した注文と表示された合計金額が一致しない問題は伝わるかと思います。この不具合は`orderActionAtom`だけを見ていると決して発見できません。`itemAtom`の時点で整合性を崩す「嘘」が導入されているため、それをもとに導出される`orderAtom`も正しさを保証できなくなるのです。

残念ながらJotai自体はこの不整合を直接ケアしてくれません。設計において、どのAtomでどのような嘘を許容するかを明確に定義することが必要です。今回のケースであれば、`itemAtom`や`totalPriceAtom`自体は読み取り時にサスペンドする非同期Atomのままとし、必要に応じて表示用に同期化した`totalPriceForDisplayAtom`のようなAtomを用意するのがよいでしょう。

全体的な原則としては、`unwrap()`関数で古い値を返すAtomを使ってよいかどうかの判断は次の2点に集約されます。

1.  `unwrap()`関数で古い値を返すことは、ユーザー体験を向上させるために必要な嘘か？  
    → 実装を楽にすることが目的なら、不適切かもしれません。
2.  `unwrap()`関数はグラフの末端付近で明示的に使われているか？  
    → そのAtomに依存するAtomが下流に多数ある場合は、不適切かもしれません。

この判断をクリアしたうえで、命名でAtomの性質を示しておくと安心です。非同期処理はそれ自体が複雑さの要因なので、とくに一瞬で終わる処理の場合には手を抜きたくなります。しかし、依存グラフのひとつのAtomに信頼できない値が入り込むと、それに依存する部分グラフ全体が信用できないものになります。疑心暗鬼でつらい開発を避けるためにも、`unwrap()`を含む「嘘」の使いどころは明確に設計に落とし込む必要があります。

### まとめ：Jotaiでアプリケーションロジックを健全に育てよう

この記事では、Jotaiを使って複雑なフロントエンドアプリケーションを構築する際の実践的なテクニックと注意点を解説しました。Jotaiはシンプルなライブラリです。導入したらアプリケーションが自動的に安全になるものでもなく、効果的に使うには設計への意識的な組み込みが必須です。

この記事のアプローチは公式のガイドではなく、唯一の正解でもありません。それでも複雑なアプリケーションロジックを育てていくための有効な指針として機能するものです。各プロジェクトのアーキテクチャーに合わせて柔軟に取り入れ、活用いただければ幸いです。