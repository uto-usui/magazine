---
title: "7 CSS Features I Use For Writing Concise Code"
source: "https://css-tricks.com/7-css-features-for-concise-code/"
publishedDate: "2026-12-09"
category: "css"
feedName: "css-tricks"
author: "Preethi"
---

Brevity is always a good bargain in coding, if haggled right. If leaner piece of code performs better, or just as well, a longer one for the same purpose or outcome, it _could_ be the better choice. “Could” doing some lifting there, as that may not always be the case. You still want to choose the right tool for whatever specific task you’re tackling.

That said, here a few modern CSS rules — or at least modern ways of using existing ones — I have found that make my code cleaner and more concise in 2026 than previous approaches I’ve relied on in the past. It’s not like any of the past approaches are “wrong” but some newer CSS features make writing it a lot more fun for me in my everyday work. Maybe you use them, too, or they’ll become new resources in your tool belt for certain things you hadn’t thought of.

## `offset`

There are plenty of ways to position an element on a page, e.g., columns, flex, anchors, etc., and all of them have their upsides. Our job is to pick the best one for a particular use case. For example, if you’re already reaching for [CSS Grid](https://css-tricks.com/complete-guide-css-grid-layout/), [Flexbox](https://css-tricks.com/snippets/css/a-guide-to-flexbox/), or [Anchor Positioning](https://css-tricks.com/css-anchor-positioning-guide/) for a task, that will certainly influence your positioning direction.

Whenever I need to put up an element over its container’s edge, I reach for the [`offset`](https://developer.mozilla.org/en-US/docs/Web/CSS/Reference/Properties/offset) property.

`offset` is not traditionally built for layouts. Rather, it’s part of the [CSS Motion Path specification](https://www.w3.org/TR/motion-1/#offset-shorthand) that lets us [animate and position elements along a defined path](https://css-tricks.com/almanac/properties/o/offset-path/) instead of simple straight lines. Some of those paths are from the reference boxes, like the border box, where the box’s edges serve as the path for an element to be moved along.

That’s what makes `offset` very useful when it comes to edge placement. One line is all it usually takes:

```
offset: content-box 0% -90deg / right bottom

/*
  offset: \[offset-path\] [offset-distance] [offset-rotate] / [offset-anchor]
  0% can be left out since it's the default for offset-distance
*/
```

Look at how we can position something like text right up against an element’s content box with that alone:

## `align-content`

The [`align-content`](https://css-tricks.com/almanac/properties/a/align-content/) property, like `offset`, is nothing new. It came with the Flexbox over a decade ago for aligning wrapped lines of items as a group. It also became part of Grid for aligning content inside a grid item’s box. Fast-forward to a couple of years ago and [this property](https://web.dev/blog/align-content-block) [has](https://web.dev/blog/align-content-block) [made its way to block containers](https://web.dev/blog/align-content-block).

We really needed that. It used to be that aligning a content vertically in a box involved using the box’s height as the text’s [`line-height`](https://css-tricks.com/almanac/properties/l/line-height/) value. And for multi-line text, stuff it with padding above and below. Not ideal, but we worked with what we had.

So, today, do you need anything aligned in a block element’s box? One line will do, as it should’ve been all along:

```
blockquote {
  align-content: center;
}
```

And that’s just one of the [many, many ways to center things in CSS](https://css-tricks.com/the-state-of-css-centering-in-2026/).

## `attr()`

Did you know that the `[attr()](https://css-tricks.com/almanac/functions/a/attr/)` function has existed since the 1990s? I didn’t. But it’s gotten a supercharge in recent days and [now](https://amitmerchant.com/attr-function-types-css/) [supports](https://amitmerchant.com/attr-function-types-css/) [type casting](https://amitmerchant.com/attr-function-types-css/), i.e., fetching attribute values as more than string type. That means the function can handle values for things like `<color>`, `<percentage>`, and `<integer>` now… including `<custom-ident>`.

This is a big deal that opens up a lot of interesting possibilities, as [I’ve written about before](https://css-tricks.com/computing-and-displaying-discounted-prices-in-css/).

For example, Grid uses identifiers for [named grid areas](https://css-tricks.com/using-grid-named-areas-to-visualize-and-reference-your-layout/), and we can now use `attr()` to easily map grid items to their grid areas using those identifiers, or use them really anywhere where custom identifiers are supported, like [`container-name`](https://css-tricks.com/almanac/properties/c/container-name/).

```
<div class="grid-container">
  <div id="a" class="grid-item"></div>
  <div id="b" class="grid-item"></div>
  <div id="c" class="grid-item"></div>
</div>
```

```
.grid-container{
  grid-template-areas:
    "a a"
    "b c";
}

.grid-item {
    grid-area: attr(id type(<custom-ident>));
}
```

Like I said, this is a bargain for lean CSS. We can use the `id` values for the grid areas, and use `attr()` to link them together. This way, we don’t have to manually bind grid area names for _every_ element.

Just beware, because the updated `attr()` syntax is still not supported everywhere as I write this.

## `aspect-ratio`

Sometimes we can achieve brevity, in principle, even if rules aren’t trimmed or deleted. It’s the cognitive load that takes the cutback.

[`aspect-ratio`](https://css-tricks.com/almanac/properties/a/aspect-ratio/) is a perfect “responsive” feature that, like most CSS features in this article, started its journey elsewhere before reaching where it is now. I say “responsive” because it was initially introduced as a media query and only later became a standard property.

```
.card {
  width: 200px;
  aspect-ratio: 3 / 4;
}
```

Set up one dimension, then list the visual ratio the element has to maintain with that. The browser calculates the other dimension needed to keep that ratio. No more updating two values ([or hacking](https://css-tricks.com/aspect-ratio-boxes/)) to maintain proportions when sizing changes.

```
&:nth-of-type(1){
  aspect-ratio: 1; /* always square */
  width: 200px;
}

&:nth-of-type(2){
  aspect-ratio: 4 / 3; /* always wide rectangle */
  width: 200px;
}

&:nth-of-type(3){
  aspect-ratio: 0.5;  /* always portrait */
  width: 200px;
}
```

## `clamp()`

Responsive text might be relatively smaller in a smaller screen and larger in a larger screen so the words stay in proportion to their display area. However, there is such a thing as too small, or too big. Words could get blown up on a large monitor or turned into too much of a fine print in smaller devices.

We always had a way to not let that happen, to set some boundaries, i.e., minimum and maximum values, that the font sizes won’t cross. But hardly that was ever as simple as using [`clamp()`](https://css-tricks.com/almanac/functions/c/clamp/).

A single function that takes three values: minimum value, preferred value, and maximum value. If the current/preferred value falls below the minimum, it is treated as the minimum. If it exceeds the maximum, it is capped at the maximum.

In the past half a decade `clamp()` has become the gold standard for [setting up a fluid typography](https://css-tricks.com/almanac/functions/c/clamp/#fluid-typography), and might continue to be so for many decades to come.

```
font-size: clamp(2rem, 6vw, 4rem);
```

But, of course, it can be very useful any time we need both flexibility and boundaries at the same time. For example, instead of a long-winded chain of media queries, like this:

```
.element {
  width: 360px;

  @media (width > 400px) {
    width: 90vw;
  }

  @media (width > 600px) {
    width: 600px;
  }
}
```

…we can clamp those values together to get that responsive behavior, sans media queries:

```
width: clamp(360px, 90vw, 600px);
```

## `@starting-style`

If we want a “new” element to scroll into view, e.g., a notification, user control, or some content that goes from zero height to it’s full height, that sounds simple to do: add some sort of `transition` on it that goes from a `scale: 0` to `scale: 1`. But in reality, it could not have been more difficult. Like, bringing-in-JavaScript difficult.

The issue was that the `transition` effects could not be triggered like [`@keyframes`](https://css-tricks.com/almanac/rules/k/keyframes/) animation. However, a couple years ago, [`@starting-style`](https://css-tricks.com/almanac/rules/s/starting-style/) solved that, giving browsers a way to discern the before-appearance and after-appearance styles of an element and make a transition between the two:

```
#box {
  scale: 1;
  transition: 0.6s scale;

  @starting-style {
    scale: 0;
  }
}
```

To say this saved us some extra CSS code would be an understatement. It saved us from firing up the JavaScript engine for something as simple as this. We can even [transition an element from some size to its auto size](https://css-tricks.com/transitioning-to-auto-height/).

## `light-dark()`

I really like this one and it’s really quick. We can certainly allow users to toggle between “light” and “dark” modes using a media query to sniff their operating system preferences:

```
:root {
  --text: #333;
  --background: #eaeaea;
  /* etc. */

  @media (prefers-color-scheme: dark) {
    --text: #eaeaea;
    --background: #333;
    /* etc. */
  }
}
```

The more recent [`light-dark()`](https://css-tricks.com/almanac/functions/l/light-dark/)\` function [can simplify this in some cases](https://css-tricks.com/come-to-the-light-dark-side/). Declare it on an element’s property as a one-liner:

```
color: light-dark(#333, #eaeaea);
```

## Wrapping up

This is just a little taste of how I find CSS easier and more fun to write these days, thanks to modern features that tackle situations that used to require verbosity. Not all of them are super new, but it sometimes takes a little time before your muscle memory develops and they become your go-to approaches.

It’d be really cool to know what newer CSS you’re using to keep code slim. Share in the comments and maybe we can get a nice collection going that gives everyone more resources in their CSS tool belts.