---
title: "frame-sizing"
source: "https://css-tricks.com/almanac/properties/f/frame-sizing/"
publishedDate: "2026-12-15"
category: "css"
feedName: "css-tricks"
author: "Daniel Schwarz"
---

**Experimental:** Check [browser support](#browser-support) before using this in production.

The `frame-sizing` CSS property makes the horizontal _or_ vertical size of an `<iframe>` that of its embedded document. This is useful for embedding forms and many other types of widgets cleanly with their intrinsic sizing, instead of having to estimate their dimensions with hard values.

```
iframe {
  /* Default value */
  frame-sizing: auto;  /* Physical sizing values */
  frame-sizing: content-width;
  frame-sizing: content-height;

  /* Logical sizing values */
  frame-sizing: content-inline-size;
  frame-sizing: content-block-size;
}
```

## Some possible gotchas

In that demo above, the content width of the embedded document totals `32rem`, therefore `frame-sizing: content-width` sets the `width` of the `<iframe>` to `32rem`. Great, but what counts as “content” exactly? Because if we add some `margin` to the `<body>` (or something like that), the top and left margins are included in the `<iframe>`, but the bottom and right margins are cut off?

In short, _this_ is what `frame-sizing` considers content:

![A full-width purple rectangle with white text that says frame-sizing content-width. A red border is drawn around it shoeing the element's boundary.](https://css-tricks.com/wp-content/uploads/2026/12/s_E77FE8FB812CF20852B6F98D409D31827B709B8C3CD4298F15A395838524F5A7_1792995711214_frame-sizing.png)

Can we fix this? Absolutely. From the embedded document:

```
body {
  /* Unset any margins */
  margin: unset;  /* Use padding instead */
  padding: 0.5rem;
  /* Then declare this */
  width: max-content;
}
```

Or, working in an `<iframe>`:

```
iframe {
  frame-sizing: content-width;  /* content-width + cut-off margin */
  width: calc-size(max-content, size + 0.5rem);
}
```

Another note working with `frame-sizing`: Notice in that last code example how we can only make one dimension of the `<iframe>` the same size as that of its embedded document (for example, the width but not the height, or the height but not the width). This is a shame, but Bramus has a demonstration where `frame-sizing: content-height` is used to include a `<form>` of unknown height, but the `<iframe>` and its embedded `<form>` are fluid anyway.

That shows us that `frame-sizing` doesn’t always need to be totally adaptive:

Finally, an `<iframe>` has a default `width` (`300px`) and `height` (`150px`), but when `frame-sizing` is used, these default sizes become _minimum_ sizes instead:

## Basic use

`frame-sizing` itself is simple enough to implement, but actually making `<iframe>`s responsive requires a bit of setup.

First, the embedded document must have the following meta tag:

```
<meta name="responsive-embedded-sizing" content="allow-origins=*">
```

Or, to limit `frame-sizing` to specific origins, you know, for security:

```
<meta name="responsive-embedded-sizing" content="allow-origins=http://site.com https://site.com http://www.site.com https://www.site.com">
```

This allows the `<iframe>` to read the embedded document’s content size. `frame-sizing` won’t work without it.

### What if the content size changes?

If the content size changes, `frame-sizing` won’t update the `<iframe>` size accordingly unless the embedded document calls `window.requestResize()`, like this:

## Specification

The `frame-sizing` CSS property is defined in the [CSS Box Sizing Module Level 4 specification](https://drafts.csswg.org/css-sizing-4/#responsive-iframes), which currently has the Editor’s Draft status. This means that it may change before it becomes a Candidate Recommendation for browsers to implement.

## Browser support

As of November 2026, it’s a Chrome-only feature.