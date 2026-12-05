---
title: "枠線の形を自在に変える! CSS border-shapeプロパティ入門"
source: "https://ics.media/entry/261204/"
publishedDate: "2026-12-03"
category: "frontend"
feedName: "ICS MEDIA"
author: "iwama"
---

CSSの`border-shape`プロパティは、**要素の枠線を好きな形にできる**プロパティです。円や多角形のほか、直線と曲線を組み合わせた図形も指定できます。

これまで、たとえば切り抜いた写真の輪郭に枠線や影をつけるには、要素を重ねるなどの工夫が必要でした。`border-shape`プロパティを使えば、切り抜き・枠線・影の指定を1つの要素にまとめられます。輪郭を変えると、枠線や影もその形に沿って変わります。

この記事では、基本の書き方と、写真やフキダシ、ナビゲーションへの取り入れ方を紹介します。

### border-shapeの基本

例として、枠線のある六角形をつくってみましょう。`border`プロパティで線の太さと色を、`border-shape`プロパティで枠の形を指定します。

[`polygon()`](https://developer.mozilla.org/ja/docs/Web/CSS/Reference/Values/basic-shape/polygon)関数に頂点の座標を並べると、多角形を描けます。この例の最初の座標`50% 0%`は、幅の50%、高さの0%にあたる上辺の中央です。そこから時計回りに頂点を並べます。

```
<div class="box"></div>
```

```
.box {
  width: 120px;
  aspect-ratio: 1;
  border: 5px solid #e879a0;
  /* 上の頂点から時計回りに6点を結ぶ */
  border-shape: polygon(
    50% 0%, 100% 25%, 100% 75%,
    50% 100%, 0% 75%, 0% 25%
  );
}
```

![polygon()関数で指定した6組の座標と、六角形の各頂点を同じ番号で対応づけた図](https://ics.media/entry/261204/images/261204_border_shape_basic_hexagon_coordinates.png)

図形を1つ指定すると、図形の輪郭に沿って線が引かれます。この書き方を「ストロークモード（Stroke mode）」と呼びます。円を描くなら[`circle()`](https://developer.mozilla.org/ja/docs/Web/CSS/Reference/Values/basic-shape/circle)関数、楕円なら[`ellipse()`](https://developer.mozilla.org/ja/docs/Web/CSS/Reference/Values/basic-shape/ellipse)関数が使えます。直線と曲線を組み合わせたいときは[`shape()`](https://developer.mozilla.org/ja/docs/Web/CSS/Reference/Values/basic-shape/shape)関数が便利です。

### デモ1：六角形の写真に枠線と影をつける

以下のデモでは、同じ写真を4通りの方法で六角形にしています。［Border］（枠線）と［Shadow］（影）を切り替えて、4つの例で枠線と影の出方を比べてみてください。

![同じ六角形の写真で枠線と影の出方を○×で比較。border-shapeでは枠線と影が見え、clip-pathとmask-imageではどちらも見えない。親にdrop-shadow()を指定した例では影が見える](https://ics.media/entry/261204/images/261204_border_shape_photo_comparison_marks.png)

※デモはChrome・Edge 147以降でお試しください。

-   [サンプルを別ウインドウで開く](https://ics-creative.github.io/261204_css_border-shape/demo/01/)
-   [コードを確認する](https://github.com/ics-creative/261204_css_border-shape/blob/main/demo/01/index.html)

`clip-path`プロパティと`mask-image`プロパティを使った例では、六角形の外にある四角い枠線と影が見えません。「`clip-path` + `drop-shadow()`」の例では、切り抜いた要素の親に`filter`プロパティで`drop-shadow()`関数を指定しているため、六角形に沿った影がつきます。

`border-shape`プロパティを使う例では、写真を囲む要素に六角形の輪郭を指定します。`overflow`プロパティに`hidden`を指定すると、輪郭からはみ出した写真を隠せます。同じ要素に、`border`プロパティで枠線を、`box-shadow`プロパティで影を指定します。

```
.photo.shaped {
  /* サイズや画像の指定は省略 */
  border-shape: polygon(
    24% 7%, 75% 7%, 96% 51%, 77% 89%, 31% 94%, 4% 60%
  ) border-box;
  overflow: hidden;
  border: 5px solid #ece8ff;
  box-shadow: 8px 8px #b7aff5;
}
```

### デモ2：フキダシの三角つまみまで影をつなげる

枠つきのフキダシにも影をつけてみましょう。以前の記事『[HTML・CSSで実装するかわいいフキダシのアイデア](https://ics.media/entry/240425/#1-6-%E6%9E%A0-%2B-%E4%B8%89%E8%A7%92%E3%81%A4%E3%81%BE%E3%81%BF%E3%81%AE%E3%83%95%E3%82%AD%E3%83%80%E3%82%B7)』では、「枠 + 三角つまみのフキダシ」を紹介しました。四角い本体に、`::before`と`::after`の2つの疑似要素で描いた三角つまみを重ねる作例です。

比較デモの「`border + ::before + ::after`」は、この旧作例です。両方のフキダシの本体に`box-shadow`プロパティで同じ影を指定しています。

```
/* 両方の作例に共通 */
.fukidashi-01-06,
.shaped {
  box-shadow: 4px 6px 0 #b7aff5;
}
```

旧作例では四角い本体に影がつくため、影の下辺は水平です。［box-shadow］を切り替えて、三角つまみまで影がつく「`border-shape`」の作例と比べてみてください。

![左のborder-shapeの作例は三角つまみの下にも影があり、右のborder + ::before + ::afterの作例は影の下辺が水平](https://ics.media/entry/261204/images/261204_border_shape_bubble_shadow_methods_comparison.png)

-   [サンプルを別ウインドウで開く](https://ics-creative.github.io/261204_css_border-shape/demo/02-01/)
-   [コードを確認する](https://github.com/ics-creative/261204_css_border-shape/blob/main/demo/02-01/index.html)

旧作例では、本体と三角つまみの枠線を別々に指定していました。今回の作例では、`border-shape`プロパティに`shape()`関数を指定し、本体と三角つまみをひと続きの輪郭として描いています。そのため、`border`プロパティで両方の枠線の色や太さをまとめて変えられます。

次のデモでは、三角つまみの横位置をCSSのカスタムプロパティ`--tip-x`で切り替えています。［Left］［Center］［Right］を切り替えてみてください。

![Left・Center・Rightの比較。フキダシの三角つまみとその影が、それぞれ左・中央・右に移動する](https://ics.media/entry/261204/images/261204_border_shape_triangular_tip_positions_shared.png)

-   [サンプルを別ウインドウで開く](https://ics-creative.github.io/261204_css_border-shape/demo/02-02/)
-   [コードを確認する](https://github.com/ics-creative/261204_css_border-shape/blob/main/demo/02-02/index.html)

三角つまみは、右の付け根、先端、左の付け根の順に描きます。右の付け根は`--tip-x`に半幅を足した位置、左の付け根は半幅を引いた位置です。

この例では、枠線を含むボックス（`border-box`）を図形の座標の基準にしています。次のコードで`--tip-x`を`75%`に変えると、先端がボックスの左端から横幅の4分の3の位置に移動します。

```
<p class="bubble">Copy link</p>
```

```
.bubble {
  border: 2px solid #61519a;
  --tip-x: 50%;
  --tip-half-width: 9px;
  --body-bottom: calc(100% - 1px);
  /* 省略 */

  border-shape: shape(
    from 1px 1px,
    hline to calc(100% - 1px),
    vline to var(--body-bottom),
    /* 三角つまみの右の付け根 → 先端 → 左の付け根 */
    hline to calc(var(--tip-x) + var(--tip-half-width)),
    line to var(--tip-x) calc(var(--body-bottom) + 11px),
    line to calc(var(--tip-x) - var(--tip-half-width)) var(--body-bottom),
    hline to 1px,
    close
  ) border-box;
}
```

#### フキダシの輪郭を切り替える

楕円形や雲形など、いろいろな形のフキダシにも、輪郭に沿った枠線や影をつけられます。デザインの幅が広がりますね！

次のデモでは、［Oval］［Box］［Cloud］を切り替えて、影がそれぞれの輪郭に沿う様子を確認できます。

![Oval・Box・Cloudの比較。楕円形、角丸の四角形、雲形のフキダシに輪郭に沿った影がついている](https://ics.media/entry/261204/images/261204_border_shape_bubble_shapes_shared.png)

-   [サンプルを別ウインドウで開く](https://ics-creative.github.io/261204_css_border-shape/demo/02-03/)
-   [コードを確認する](https://github.com/ics-creative/261204_css_border-shape/blob/main/demo/02-03/index.html)

### デモ3：斜めの辺に沿ってフォーカスリングを描く

次は、境目が斜めになったナビゲーションの例です。

［Tab］キーで［Type］のリンクにフォーカスを移してみてください。この作例では、フォーカスが当たったリンクを示す線（フォーカスリング）を`outline`プロパティで描いています。フォーカスリングは、`border-shape`プロパティで指定した輪郭に沿って表示されます。

デモでは、［Enter］キーや［Space］キーでセクションを切り替えられます。

![Paletteを表示したままTypeにフォーカスした状態。Typeの斜めの辺に沿ってフォーカスリングが表示されている](https://ics.media/entry/261204/images/261204_border_shape_focus_ring_shared.png)

-   [サンプルを別ウインドウで開く](https://ics-creative.github.io/261204_css_border-shape/demo/03/)
-   [コードを確認する](https://github.com/ics-creative/261204_css_border-shape/blob/main/demo/03/index.html)

横並びのときの［Type］のリンクを取り出して仕組みを確認してみましょう。キーボードでフォーカスすると`:focus-visible`疑似クラスに一致し、フォーカスリングが表示されます。`outline-offset`プロパティは、フォーカスリングを枠線から離して見分けやすくするために指定しています。

```
<nav>
  <a href="#type">Type</a>
</nav>
```

```
nav a {
  /* 省略 */
  border: 1px solid #9389a4;
  border-shape: polygon(
    12px 0, 100% 0, calc(100% - 12px) 100%, 0 100%
  ) border-box;
}

nav a:focus-visible {
  outline: 2px solid #5141c3;
  outline-offset: 3px;
}
```

### デモ4：2つの図形で太さの異なる枠をつくる

`border-shape`プロパティでは、枠の外側と内側の輪郭をそれぞれ指定できます。2つの輪郭の間を塗りつぶすこの書き方を「塗りつぶしモード（Fill mode）」と呼びます。

枠の太さは、外側と内側の輪郭の間隔で決まります。たとえば、外側を円、内側を横長の楕円にすると、左右より上下が太い枠になります。

コードでは、外側、内側の順に2つの図形を空白で区切って指定します。基本の例の`border-shape`プロパティの値を書き換えて試せます。

```
.box {
  /* 省略 */
  border-shape: circle(50%) ellipse(40% 30%);
}
```

同じ書き方を使って、カメラののぞき窓（ビューファインダー）をつくってみました。外側は八角形、内側は曲線を使った横長の窓です。スライダーの［Pan］で写真を左右に動かせます。［Clip］のチェックを外すと、窓の外側まで写真が表示されます。

![同じ窓枠に写真を収めた2つの作例。border-shape版では1つの要素が枠、切り抜き、影を担当する](https://ics.media/entry/261204/images/261204_border_shape_viewfinder_comparison_centered.png)

-   [サンプルを別ウインドウで開く](https://ics-creative.github.io/261204_css_border-shape/demo/04/)
-   [コードを確認する](https://github.com/ics-creative/261204_css_border-shape/blob/main/demo/04/index.html)

同じ見た目をつくるために使った要素の数と役割を比べてみましょう。`border-shape`版では、写真を囲む1つの`div`要素に、枠・切り抜き・影の指定をまとめられます。`clip-path`版は`div`要素を3つ使います。枠と窓が別々の要素なので、窓の位置だけをずらすなど、個別に配置を調整しやすい構成です。

```
<!-- border-shape版 -->
<div class="viewfinder shaped">
  <img src="../01/beach.webp" alt="波が打ち寄せる朝焼けの海岸" />
</div>

<!-- clip-path版 -->
<div class="viewfinder clipped">
  <div class="shell"></div>
  <div class="window">
    <img src="../01/beach.webp" alt="波が打ち寄せる朝焼けの海岸" />
  </div>
</div>
```

以下は、［Clip］にチェックを入れた状態のCSSの抜粋です。両方の例で、外枠には`--outer`、窓には`--inner`で指定した図形を使います。

```
.viewfinder-demo {
  /* 外枠の八角形 */
  --outer: polygon(
    17% 3%, 83% 3%, 98% 27%, 98% 73%,
    83% 97%, 17% 97%, 2% 73%, 2% 27%
  );
  /* 窓の輪郭 */
  --inner: shape(
    from 26% 18%,
    hline to 74%,
    curve to 88% 38% with 80% 18% / 87% 30%,
    curve to 88% 62% with 90% 44% / 90% 56%,
    curve to 74% 82% with 87% 70% / 80% 82%,
    hline to 26%,
    curve to 12% 62% with 20% 82% / 13% 70%,
    curve to 12% 38% with 10% 56% / 10% 44%,
    curve to 26% 18% with 13% 30% / 20% 18%,
    close
  );
}
```

以下のコードでは、デモを広い画面で表示したときと同じように、影を右と下に`7px`ずつずらしています。

```
.shaped {
  /* 配置などの指定は省略 */
  border-color: #b7aff5;
  border-shape: var(--outer) border-box var(--inner) border-box;
  overflow: hidden;
  box-shadow: 7px 7px 0 #5141c3;
}
```

`clip-path`版では、`.shell::before`で外枠を描き、`.shell`で影をつけ、`.window`で写真を窓の形に切り抜きます。デモの［Compare CSS］からも、2つの指定を見比べられます。

```
.shell {
  /* 配置などの指定は省略 */
  filter: drop-shadow(7px 7px 0 #5141c3);

  &::before {
    content: "";
    background: #b7aff5;
    clip-path: var(--outer);
  }
}

.window {
  clip-path: var(--inner);
}
```

### 対応ブラウザ

CSSの`border-shape`プロパティは、Chrome・Edge 147（2026年4月）以上で利用可能です。

参照：[Can I use…](https://caniuse.com/mdn-css_properties_border-shape)

### まとめ

2026年12月現在、`border-shape`プロパティには以下の制限があります。使用するときは注意してください。

-   `border-shape`プロパティで指定した輪郭には、`border-radius`プロパティや`corner-shape`プロパティによる角の指定は反映されません。角を丸くしたいときは、`shape()`関数で角の部分を曲線で描きます。
-   `border-shape`プロパティで輪郭を指定すると、`border-style`プロパティに`dashed`や`dotted`を指定しても、枠線は実線で描画されます。

`border-shape`プロパティで、枠線や影を図形の輪郭に沿わせる作例を紹介しました。とくにフキダシの三角つまみを動かすときに、枠線や影の位置を個別に調整せずに済むのは便利ですね！　CSSで手軽に実装できるデザインの幅が広がりそうです。

要素全体ではなく、たとえば角だけを斜めに切り落としたり、内側にえぐったりするデザインには、`corner-shape`プロパティが便利です。記事『[角の形を自在に変える！ CSS corner-shapeプロパティ入門](https://ics.media/entry/260226/)』で詳しく紹介しているので、あわせてご覧ください。

### 参考

-   [border-shapeプロパティ - MDN](https://developer.mozilla.org/ja/docs/Web/CSS/Reference/Properties/border-shape)
-   [New in Chrome 147 - Chrome for Developers](https://developer.chrome.com/blog/new-in-chrome-147)
-   [Border Shaping - CSS Borders and Box Decorations Module Level 4](https://drafts.csswg.org/css-borders-4/#border-shape)