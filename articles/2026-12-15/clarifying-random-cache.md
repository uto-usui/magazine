---
title: "Clarifying random() Cache"
source: "https://css-tricks.com/css-random-cache/"
publishedDate: "2026-12-14"
category: "css"
feedName: "css-tricks"
author: "Geoff Graham"
---

This is something that came up in the [CSS-Tricks member community](https://css-tricks.com/memberships/) the other day when discussing [Mat Marquis’ epic `random()` article](https://piccalil.li/blog/understanding-css-random/), which is the most thorough read about the function as a whole that I’ve seen.

There’s one part in Mat’s piece that got us talking that I think is worth highlighting. I thought I’d take a stab at it. Well, the best I can. _Cache_ is a loaded dev term and we have to put on a different mental hat to unpack what it means in the context of randomly-returned values in CSS, as opposed to say, serving a cached stylesheet.

[The spec is still very much in draft mode](https://drafts.csswg.org/css-values-5/#random) as I write this, so things may perhaps change. And things quickly get messy, so I find it’s often helpful to sum things up right at the git-go:

You write

Shared across `random()` calls?

Shared across elements?

`random(a, b)` (same as `auto`)

❌ Nope

❌ Nope

`random(--x, a, b)`

✅ Yep

✅ Yep

`random(--x element-scoped, a, b)`

✅ Yep

❌ Nope

`random(element-scoped, a, b)`

✅ Yep

❌ Nope

`random(--x property-scoped, a, b)`

❌ Nope, per property

✅ Yep

`random(fixed 0.5, a, b)`

❌ No roll, period.

✅ Same everywhere

* * *

At its simplest, _caching_ `random()` values is less about the values we get when refreshing a page than it is about how those values are shared between elements and between calls.

I’m finding it helpful to think about it in terms of rolling dice 🎲.

## Basic randomness

CSS `random()` rolls a die and returns whatever it lands on. Say we’re working with `.card` elements that have a random `width` and `height:`

```
.card {
  /* Random 🎲 height between 100px → 600px */
  height: random(element-scoped property-index-scoped, 100px, 600px);

  /* Random 🎲 width between 100px → 600px */
  width: random(element-scoped property-index-scoped, 100px, 600px);
}
```

It gets more basic than that because the `auto` keyword abstracts the `element-scoped` and `property-index-scoped` keywords. We’ll get into keywords later.

```
.card {
  /* Random 🎲 height between 100px → 600px */
  height: random(auto, 100px, 600px);

  /* Random 🎲 width between 100px → 600px */
  width: random(auto, 100px, 600px);
}
```

…which becomes even more basic because `auto` is the default:

```
.card {
  /* Random 🎲 height between 100px → 600px */
  height: random(100px, 600px);

  /* Random 🎲 width between 100px → 600px */
  width: random(100px, 600px);
}
```

It’s like we’re getting two rolls: one random value for the `.card`‘s `height` and another random value for the `.card`‘s `width`.

![A rectangular shape.](https://css-tricks.com/wp-content/uploads/2026/11/css-random-one-roll-each-property.webp)

And those two values are random (uncached/unshared) for every other `.card` element on the page. Different rectangles all around.

![Three rectangles with different dimensions on the same row.](https://css-tricks.com/wp-content/uploads/2026/11/css-random-cache-1.webp)

And no, this has nothing to do with stylesheet caching. `random()` will roll the dice on every page load.

![](https://css-tricks.com/wp-content/uploads/2026/11/css-random-cache-2.webp)

## Random values per element

The `element-scoped` keyword all by its lonesome replaces `auto` (which is shorthand for the `element-scoped property-index-scoped` properties). That drops the property/index part, so every call on the same element now shares one roll, and each card gets its own roll.

Or maybe a better way of saying it is that each `.card` gets its own roll and spits out a differently sized square.

```
/* One 🎲 roll per card */
.card {
  height: random(element-scoped, 100px, 600px);
  width: random(element-scoped, 100px, 600px);
}
```

![Three differently sized squares side by side.](https://css-tricks.com/wp-content/uploads/2026/11/css-random-cache-3.webp)

Wait, what?! Squares?! Those aren’t rectangles! The `.card`s are indeed different sizes, but they’re perfectly square, too. There’s no hidden name here. The browser builds a cache name from four slots:

1.  the dashed-ident,
2.  a property/index string,
3.  an element identifier, and
4.  the document.

With `element-scoped` alone, the first two slots are `null`, so width and height produce the same cache name on a given card. That means one roll per card, applied to both. Imagine something like this:

```
/* Pseudo-code */
.card {
  height: random(null element-scoped, 100px, 600px);
  width: random(null element-scoped, 100px, 600px);
}
```

…where the two `null`s match on the same element share the same roll. And each `.card` is still its own randomly-generated square size because they are `element-scoped`. The same roll for each property. A separate roll for each element.

You might think (as I did) that we can make ALL THE THINGS square leaving `element-scoped` out of the mix:

```
.card {
  height: random(100px, 600px);
  width: random(100px, 600px);
}
```

But that’s not technically correct. If you leave the keyword out, you get `auto`, which again, is `element-scoped property-index-scoped`. Width and height get separate rolls, and so does every card. That’s the rectangle behavior from the start of the article.

```
.card {
  height: random(auto, 100px, 600px);
  width: random(auto, 100px, 600px);

  /* Same as: */
  height: random(100px, 600px);
  width: random(100px, 600px);
}
```

And we’re back to random rectangles just like the default usage: one roll for each property per `.card` element on the page. The end is the beginning is the end.

## Same random value for all properties and elements

So, how do we get perfect equally-sized squares for all of the cards? As in “One Roll to Rule Them ALL”?

I mean, we could simply make one roll for the `width` property `property-index-scoped`, slap `aspect-ratio` on there and call it a day, right?

```
.card {
  width: random(property-index-scoped, 100px, 600px); /* 🎲 Roll 1 */
  aspect-ratio: 1;
}
```

That absolutely works and it’s the right approach. But ignoring that for the sake of explanation, let’s say we really, really want to go all-in on an all-random approach. We can certainly do that relying on a named cache-key:

```
/* One 🎲 to rule them all!  */
.card {
  width: random(--size, 100px, 600px);
  height: random(--size, 100px, 600px);

  /* Same as: */
  width: random(--size, 100px, 600px);
  aspect-ratio: 1;
}
```

_Voil_à:

![Three equally sized squares side by side.](https://css-tricks.com/wp-content/uploads/2026/11/css-random-cache-4.webp)

Two approaches, same result. But `aspect-ratio` is clearly easier to read and write.

## Random value per property

OK, back to rectangles. The `property-scoped` keyword gives us random rectangular dimensions that are shared with all other `.card` components:

```
/* One 🎲 per property, shared with all cards */
.card {
  /* Random 🎲 height between 100px → 600px */
  height: random(--height property-scoped, 100px, 600px);

  /* Random 🎲 width between 100px → 600px */
  width: random(--width property-scoped, 100px, 600px);
}
```

…which is a long way of writing:

```
.card {
  height: random(property-scoped, 100px, 600px);
  width: random(property-scoped, 100px, 600px);
}
```

It’s a little confusing to me when to use dashed-idents. I thought the idents were about differencing scoped properties, but it turns out they are more about sharing scoped properties between components. Let’s dig in that because it’s wild.

## Sharing random values between components

Why on earth would you use dashed-idents at all? It makes sense when we’re dealing with a more complicated example where perhaps multiple components share the same randomly-generated value. Like, maybe we have a `.banner` component where we want to re-use the `--width`. In this case, the dashed-ident acts as a namespace to share (cache) the same value with other components:

```
.card {
  width: random(--width property-scoped, 200px, 600px); /* 🎲 Roll 1 */
  height: random(--height property-scoped, 200px, 600px); /* 🎲 Roll 2 */
}

.banner {
  /* Same 🎲 as the card width */
  width: random(--width property-scoped, 200px, 600px); /* 🎲 Same as Roll 1 */
}
```

In this case:

-   The first roll sets the first card width.
-   That width is `property-scoped` to keep it distinct from any other random properties on the card.
-   The banner’s width has the same matching ident (`--width`) as the card width.
-   The card width and banner width match.

![Three rectangles in a row. The first and third share the same width but not the same height. The second is its own width and height.](https://css-tricks.com/wp-content/uploads/2026/11/css-random-cache-5.webp)

I’m going to muddy the water here because **each `random()` `property-scoped` adds the property name to the cache name**. Huh?

It helps to look at a slightly different example where all `random()` instances have the same dashed-ident (`--size`):

```
.card {
  width: random(--size property-scoped, 100px, 600px); /* 🎲 Roll 1 */
  height: random(--size property-scoped, 100px, 600px); /* 🎲 Roll 2 */
}

.banner {
  width: random(--size property-scoped, 100px, 600px); /* 🎲 Roll 1 */
}
```

Behind the scenes, the CSS looks more like this:

```
.card {
  width: random(--size ua-width, 100px, 600px); /* 🎲 Roll 1 */
  height: random(--size ua-height, 100px, 600px); /* 🎲 Roll 2 */
}

.banner {
  width: random(--size ua-width, 100px, 600px); /* 🎲 Roll 1 */
}
```

…where `ua-*` is a `<random-ua-ident>` auto-generated by the browser (i.e., user agent, hence “`ua`“) based on the property it’s linked to (e.g., `width`). We don’t write those, the browser does. Now we can have random property values on the same element but share those values between matching elements _and_ components, even with the same ident!

And notice that the random ranges are the same in each component. The ranges can differ. The dashed-ident is what carries over, meaning the roll carries over to other components with that same name.

```
.card {
  width: random(--size property-scoped, 100px, 600px); /* 🎲 Roll 1 */
  height: random(--size property-scoped, 100px, 600px); /* 🎲 Roll 2 */
}

.banner {
  width: random(--size property-scoped, 200px, 600px); /* 🎲 Roll 1 */
}
```

It just might not look that way:

![](https://css-tricks.com/wp-content/uploads/2026/11/css-random-09-1024x412.webp)

We’ll poke at why that happens in the next section.

The ident can still be useful because, with `property-scoped`, each component width and height get separate rolls even though they share an ident.

![Three squares in a row. The first two are the same size, the third is smaller.](https://css-tricks.com/wp-content/uploads/2026/11/css-random-cache-7-1024x501.webp)

At least, I think that’s helpful where idents could clash?

Un-scope the property and we get the same roll per property per matching element _and_ component. In this example, we get consistently sized squares.

```
.card {
  height: random(--size, 100px, 600px); /* 🎲 Roll 1 */
  width: random(--size, 100px, 600px); /* 🎲 Roll 1 */
}

.banner {
  height: random(--size, 100px, 600px); /* 🎲 Roll 1 */
  width: random(--size, 100px, 600px); /* 🎲 Roll 1 */
}
```

Another way to RULE THEM ALL! The only difference from the earlier consistent square example is that we’ve supplied a different component with the same ident to share the random values.

![Three equally sized squares on the same row.](https://css-tricks.com/wp-content/uploads/2026/11/css-random-10.webp)

## About random ranges

You might think (again, as I did) that all random ranges have to be the same to share a roll just like that last example. Wrong! They still share the same roll, but **what the dice rolls is relative to the range**.

In other words, a roll is not returning an exact size, like `200px`, but a base value between `0` and `1` instead, like `0.5`.

Let’s say we do indeed roll a `0.5`. Here’s how that evaluates for each range:

```
.card {
  /* 🎲 Roll: 0.5 */
  height: random(--size, 200px, 700px); /* 200 + 0.5 × 500 = 450px */
  width: random(--size, 100px, 600px); /* 100 + 0.5 × 500 = 350px */
}

.banner {
  height: random(--size, 100px, 300px); /* 100 + 0.5 × 200 = 200px */
  width: random(--size, 100px, 900px); /* 100 + 0.5 × 800 = 500px */
}
```

All component property `random()` calls with matching `--size` scale their ranges by the same roll.

![Three rectangles in a row. First two are the same size, third is different.](https://css-tricks.com/wp-content/uploads/2026/11/css-random-11.webp)

I know, confusing. I’m still wrapping my head around all this, too. But it gets clearer once you understand that `random()` returns two values — one between the range and a base value between `0` and `1` — and then grok the arithmetic.

## Using random values in custom properties

The spec has a [note about this](https://drafts.csswg.org/css-values-5/#random-caching):

> The evaluation semantics of [custom properties](https://drafts.csswg.org/css-variables-2/#custom-property) can make [random functions](https://drafts.csswg.org/css-values-5/#css-random-function) act a little unpredictably if you’re not careful.

Looking at the spec’s own example:

```
.square-or-rect {
  --size: random(100px, 500px);
  width: var(--size);
  height: var(--size);
}
```

The big gotcha? I think it’s that `random()` isn’t evaluated on the variable itself, but where `var()` is used. In other words, the width and height will come out to different random values. It’s like two rolls, one for each property.

```
/* (1) Unregistered variable */
.square-or-rect {
  --size: random(100px, 500px);
  width: var(--size); /* 🎲 Roll 1 */
  height: var(--size); /* 🎲 Roll 2 */
}
```

Let’s look at other scenarios building off the spec’s example.

```
/* (2) Unregistered variable with named cache key */
.card {
  --size: random(--roll, 100px, 500px);
  width:  var(--size); /* 🎲 Roll 1 */
  height: var(--size); /* 🎲 Roll 1 */
  /* All cards share the same roll */
}

/* (3) Custom property, declared on :root  */
@property --size {
  syntax: "<length>";
  inherits: true;
  initial-value: 100px;
}

:root {
  --size: random(100px, 500px);
}

.card {
  width: var(--size); /* 🎲 Roll 1 */
  height: var(--size); /* 🎲 Roll 1 */
  /* All cards share the same roll */
}

/* (4) Custom property, declared on element */
@property --size {
  syntax: "<length>";
  inherits: true;
  initial-value: 100px;
}

.card {
  --size: random(100px, 500px);
  width: var(--size); /* 🎲 Roll 1 */
  height: var(--size); /* 🎲 Roll 1 */
  /* Other cards get their own roll */
}
```

I guess custom properties/variables are most useful where the same random range is reused. Or maybe when working with certain types of values in the range. Otherwise, it just makes things less readable.

## OK, my head hurts

I’m going to stop things here. There are more nuances for sure (like we didn’t really get into the `fixed` keyword). I just find it useful to write this stuff down. And then re-write it. And re-write it. And…

No go read [Mat’s article](https://piccalil.li/blog/understanding-css-random/) over at Piccalilli!