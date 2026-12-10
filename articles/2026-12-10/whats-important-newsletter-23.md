---
title: "What’s !important Newsletter #23"
source: "https://css-tricks.com/newsletter/whats-important-23/"
publishedDate: "2026-12-08"
category: "css"
feedName: "css-tricks"
author: "Geoff Graham"
---

**\[Danny:\]** Here’s [Kevin Powell](https://css-tricks.com/author/kevinpowell/) saying [something positive about vibe coding as a pathway to learning how to code](https://bsky.app/profile/kevinpowell.co/post/3n2otjuy62k23), which is nice given how divisive AI is, especially in our industry. It’s also nice to see that vibe coding doesn’t necessarily suppress the desire to learn how to code, a stance that’s slightly more hopeful than others. And Kevin’s right, there have been many different pathways to learning how to code over the years, and this is just another one. Mine was Myspace.

Not entirely unrelated: Ahmad Shadeed talked about [the web losing its personality](https://ishadeed.com/article/web-personality/), AI’s undeniable role in that, but also where it’s useful. As somebody who’s sick of hearing about the hype as well as the hate, I find these kinds of views a bit more appetizing.

Anyway, regardless of what your front-end learning path looks like, this issue of **What’s !important** is pretty stacked and definitely for you!

* * *

![Chromatic How to ship Ul to a billion users](https://css-tricks.com/wp-content/uploads/2026/12/native-1200x600@2x-css-tricks-2-1024x512.png)

Agents can’t see the rendered UI or are too slow to check it at scale. Chromatic’s new Codex and Claude Code plugins fix that, with related visual diffs grouped so you review them together. Join the live session to see it in action, Q&A, and a peek at what’s next.

* * *

## Motion design with anchor positioning

What happens when an anchored element becomes anchored to something else? How do its styles change, can we add new styles, and can they be animated during the switch? [Preethi Sam](https://css-tricks.com/author/preethi/) explored the concept of [motion design with anchor positioning](https://blog.master.dev/motion-design-with-css-anchors/), answering those questions.

[![A CSS anchor positioning animation demo showing a red selection box moving between six time slots.](https://css-tricks.com/wp-content/uploads/2026/12/1.gif)](https://codepen.io/editor/rpsthecoder/pen/01a20cec-235b-7638-8565-bdec2f3d8b0e)

Also, in a follow-up article, Preethi tackled [elastic stretching with anchor positioning](https://blog.master.dev/elastic-stretching-ui-with-css-anchors/). This is a very cool concept with room for more experimentation, I bet.

## CSS mixins: the next big thing?

[Patrick Brosset](https://css-tricks.com/author/patrickbrosset/) gave us [the lowdown on CSS mixins](https://patrickbrosset.com/articles/2026-11-25-the-beauty-of-css-mixins/) — what they are (`@mixin` and `@apply`) and what they do, plus plenty of demos and a Mixin Zen Garden. I’ve been wondering for a while now what the next big thing in CSS will be. Well, I think it’ll be CSS mixins.

Roma Komarov took Patrick’s work a bit further, talking about [ways to use CSS mixins with scoped CSS](https://blog.kizu.dev/scoped-mixin-calls/).

Something that I’ve been hearing a lot of lately is CSS mixins being the final nail in the coffin for SASS. What do you think?

## CSS boolean operations proposal

I’m afraid of CSS shapes. That includes [`border-shape`](https://css-tricks.com/get-ready-for-the-powerful-css-border-shape-property/), [`clip-path`](https://developer.mozilla.org/en-US/docs/Web/CSS/Reference/Properties/clip-path), weird background hacks, and every flavor of SVG. I echo Roma Komarov’s sentiment that [`rect()`](https://developer.mozilla.org/en-US/docs/Web/CSS/Reference/Values/basic-shape/rect), [`circle()`](https://css-tricks.com/almanac/functions/c/circle/), [`xywh()`](https://css-tricks.com/almanac/functions/x/xywh/) and so on are simple enough, but everything else makes me anxious. [`corner-shape` clicked with me](https://css-tricks.com/what-can-we-actually-do-with-corner-shape/) though, and now it’s my go-to for CSS shapes. For Roma it’s boolean operations (i.e., union, subtract, intersect, and exclude, as seen in vector-based design tools).

Read all about [Roma’s thoughts on the idea of CSS boolean operations](https://blog.kizu.dev/boolean-operations-on-shapes/) and CSS shapes in general.

## CSS loops proposal

Take a look at Noam Rosenthal’s [proposal for repeating segments in `shape()`](https://github.com/w3c/csswg-drafts/issues/13862). That in itself is interesting enough, but it kinda turned into a discussion about how loops could work in CSS. The discussion seems fixated on a `loop()` function, which sounds like a good idea to me.

## Pointer-driven animations: no longer just a proposal

[As Bramus pointed out](https://bsky.app/profile/bram.us/post/3n32cfxwgxs2m), a CSS feature that’s recently gone from being a proposal to being on the standards track is [pointer-driven animations](https://www.w3.org/TR/2026/WD-pointer-animations-1-20261124/) (meaning, animations that are based on the position of the pointer). This was to be expected after [scroll-driven animations](https://css-tricks.com/unleash-the-power-of-scroll-driven-animations/) and [scroll-triggered animations](https://css-tricks.com/css-scroll-triggered-animations-first-look/).

Brecht De Ruyte introduced us to overscroll areas, which we can play around with in Chrome Canary. This exciting new feature includes a whole bunch of CSS properties, pseudo-classes, and pseudo-elements, as well as HTML attributes and JavaScript events that can be used to [build top drawers, bottom sheets, and other kinds of swipe-to-reveal patterns](https://utilitybend.com/blog/a-first-look-at-native-swipe-menus-with-overscroll-area-in-html). It appears to be a pretty extravagant feature, so who better than Brecht to explain it (using Vice City-themed demos)?

[![A Vice City-themed webpage demo showcasing a native HTML top drawer pattern.](https://css-tricks.com/wp-content/uploads/2026/12/2.gif)](https://codepen.io/editor/utilitybend/pen/01a21cf6-d255-795c-98a8-a9259a13a1f6)

## Writing speculation rules

I’ve wanted to learn about speculation rules for a while now, but I’m glad that I held off, as they’ve had several updates, gone through several changes, and they’ve also been inconsistent between browsers at times. However, Polypane have explored [speculation rules in detail](https://polypane.app/blog/writing-and-debugging-speculation-rules-with-polypane/) now that they’ve matured a bit, covering everything that we’d want to know about them.

If you’re not familiar, speculation rules ask web browsers to download and/or render web pages in a certain way for better web performance.

## Free button sounds

Here’s one for ya. [Free button sounds](https://buttons.joshwcomeau.com/). Yeah, _really_. Over 50 of ‘em. A cool project and website by Josh W. Comeau, who followed up with a tutorial showing us [how to create those beveled corners using the `corner-shape` CSS property](https://www.joshwcomeau.com/css/bevel-corners/), which is [something that I’ve been messing around with as well](https://codepen.io/mrdanielschwarz/pen/PwpXwbY).

![A webpage screenshot for Button Sounds by Josh W. Comeau featuring a dark CRT-styled background with a Sound Playground interactive panel.   ](https://css-tricks.com/wp-content/uploads/2026/12/3-1024x643.png)

* * *

We’ll skip the usual “new web platform features” section, as there isn’t much to say (it’s that time of year, you know?). Having said that, new versions of Chrome and Firefox ship later today, so keep an eye on our [Bytes](https://css-tricks.com/category/bytes/) section, as that’s where I post updates about that sort of stuff first.

* * *

**\[Geoff:\]** I said a little while back that I absolutely-in-no-way wanted to work on theming CSS-Tricks articles [when shipping the latest redesign](https://css-tricks.com/css-tricks-version-20/). The article template powers, like, 10,000 pages and posts across the site which means any changes — particularly whenever it comes to color — are likely to break _something_. But I got past that and decided to do it anyway.

![The dark and light mode versions of CSS-Tricks articles side-by-side.](https://css-tricks.com/wp-content/uploads/2026/12/css-tricks-article-theming.png)

I learned a lot in the process! The biggest lesson, perhaps, is that naming tokens is a lot headier than I imagined when working with the `light-dark()` function. I started out with a simple approach calling specific color tokens in the function’s arguments, like `--gray-2` and `--gray-9`, but found that had a short shelf life because those tokens are heavily tied to a specific color and value and are bound to change down the road.

The next lesson is that semantic token naming is also a bit constrained. I wanted to have something like ``light-dark(var(`--bg-light`), var(--bg-dark))`` but then I found myself with a ton of freakin’ tokens for very specific use cases. I decided instead to have one variable for “light-first” theming, `--light-dark`, and a second for “dark-first” theming, `--dark-light`. That works out extremely well, and can be overridden on an element-by-element basis.

I actually summed this stuff up [in a recent post](https://css-tricks.com/using-light-dark-without-getting-caught-out/). But one thing I didn’t get into is that I fear going all-in on `light-dark()` could wind up being a load of future technical debt. The function is so dang cool but it also feels constrained only supporting two values. I guess it makes sense that supporting multiple color themes would be a big enough overhaul for yet a another redesign, so it might not matter anyway.