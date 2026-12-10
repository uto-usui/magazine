---
title: "5 Cool CSS Features That Turned Baseline in 2026"
source: "https://blog.master.dev/5-cool-css-features-that-turned-baseline-in-2026/"
publishedDate: "2026-12-09"
category: "css"
feedName: "Frontend Masters Blog"
author: "Preethi Sam"
---

I’m pretty sure it was January 2026… yesterday. I must’ve blinked. The world of CSS, however, moved at a steady pace. There were a handful of new proposals, plenty of browser support rollouts, and several Baseline additions.

Since ~2020, any HTML, CSS, and JavaScript feature donning the Baseline badge has been deemed safe to use across major web browsers due to its widespread support.

Let’s take a look at some of the notable CSS features that received the Baseline status in this year’s batch.

## `@scope`

`@scope (<scope-start>) to (<scope-end>) { }`Code language: CSS (css)

This one’s my favorite on the list. `@scope` became Baseline in early spring just as we were finally settling into the new year.

To define it, I’d say `@scope` is CSS **selector matching isolated to a DOM subtree**, with no added selector specificity. In other words, selection self-containment at its best.

In `@scope`, selectors are matched only within the subtree originating from the scope root. Which means the styles we put down for an element and its descendants (excluding any declared as scope limit) will not leak into identical selector rules elsewhere.

It’s good for donut selection, as well as just compartmentalizing component or module rulesets.

[A drill-down menu using `@scope`](https://blog.master.dev/the-drill-down-menu-with-details-and-scope/):

## Container Style Queries

`@container style(<style-feature>) { }`Code language: CSS (css)

The container queries in general moved from proposal to browser support relatively (and remarkably) quickly.

Alas, for the style queries specifically, some expectations had to be managed when we realized we wouldn’t be able to query standard CSS properties just yet.

Not all was lost, though. It turned out that, unlike standard properties, **querying the custom properties was safer**, with less risk of styling loops, and thus came to fruition with no hiccups.

In 2023, its first browser release happened, and full browser support was achieved in late spring of this year, making the container style queries officially Baseline.

It’s useful for state-driven and context-aware styling, like for themes. Also just to craft some easy-to-comprehend conditions.

[Using style queries with `true` or `false` values](https://blog.master.dev/true-or-false-in-css/):

## `sibling-*`

`sibling-count() sibling-index()`Code language: CSS (css)

We all saw this one coming. It was just a matter of time.

The `sibling-*` functions proposal had been around for a while, and last year we celebrated their browser rollouts, thinking of the countless `:nth-child()` selectors dodged in the future by being able to **use index values in computations**.

A brand new era for staggered animations was born, among other things.

But Firefox needed a bit more time to do some rearrangements in its architecture to be able to pull live values from tree counting.

And this August, `sibling-*` functions achieved Baseline status with that month’s Firefox stable release.

[A staggered effect using these functions](https://blog.master.dev/staggered-animation-with-css-sibling-functions/):

## `progress()`

`progress( [no-clamp]? value, start, end )`Code language: CSS (css)

The fall saw an unexpected (for me) but cordially welcomed addition to the Baseline roster: CSS `progress()`.

It’s a piece of math made simple, and is highly adaptable because the function returns a unitless number that can work with other units.

What’s the math? **Map a value range between 0 and 1.**

What’s it useful for? Responsive layouts, fluid scaling, normalization of units, just to name a few. You can also use it as a flag of sorts to know where a value falls in a given range.

[Progressive display with `progress()`](https://blog.master.dev/comparing-values-with-css-progress/):

`scroll( [ <scroller> || <axis> ]? ) scroll-timeline: [ <dashed-ident> <axis>? ]#  view( [ <axis> || <inset> ]? ) view-timeline: [ <dashed-ident> [ <axis> || <inset> ]? ]#  animation-timeline: <single-animation-timeline>#  timeline-scope: --my-scroll, --my-view;`Code language: CSS (css)

I’ll bookmark this year in CSS with scroll-driven animations.

The early proposals for this feature predate the pandemic. Over the last few years, browser support grew steadily, as did the visual effects on many carousels out there. In fact, it’ll be rare now to see a carousel not embodied by some kind of scroll-driven spirit.

Whole-page scrolling effects such as content reveal and scrollytelling also got a boost, and these animations are useful even when scrolling isn’t involved.

But the cherry on top was the `timeline-scope` property, which was also what held back full support for scroll-driven animations, due to Firefox lacking support for it.

With `timeline-scope`, the **scrolling on an element can animate other elements** on the page if the timeline is hoisted up to a common ancestor.

This October, that last hurdle was crossed, earning a Baseline title for this much-loved feature.

[Refraction effect with `view()`](https://blog.master.dev/background-image-refraction-in-css/):

* * *

Congrats and thanks to everyone involved in the development and implementation of these features and many others.

On to next year!

`#2027-baseline {   cursor: wait; }`Code language: CSS (css)