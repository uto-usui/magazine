---
title: "An Angled Tag, Five Ways"
source: "https://blog.master.dev/an-angled-tag-five-ways/"
publishedDate: "2026-12-05"
category: "css"
feedName: "Frontend Masters Blog"
author: "Chris Coyier"
---

You need to make this shape:

![Solid red parallelogram with rounded corners on a white background](https://i0.wp.com/blog.master.dev/wp-content/uploads/2026/12/Screenshot-2026-12-05-at-8.16.49-AM.png?resize=1024%2C370&quality=80&ssl=1)

Let us count the ways.

## Using SVG

Inline SVG can certainly do it. No browser support concerns here. Here’s inline `<svg>`, but it could be an `<img>` or `background-image` pointing to an `.svg` file.

If you’re aiming to use it as a button or something, with content inside it, the inline SVG is a bit cumbersome to work with. You could use `<text>` inside it or something, but honestly you don’t see that very often, as it has unusual limitations, like it can’t wrap. But if this is more of a design element like an icon or part of a logo, it’s pretty nice, as you have as much design control you have with anything else, and extra stuff like SVG filters available.

## Using Masks (with SVG)

Now that we have the SVG file, we could make it a file, and then use that file as a mask.

Making is a fine approach usually; it looks sharp, scales well, and is well-supported. It just comes with some downsides worth thinking about, like how content that might actually render in the masked area will be, well, masked.

You’d have to account for that space with some padding or whatnot.

But beyond that, anything _else_ that renders outside the element is _also masked_. No outlines, box-shadows, etc. They will all be masked. The button above uses both and you can’t see them.

It’s worth pointing out that while we’re masking here, we do already have the `.svg` file that we could use as a `background-image` which would remove these masking restrictions, but it would just be “fake” in that any borders, outlines, shadows, etc wouldn’t actually follow the background shape.

## Using `clip-path`

What makes this shape kind of hard is the curved corners. Otherwise we could use `clip-path: polygon()` with just four points, and it would be pretty chill. We could still use that with so many points that you can’t tell that it isn’t truly curved, but that’s janky.

Fortunately, we have `clip-path: shape()` now and `shape()` is capable of curves. It’s pretty cool.

`.tag {   clip-path: shape(     from 9% 10%,     curve to 13% 0% with 10% 0%,    /* top-left */     line to 93% 0%,     curve to 98% 20% with 100% 0%,  /* top-right */     line to 91% 90%,     curve to 87% 100% with 90% 100%, /* bottom-right */     line to 7% 100%,     curve to 2% 80% with 0% 100%,   /* bottom-left */     close   ); }`Code language: CSS (css)

There is a fallback in the demo above for an angled tag with no curved corners just for funzies, but support is pretty good.

`.tag { /* fallback */ } @supports (clip-path: shape(from 0 0, line to 1px 1px)) {   .tag { /* progressive enhancement */ }  }`Code language: CSS (css)

This `clip-path()` approach has the same limitations as the `mask` stuff above. Once you’re clipping, you lose _anything_ outside the clipped path, like borders, outlines, shadows, positioned pseudo elements, etc. Not ideal really.

## Using `border-shape`

I’d say `border-shape` is a bit of an upgrade from `clip-path`. It still clips the content _inside_, but it _doesn’t clip the stuff outside._ This removes a significant limitation from clipping or masking.

Here’s an example of using `border-shape`, which has [less browser support](https://caniuse.com/wf-border-shape), but the path is kept in a custom property so we can make a `clip-path` fallback from the same function value.

In a supporting browser, it means we can render stuff outside of the shape we’re drawing with no problem!

![Two red banners with bold white “RACING” text and yellow star accents on a patterned background.](https://i0.wp.com/blog.master.dev/wp-content/uploads/2026/12/Screenshot-2026-12-05-at-1.46.24-PM.png?resize=759%2C1024&quality=80&ssl=1)

Firefox on the top, a non-supporting browser with a clip-path fallback, and Chrome below where border-shape is doing it’s thing.

## Using `skewX`

This is the one my brain thought of first. We start with a regular rounded rectangle, then just skew it up!

`.tag {   --skew: 19deg;   aspect-ratio: 3;   border-radius: 14px;   transform: skewX(calc(var(--skew) * -1)); } .tag-content {   /* Skew back the other way so the content stands upright. */   transform: skewX(var(--skew)); }`Code language: CSS (css)

We skew the “inside” the opposite amount so it doesn’t look skewed. Classic trick.

This is actually what started it all, because I was trying to replicate this “tag” design for “Audio Fidelity” on these old-school record covers.

![Vintage album cover showing a couple relaxing on a sofa beside a candelabra, with text describing intimate and lush music by the Vardi sextette.](https://i0.wp.com/blog.master.dev/wp-content/uploads/2026/12/Screenshot-2026-12-05-at-2.07.42-PM.png?resize=447%2C1024&quality=80&ssl=1)

I was honestly just screwing around. I don’t know what those tags mean or even really what they say, I just thought it was a interesting challenge to try to do in multiple ways.