---
title: "What’s !important Newsletter #22"
source: "https://css-tricks.com/newsletter/whats-important-22/"
publishedDate: "2026-11-23"
category: "css"
feedName: "css-tricks"
author: "Geoff Graham"
---

Black Friday. Not a happy-sounding name, but…_deals_, you know? Geoff already put a [Black Friday 2026 Deals](https://css-tricks.com/2027-front-end-black-friday-deals/) post together almost two weeks ago, but I always do a last-minute sweep for things to put in the newsletter, so before we get into it, here are a few deals that I saw while scanning my go-to blogs:

-   [The Layout Maestro course](https://thelayoutmaestro.com/) by Ahmad Shadeed (-40%)
-   [CSS for JavaScript Developers + The Joy of React course bundle](https://www.joyforjs.com/) by Josh W. Comeau (-$500)
-   [Polypane](https://polypane.app/black-friday/) by Kilian Valkhof (-25%)
-   [Piccalilli courses](https://piccalil.li/black-friday/) (-50%)

If you grab a great deal, hop into [our Discord](https://css-tricks.com/support/) and let us know what you got!

Unfortunately, I’m pinching the pennies this year (saving up for a big move), but the FOMO is hitting hard.

* * *

Join the greatest community of front-end nerds you’ll find anywhere, and get access to the Discord server, discounts in the CSS-Tricks store, and more! 

* * *

## Understanding CSS `random()`

Much has been said about CSS `random()` already, but it remains a tricky function to wrap your head around. It did click with me at one point, but because it wasn’t Baseline at the time, I didn’t quite develop the muscle memory for it. Every time I play around with it it’s like, “wait, how does this work again?” That seems to be the common theme over on our Discord as well.

Our very own [Mat Marquis](https://css-tricks.com/author/wilto/) explained [how `random()` works](https://piccalil.li/blog/understanding-css-random/), and perfect timing too, because it’s officially Baseline as of today thanks to the release of Firefox 161. With regular usage, it should start to sink in. If it doesn’t, then I’m probably just getting old.

## Apple HomeView launches

![An Apple HomeView smart display showing a bowl of butternut squash soup and buttons for ‘Ingredients’ and ‘Start Cooking.’](https://css-tricks.com/wp-content/uploads/2026/11/1-1.png)

Source: [WebKit](https://webkit.org/blog/18608/safari-on-apple-homeview/).

Apple HomeView launched on November 13th, so Jen Simmons from the WebKit team talked a bit about how it works. Most importantly (for us web dev nerds), Jen pointed out the [key web platform features for HomeView devices](https://webkit.org/blog/18608/safari-on-apple-homeview/).

A few examples:

-   Schema to present recipes in a special way
-   Semantic HTML for voice-friendly controls
-   `<track>` captions for better video experiences
-   `svh` units + `overflow-y: auto` for tall modals on short screens

These aren’t web platform features _for_ HomeView, but it’s important to know about them when building for it (and similar devices). The article goes into more detail.

## State of HTML 2026 survey results

The [State of HTML 2026 survey results](https://2026.stateofhtml.com/) are out. If you love HTML and are obsessed with data and rankings, this is basically heaven. If not, you’re still going to love them, but you might want to start with [Kilian Valkhof’s conclusion](https://2026.stateofhtml.com/en-US/conclusion/) for the summary of new capabilities, lingering frustrations, and more.

## CSS `caret-*` and custom caret accessibility

Sara Soueidan talked about the [CSS `caret-*` properties and custom caret accessibility](https://www.sarasoueidan.com/blog/caret-styling-accessibility/). It’s a surprisingly deep dive for such a physically small user interface element.

To be clear, in this case, “caret” refers to the thing that blinks when you type, not the triangular icon (not the vegetable either).

![A graphic with four text input fields showing the caret shapes for the auto, bar, block, and underscore values of the CSS property caret-shape.](https://css-tricks.com/wp-content/uploads/2026/11/2-1.png)

**Source:** [Sara Soueidan](https://www.sarasoueidan.com/).

## `<meta name="text-scale">`

[Thanks to Random MDN](https://bsky.app/profile/random-mdn.bsky.social/post/3mzwtbrdnw52e), a Bluesky bot created by Stefan Judis that posts random MDN docs, I just found out about [`<meta name="text-scale">`](https://developer.mozilla.org/en-US/docs/Web/HTML/Reference/Elements/meta/name/text-scale). I love this account because it helps me discover (and rediscover) new HTML, CSS, and JavaScript features.

What does `<meta name="text-scale" content="scale">` do, you ask? Well, you know when you make text larger or smaller via the operating system settings? This meta tag opts the website into that feature. Chrome only, for now.

## CSS Golf

CSS…_what?_ [CSS Golf](https://golf.theadminbar.com/)! Basically, try to make the given CSS look like the target CSS in the smallest number of moves. Nail it in one move for a hole in one!

![A screenshot of a CSS Golf challenge showing customizable CSS code on the left, a preview of the code in the middle, and a target layout on the right that the preview needs to match.](https://css-tricks.com/wp-content/uploads/2026/11/3-1-scaled.png)

## CSS grids that build themselves

Kevin Powell demonstrated a neat trick to [make CSS grids choose the number of columns based on the number of children](https://www.youtube.com/watch?v=UYgFF47blb0). Pure CSS of course, featuring `:has()`, `:nth-child()`, and `:last-child`.

[![A cover image for Kevin Powell’s ‘Let CSS figure out the layout’ video.](https://css-tricks.com/wp-content/uploads/2026/11/4-1024x576.png)](https://www.youtube.com/watch?v=UYgFF47blb0)

## New web platform features and updates

-   [Chrome 158](https://chromestatus.com/release-notes/158)
    -   [Media element pseudo-classes](https://developer.mozilla.org/en-US/docs/Web/CSS/Reference/Selectors/Pseudo-classes#resource_state_pseudo-classes) (now Baseline)
    -   [`::highlight(*)`](https://piccalil.li/blog/working-with-highlight-using-progressive-enhancement/) (no Safari or Firefox support)
    -   [`<install>`](https://developer.chrome.com/blog/install-element-ot) (no Safari or Firefox support)

See you in two weeks for the home stretch!

* * *

![Standout Designs for the Web book cover.](https://css-tricks.com/wp-content/uploads/2026/11/stnadout-designs-for-the-web-newsletter-banner.jpg)

[In this e-book](https://css-tricks.com/product/standout-web-design-for-the-web/), web pioneer Andy Clarke shows you how to uncover a company’s story, develop a distinctive visual language, and combine color, typography, imagery, and layout to create designs that people recognize and remember. [Now available in the CSS-Tricks Store!](https://css-tricks.com/product/standout-web-design-for-the-web/)

* * *

**\[Geoff:\]** Did you open up [Mat’s article](https://piccalil.li/blog/understanding-css-random/) above on CSS `random()`? You totally should. It led me down my own rabbit hole testing all of the various ways it “caches” random values and passes them around (or not) to other matching elements and components. It’s wild to think about all the ways there are to do that. I was really surprised, actually, because it turns out a random number in CSS isn’t just a random number — I mean, it is, but the function does so much more than generating a number.

There’s so much you can do with that generated random number that I’m working on a set of notes about what I’ve learned. I hope to get that up in the next week, but thought I’d share a little “cheat sheet” I put together in the meantime.

![Table highlighting six different scenarios for passing CSS random values between matching components and elements.](https://css-tricks.com/wp-content/uploads/2026/11/css-random-function-cheat-sheet.png)

Six different ways! Random numbers are shared between matching elements by default, but they can be scoped to the first instance alone, scoped to a specific property in the element’s ruleset, and given a custom name used to pass the number around between other components. You’ve really gotta credit the CSSWG for nailing down an entire system for passing property values around. That sort of inheritance is exactly what [Danny looked at a last year](https://css-tricks.com/on-inheriting-and-sharing-property-values/).