---
title: "What’s !important Newsletter #24"
source: "https://css-tricks.com/newsletter/whats-important-24/"
publishedDate: "2026-12-22"
category: "css"
feedName: "css-tricks"
author: "Geoff Graham"
---

This is it — the last issue of the year! Honestly, I’m surprised at the amount of CSS content out there at this time of year. Like the last issue, this one is absolutely packed. What a great way to close out 2026!

* * *

## Swipeable cards with CSS carousels

Chris Coyier took CSS carousels for a spin for this [swipeable cards tutorial](https://blog.master.dev/swipeable-cards-step-by-step/). Bánh Mì because I’m heading that way, and love Bánh Mì.

[![A CodePen preview showing a sandwich carousel with a central orange Bánh Mì card flanked by partially visible Reuben and BLT cards.](https://css-tricks.com/wp-content/uploads/2026/12/1.png)](https://codepen.io/editor/chriscoyier/pen/01a2655d-b106-7185-a5d4-91462e412f62)

* * *

## Another look at `text-box`

Carmen Ansio explored [`text-box` in impressive detail](https://www.carmenansio.com/articles/text-box-trim/). It’s not new, but it _is_ Baseline: Newly Available now, so it’s worth another look, especially since it hasn’t received the love that it deserves. I kinda missed it when I was writing up the last issue, but better late than never, right?

![A typography diagram showing the word Type aligned to labeled ascent, cap height, x-height, baseline, and descent lines.](https://css-tricks.com/wp-content/uploads/2026/12/2.png)

Source: [Carmen Ansio](https://www.carmenansio.com/articles/text-box-trim/).

I’d just like to point out one thing though: if you’re using the shorthand with the `trim-both` keyword (e.g., `text-box: trim-both cap alphabetic`), you don’t need to include `trim-both` as it’s the default value (e.g., `text-box: cap alphabetic` is fine).

* * *

## Understanding the confusing `@starting-style`

This [explanation of the `@starting-style` at-rule](https://piccalil.li/blog/a-primer-on-the-starting-style-rule/) by Felix Graßl is apparently the one that I needed. Now, I’ve used `@starting-style`. I use it _currently_, but I just didn’t get it until now. For transitioning dialogs, I was copying and pasting some CSS code that I had somehow gotten to work via trial and error. Like, why can’t I just declare the initial styles and then the new styles on `:hover` or `:open`, or whatever?

Well, Felix’s primer on `@starting-style` makes it all make sense, even to a five-year-old like me.

* * *

## Remember `<datalist>`?

Heydon Pickering went [into `<datalist>`](https://heydonworks.com/article/the-datalist-element/), which I thought was deprecated. Turns out it works in all web browsers, but not consistently, and it can be tough to style. Otherwise, think of it as half `<input>` and half `<select>`.

I tried `<datalist>` _years_ ago as an alternative to a `<select>` containing every Pokémon name. There weren’t 1,025 different species at the time, but there was still a lot, and so `<datalist>` made it so that users could type the first few letters and then the matching options would show up in the list.

[`<select>` got an upgrade](https://css-tricks.com/abusing-customizable-selects/) after _many_ years. `<datalist>` next?

* * *

## Link parameters explained

SVGs are cool because they’re basically images that you can style. However, if you’re using an SVG file as an `<img>` source or as the URL of `background-image`, there’s not much that we can do. At least, that was the case until [link parameters](https://patrickbrosset.com/articles/2026-12-07-what-if-your-svg-could-take-arguments/), which enable us to pass CSS values into external SVGs, as explained by [Patrick Brosset](https://css-tricks.com/author/patrickbrosset/):

```
.my-svg-image {
  link-parameters:
    param(--color-1: red),
    param(--color-2: blue);
}

.my-svg-image {
  background-image: url("sprite.svg" param(--icon-color: red));
}

.my-element {
  background-image:
    url("icon.svg" param(--icon-color: red)),
    url("other.svg");
}
```

* * *

## More about the Web Install API

Patrick, along with Lia Hiscock and Kristin Lee, gave us a bit [more information about the Web Install API](https://blogs.windows.com/msedgedev/2026/12/10/making-the-web-a-better-place-to-discover-and-install-apps/). This comprises two interfaces for installing progressive web apps: the `<install>` HTML element and the more advanced `navigator.install()` JavaScript method.

* * *

## Cyd Stumpel on view transitions and `:navigation-source`

While I’ll miss Cyd Stumpel’s old website design, which I’ve revisited numerous times when in dire need of inspiration, [the new one](https://cydstumpel.nl/) is pretty sweet. Is anybody else embracing the whole “new year, new site” thing this year?

Anyway, in her redesign retrospective, Cyd talked about the [problems she faced with view transitions and how `:navigation-source` could fix them](https://cydstumpel.nl/blog/crap-do-i-already-need-to-rebuild-all-my-view-transitions-with-navigation-source-now/) in the future.

![A screenshot of the Cyd Stumpel creative developer portfolio featuring a tilted blog post preview in bold magenta text overlaid on the main page layout, facilitated by a cross-document view transition.](https://css-tricks.com/wp-content/uploads/2026/12/3-1-scaled.png)

Source: [Cyd Stumpel](https://cydstumpel.nl/blog/crap-do-i-already-need-to-rebuild-all-my-view-transitions-with-navigation-source-now/).

* * *

## CSS Wrapped 2026

As with previous years, Chrome walked us through everything that they shipped over the last year in [CSS Wrapped 2026](https://chrome.dev/css-wrapped-2026/). Even if you follow [this kind of thing](https://css-tricks.com/category/bytes/) already, it’s a very smooth scroll-driven walkthrough with lovely video animations, and I always appreciate it when somebody takes the time to present content as an editorial feature.

![A colorful CSS Wrapped 2026 webpage graphic on a dark background featuring playful geometric shapes, a Chrome logo, a smiling hand cursor, a dinosaur icon, and a circular scroll down badge.](https://css-tricks.com/wp-content/uploads/2026/12/4-scaled.png)

* * *

## HTMHell Advent Calendar 2026

Another fun end-of-year tradition that I love is the [HTMHell Advent Calendar](https://www.htmhell.dev/adventcalendar/), where we get 24 HTML-focused posts starting from the 1st of December.

Of course, we’re 22 posts in with two more to go at this point, so there’s some mighty fine reading to be done there, but what better time of year to do it? Grab a hot spiced or mocha latte and disappear for an hour or two.

**Note:** this is Manuel Matuzović’s project, but the posts are written by a wide range of authors.

* * *

[![The CSS-Tricks star logo four times getting progressively darker and blurrier from right to left.](https://css-tricks.com/wp-content/uploads/2019/08/css-tricks-logo-blur-1024x512.png)](https://css-tricks.com/memberships/)

A monthly membership unlocks access to a growing list of perks, from a lively Discord server, shop discounts, free swag, and more as we add stuff along the way. Starting at just $5/month.

## New web platform features and updates

-   [Firefox 162](https://developer.mozilla.org/en-US/docs/Mozilla/Firefox/Releases/162)
    -   [Cross-document view transitions](https://css-tricks.com/cross-document-view-transitions-part-1/) (now Baseline)
    -   [`background-clip: border-area`](https://css-tricks.com/almanac/properties/b/background/background-clip/#:~:text=border%2Darea,-%3A%20Clips) (now Baseline)
    -   [`:heading`, `:heading()`, `headingoffset` and `headingreset`](https://blog.master.dev/overriding-heading-levels-with-the-headingoffset-html-attribute/) (no Chrome support)
-   [Safari 27.3](https://webkit.org/blog/18661/webkit-features-for-safari-27-3/)
    -   _This update is friggin’ massive!_

Remember you can [get a full stream of these updates](https://css-tricks.com/category/bytes/)!

* * *

## New CSS-Tricks posts

Have you missed anything from the CSS-Tricks blog? Oh dear, I hope not. Let’s leave _that_ nasty habit in 2026, shall we? Don’t worry, I never follow my new year’s resolutions either, so going forward, I’ll scoop up our recent posts and list them here:

-   [Remixable Scrollytelling With Animation Timelines](https://css-tricks.com/scrollytelling-css-animation-timelines/) by [Lee Meyer](https://css-tricks.com/author/leemeyer/)
-   [Clarifying `random()` Cache](https://css-tricks.com/css-random-cache/) by [Geoff Graham](https://css-tricks.com/author/geoffgraham/)
-   [Styling Audio and Video](https://css-tricks.com/styling-audio-video-css/) by [Declan Chidlow](https://css-tricks.com/author/declanchidlow/)
-   [7 CSS Features For Concise Code](https://css-tricks.com/7-css-features-for-concise-code/) by [Preethi](https://css-tricks.com/author/preethi/)
-   [Let’s Create `random()` CSS Shapes](https://css-tricks.com/random-css-shapes/) by [Temani Afif](https://css-tricks.com/author/afiftemani/)

* * *

Happy holidays from the CSS-Tricks team, and also Brecht De Ruyte, who made an awesome [The Twelve Days of CSS-mas Christmas card](https://utilitybend.com/blog/the-twelve-days-of-css-mas/)!