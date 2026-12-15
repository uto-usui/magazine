---
title: "WebKit Features for Safari 27.3"
source: "https://webkit.org/blog/18661/webkit-features-for-safari-27-3/"
publishedDate: "2026-12-14"
category: "web-standards"
feedName: "WebKit Blog"
---

Safari 27.3 arrives today with support for Temporal in JavaScript; `@function`, `if()`, `attr()`, `random-item()`, and `corner-shape` in CSS; and `popover="hint"`, `closedby`, and `interactive-widget` in HTML — and much more, 87 new features and 435 bug fixes in all. Plus Safari users get Vertical Tabs, Adaptive Dark Mode, and Siri AI custom actions.

## New features in Safari

### Adaptive Dark Mode

Many people love running their devices in dark mode, but not every website supports it. With Adaptive Dark Mode turned on, Safari adapts light websites to look dark whenever your device is in dark mode.

![A demo website in light mode on the left and dark mode on the right. It's a complex site with lots of UI full of bits of color that's transformed by Adaptive Dark Mode.](https://webkit.org/wp-content/uploads/Demo-of-Adaptive-Dark-Mode_light.png)

If a website already supports dark mode, Safari leaves it exactly as designed. To learn much more about how Adaptive Dark Mode works and what you can do to make your site look its best, read [Introducing Adaptive Dark Mode](https://webkit.org/blog/18541/introducing-adaptive-dark-mode/).

### Vertical Tabs

Safari 27.3 adds support for Vertical Tabs. Now, users have a new option that gives them more vertical space for content while keeping tabs within easy reach. By default, Vertical Tabs appear as icons. Users can resize the tab bar to make website titles visible. Vertical Tabs are supported on iPhone Duo, iPad, and Mac. Change the tab layout on iPhone Duo and iPad by choosing Settings > Apps > Safari. Or on Mac, Safari > Settings > Tabs.

### Siri AI

In Safari 27.3, users can ask Siri about what’s on a web page, and it can answer questions about the whole page, including parts they haven’t scrolled to yet. Siri can also act on tabs and windows, moving, sorting, organizing, and closing them. And it can manage browsing history.

## JavaScript

### Temporal

Safari 27.3 adds support for Temporal, the new built-in API for dates and times. It’s one of the biggest additions to JavaScript in years.

Dates are hard because “a date” can mean different things. A birthday is a day on the calendar. A sent message happens at an exact moment. A meeting gets scheduled at a time on the clock in a particular location. JavaScript’s [`Date`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/Date) object treats them all as one thing, a single moment, measured in UTC, down to the millisecond. Developers have struggled for decades to make this approach work. Treating everything as one kind of value causes a whole class of bugs, like when a user enters December 1, and anywhere behind UTC, the date turns into November 30.

Temporal takes a new approach. It gives each kind of value its own type, so your code says what you mean. A [`PlainDate`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/Temporal/PlainDate) is a day on the calendar, with no time and no time zone, so December 1 is December 1 everywhere. An [`Instant`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/Temporal/Instant) is an exact moment. And a [`ZonedDateTime`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/Temporal/ZonedDateTime) is a time in a specific place, so it handles daylight saving time correctly. Move a 9 AM meeting to the next day, and it stays at 9 AM, even when the clocks change overnight. Add 24 hours instead, and it lands at 10 AM.

```
const meeting = Temporal.ZonedDateTime.from("2027-03-13T09:00[America/New_York]");
meeting.add({ days: 1 });   // 2027-03-14T09:00:00-04:00[America/New_York]
meeting.add({ hours: 24 }); // 2027-03-14T10:00:00-04:00[America/New_York]
```

There are types for [clock times](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/Temporal/PlainTime) and [lengths of time](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/Temporal/Duration) too. Temporal values are immutable, meaning they never change once they’re created, and months are numbered 1 through 12, like on a calendar. And the date math works the way you’d expect, so adding a month to January 31, 2026 gives you February 28, not March 3. Temporal works with [`Intl`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/Intl) to format dates for any locale, and supports non-Gregorian calendars.

If you are in the habit of using a third-party library whenever you touch a date, it’s a good time to look at [Temporal](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/Temporal).

### More JavaScript

Iterators get new helpers that save you from converting to an array first. On any iterator, use `includes()` to check for a value and `join()` to build a string. To split one into groups of a set size, use `chunks()`, and for overlapping groups, like every pair of neighbors, use `windows()`. And to walk several iterators at once, taking one item from each at every step, call `Iterator.zip()` or `Iterator.zipKeyed()`.

Explicit Resource Management makes cleanup automatic. Instead of remembering to close a connection or release a lock in a `finally` block, declare it with `using`. When the block ends, even because of an error, JavaScript calls the resource’s `Symbol.dispose` method for you.

Two features help with modules. A big module can slow down your page’s startup, even when you don’t need it right away. With `import defer`, the module loads up front, but its code doesn’t run until you first use one of its exports. And you can import a text file as a string, with no `fetch()` required, using `import notes from "./notes.txt" with { type: "text" }`.

The `Intl.PluralRules` API now accepts `BigInt` values in `select()` and `selectRange()`, so you can choose the right plural form, like “1 item” or “2 items,” even for numbers too big for a regular `Number`.

## CSS

### Custom list markers

Customizing list markers used to require removing the real ones (the bullets or numbers) with `list-style: none`, then rebuilding them with `::before` and lining them up by hand.

Now in Safari 27.3, the `::marker` pseudo-element supports the `content` property. You can put anything you want in the real marker. Use a string, a counter, or both, and style it with properties like `color` and `font-weight`.

For example, you can put green checkmarks before each item with the `done` class.

```
li.done::marker {
  content: "✓ ";
  color: green;
}
```

Or put “Step 1:” before the first item, “Step 2:” before the second item and so on.

```
ol li::marker {
  content: "Step " counter(list-item) ": ";
  font-weight: 700;
}
```

Because it’s still the real marker, it stays aligned with its list item and Safari exposes it to assistive technology.

### Custom functions and conditionals

Safari 27.3 adds support for `@function`, `if()`, and the full `attr()` function. Together, they allow you to write more complex logic in your CSS.

The `@function` at-rule lets you define a custom function and later call it by name. List the values the function takes, and use `result` to say what it returns.

For example, instead of pasting the same `color-mix()` formula all over your code, you can define a function named `--tint()` that mixes a color with white. A second value, `--amount`, sets how much of the color to keep, and defaults to 10% if it’s missing. Then one accent color can produce a whole set of matching shades.

```
@function --tint(--color, --amount: 10%) {
  result: color-mix(in oklch, var(--color) var(--amount), white);
}
.badge {
  --accent: rebeccapurple;
  color: var(--accent);
  background: --tint(var(--accent));
  border: 2px solid --tint(var(--accent), 40%);
}
.badge.success {
  --accent: seagreen;
}
```

Modern CSS contains a lot of conditional statements — where certain code is applied at certain viewport sizes, browser support of a feature, and more through the use of code blocks wrapped in `@media` or `@supports`. Now, the `if()` function puts the conditional right inside the declaration. List one or more conditions, each followed by the value to use when it’s true, and end with an `else` fallback. The browser uses the first condition that matches. A condition can be a media query with `media()`, a feature query with `supports()`, or a check on a custom property with `style()`.

```
.card {
  padding: if(media(width < 600px): 1rem; else: 2rem);
}

.button {
  background: if(style(--variant: danger): crimson; else: royalblue);
}
```

Because `style()` checks the element’s own custom properties, you can set one variable, like `--variant: danger`, and let `if()` pick every value that goes with it.

The `attr()` function now works in any property, not just `content`. That means your HTML can hand values straight to your CSS, so a color or a size can live in a `data-` attribute, with no inline styles or JavaScript to copy it over. Add a type, and Safari reads the attribute as that kind of value, such as a color, a number, or a length. If the attribute is missing or doesn’t match the type, Safari uses the fallback after the comma.

```
<div class="swatch" data-color="tomato"></div>

.swatch {
  background: attr(data-color type(<color>), gray);
}
```

### New CSS functions

Safari 27.3 is the first browser to ship `random-item()`, which picks one value at random from a list you give it. It’s how you get designs that feel hand-made, like scattered confetti or a wall of sticky notes, without any JavaScript. The list can hold anything CSS accepts, such as colors, shapes, or keywords, and each element gets its own pick.

Sometimes random values need to stay in sync, like a background and the text color chosen to go with it. The first argument controls this. With `auto`, every element and every property picks on its own, which is why each piece of confetti gets an unrelated color and shape. Give two uses the same name instead, and they pick the same position in their lists. Here, each tag gets a random color pair, and its text always goes with its background.

```
.tag {
  background: random-item(--pick element-scoped, lavender, honeydew, mistyrose);
  color: random-item(--pick element-scoped, indigo, darkgreen, firebrick);
}
```

The `element-scoped` keyword gives each tag its own pick. Without it, every tag on the page gets the same pair.

The `random-item()` function joins [`random()`](https://webkit.org/blog/17285/rolling-the-dice-with-css-random/), which Safari also shipped first, in Safari 26.2. Now `random()` works in custom properties too, and supports the new `property-scoped` and `property-index-scoped` keywords for finer control over which values are shared.

The `inherit()` function reads a custom property’s value from the parent element, so each level of nesting can build on the one above it. Here, every nested `.item` adds 1 to its parent’s `--depth`, and indents itself to match.

```
.item {
  --depth: calc(inherit(--depth, 0) + 1);
  padding-inline-start: calc(var(--depth) * 1rem);
}
```

The `ident()` function builds a name, called an identifier, out of strings and numbers. That’s handy wherever every element needs a name of its own. For example, `view-transition-name: ident("card-" sibling-index())` names each card `card-1`, `card-2`, and so on. It may also be used to construct variable names like `color: var(ident(--color- attr(data-status)))` resulting in `--color-warning` if you set the `data-status` attribute to `warning`.

The `calc-mix()` function does for numbers what `color-mix()` does for colors. Give it two or more values, with optional percentages to weight each one, and it blends them. For example, `calc-mix(var(--a) 10%, var(--b) 40%, var(--c) 50%)` gives you a weighted average of the three.

### Corner shape

For years, the `border-radius` property set how big a corner is, and made the corner into a round shape. Starting in Safari 27.3, the `corner-shape` property lets you choose from a range of different shapes. Together, they can make squircles, bevels, scoops, and notches — all with just CSS.

```
.card {
  border-radius: 24px;
  corner-shape: squircle;
}
.tag {
  border-radius: 0 1em 1em 0;
  corner-shape: bevel;
}
```

There are six keywords. The default corner you get today is `round`, and a sharp corner is `square`. In between is `squircle`, a smoother curve. To cut straight across, use `bevel`. For an inward curve, use `scoop`, and for a square cut inward, use `notch`. Each keyword is a point on one scale, and `superellipse()` lets you pick any point along it. Higher numbers make squarer corners, and negative numbers curve inward.

![drawing of the six shape corner shapes: round, squircle, square, bevel, scoop, notch](https://webkit.org/wp-content/uploads/cornershape_light.png)

Because every shape sits on the same scale, one can animate smoothly into another.

```
.button {
  border-radius: 1em;
  corner-shape: bevel;
  transition: corner-shape 0.3s;
}
.button:hover {
  corner-shape: squircle;
}
```

Borders, outlines, shadows, and backgrounds all follow the new shape, and so does clipped content. To shape one corner at a time, use longhands like `corner-top-left-shape`, or flow-relative ones like `corner-start-start-shape`.

And `shape-outside` now accepts the `path()` and `shape()` functions, so text can wrap around any shape you can draw, not just basic ones like circles and polygons.

```
.curve {
  shape-outside: shape(from 0% 0%, line to 50% 0%, curve to 50% 100% with 100% 50%, line to 0% 100%, close);
  float: left;
}
```

### Typography

Safari 27.3 is the first browser to ship two new text properties, `wrap-inside` and `white-space-trim`.

A line break in the middle of a name or a date makes it harder to read. With `wrap-inside: avoid`, you can ask the browser to keep a phrase together on one line. Unlike `white-space: nowrap`, it’s a preference, not a rule. When there’s nowhere else on the line to break, the browser still breaks inside the phrase, instead of letting the text overflow.

![Without \`wrap-inside: avoid\` the words Golden Gate Park wrap inside this example headline. With it, those three words sit together on a single line](https://webkit.org/wp-content/uploads/wrap-inside-avoid_light.png)

```
<h1>Sunset concerts return to <span class="avoid-wrapping">Golden Gate Park</span> this summer</h1>
```

```
.avoid-wrapping {
  wrap-inside: avoid;
}
```

The `white-space-trim` property removes white space that’s only there because of how your HTML is formatted. It joins `white-space-collapse` as a longhand of [`white-space`](https://developer.mozilla.org/en-US/docs/Web/CSS/Reference/Properties/white-space). If you set it to `discard-before` or `discard-after`, the browser removes the white space just outside the element, before its opening tag or after its closing tag.

For example, you might put a footnote marker on its own line to keep your HTML readable. That line break turns into a space, so the footnote would float away from the word it belongs to. With `white-space-trim: discard-before` you close up that space.

```
<p>The tower opened in 1889.
  <sup class="footnote">1</sup>
</p>
```

```
.footnote {
  white-space-trim: discard-before;
}
```

Hyphenation gets more control too, so you can turn on `hyphens: auto` without filling a paragraph with hyphens. The `hyphenate-limit-chars` property sets the shortest word that can be hyphenated, and how many characters must come before and after the hyphen. And `hyphenate-limit-lines`, which Safari 27.3 is the first browser to support unprefixed, limits how many lines in a row can end with a hyphen.

```
p {
  hyphens: auto;
  hyphenate-limit-chars: 10 4 4;
  hyphenate-limit-lines: 2;
}
```

The `text-overflow` property now takes any string as a value, giving more options on how to truncate text. The `text-decoration-inset` property trims or extends the ends of an underline. And longhand East Asian counter styles support their extended numeric range.

### Centering blocks with `justify-self`

Centering a block in normal flow has meant setting its inline margins to `auto`, which uses up the margins you might want for spacing. Now `justify-self` works on block-level boxes, so `justify-self: center` centers a block and leaves its margins free.

```
.notice {
  max-width: 40ch;
  justify-self: center; /* shrinks to fit, then centers */
  margin-inline: 1rem;
}
```

And `justify-items` on a parent sets the default alignment for all of its children.

### Feature and container queries

Feature queries can now test for at-rules, so you can check that a browser supports something like `@function` before you rely on it, with `@supports at-rule(@function)`. Safari 27.3 also adds `@supports named-feature()`.

Container queries accept a comma-separated list of conditions, and you can use `sibling-index()` and `sibling-count()` in those conditions.

In the CSSOM, Safari 27.3 adds `CSSContainerRule.conditions`, `CSSSupportsRule.matches`, and `CSSMediaRule.matches`.

### More CSS

The `object-view-box` property lets you crop or zoom an image or video within its box, without editing the file or wrapping it in extra elements.

With `outline-offset: inset`, an outline sits just inside the element’s edge instead of outside it. Safari sets the offset to the negative of the outline’s width for you.

The `user-select` property now works without the `-webkit-` prefix.

Custom highlights let you style ranges of text, like search results, without changing the DOM. Now `::highlight(*)` styles all of your custom highlights at once, and `HighlightRegistry.highlightsFromPoint()` tells you which highlights are at a given point, such as under the user’s pointer.

Following CSS Working Group resolutions, `margin-trim` no longer applies to flex or grid containers, and no longer accepts the `inline`, `inline-start`, and `inline-end` values. And the non-standard `percentage` value for `-webkit-line-clamp` is gone.

## HTML

### On-screen keyboard adjustment

When the on-screen keyboard appears, how should the page respond? Starting in Safari 27.3, the `interactive-widget` key in the viewport `<meta>` tag lets you choose.

```
<meta name="viewport" content="width=device-width, initial-scale=1, 
 interactive-widget=resizes-content">
```

![diagrams showing how the layout viewport and visual viewport work for each value](https://webkit.org/wp-content/uploads/interactive-widget-resizes-content_light.png)

Each value controls what changes size when the keyboard opens. With `resizes-content`, your whole layout shrinks to fit the space above the keyboard. Viewport units get smaller, and anything fixed to the bottom of the screen, like a message bar, moves up so it stays visible. With `resizes-visual`, your layout stays the same size, and the keyboard covers the bottom of it. But the browser shrinks the visible area to the space above the keyboard, and that adds extra room to scroll, enough that people can bring the bottom of the page up above the keyboard. This is the default behavior. With `overlays-content`, the browser acts as if the keyboard isn’t there. Nothing changes size, and the very bottom of the page stays stuck behind the keyboard.

### Light dismiss for dialogs

People expect a dialog to close when they click outside it. The new `closedby` attribute on `<dialog>` makes that one line of HTML. With `closedby="any"`, clicking outside the dialog closes it, along with close requests like pressing Escape. Setting `closedby="closerequest"` allows only close requests, and `closedby="none"` leaves closing up to your own UI. It’s built on close watchers, which Safari 27.3 also supports, so your own components can respond to the same close requests with `new CloseWatcher()`.

```
<dialog closedby="any">…</dialog>
```

### Hint popovers

Safari 27.3 adds support for `popover="hint"`, for tooltips and other small popovers that you show from your own hover or focus handlers. Opening an `auto` popover closes any other `auto` popover that’s open. Opening a `hint` popover leaves `auto` popovers alone, so your tooltip doesn’t close the menu it’s explaining. It only closes other hints.

```
<button popovertarget="tip">Drafts</button>
<div id="tip" popover="hint">Drafts are kept for 30 days.</div>
```

### Heading levels

When the same component appears at different depths of a page, its headings end up at the wrong level in one place or the other. The new `headingoffset` and `headingreset` attributes let you increase the level of headings inside part of a page, so one set of markup works everywhere. For example, you can show a collection of blog posts on the front page using the same markup as their individual pages.

```
<main>
  <h1>Recent posts</h1>                             <!-- 1 -->

  <article headingoffset="1">
    <h1>Shipping <code>headingoffset</code></h1>    <!-- 2 -->
    …
    <h2>10 things you did not know</h2>             <!-- 3 -->
    …
  </article>

  <article headingoffset="1">
    <h1>A closer look at <code>:heading</code></h1> <!-- 2 -->
    …
  </article>
</main>
```

With this you can create heading levels all the way up to 9, matching ARIA and what most assistive technology supports. The `:heading` pseudo-class, which shipped in [Safari 27.0](https://webkit.org/blog/18325/webkit-features-for-safari-27-0/), can be used to style all heading elements jointly in CSS and it also takes a comma-separated list of levels as an argument if you want to style specific ones, like `:heading(6, 7)`.

## Networking

Safari 27.3 adds support for streaming request bodies in `fetch()`. Until now, an upload had to have all of its data ready before it could start. Pass a `ReadableStream` as the `body`, and Safari sends the data as it’s produced. For example, you can compress a large file while it uploads.

```
await fetch("/upload", {
  method: "POST",
  body: file.stream().pipeThrough(new CompressionStream("gzip")),
  duplex: "half",
});
```

## Spatial Web Preview

Safari 27.3 in visionOS adds a feature preview of Spatial CSS Portals and Connected Volumetric Scenes. To try them, enable the _Spatial CSS Portals_ feature in Settings.

To create a portal, give a containing element `spatial: portal` in CSS. You can then arrange several models inside it.

```
<div id="world" style="spatial:portal;">
    <model id="pot-body" src="teapot-body.usdz"></model>
    <model id="pot-lid" src="teapot-lid.usdz"></model>
</div>
```

Then move them, and even animate them, with the CSS you already know.

```
@keyframes spin {
  from { transform: rotateY(0deg); }
  to { transform: rotateY(360deg); }
}
#pot-body {
   `animation: 10s infinite linear spin;`
}
```

To pull the contents of a portal out into a connected volumetric scene, call `requestVolumetricScene()` on the element with `spatial:portal`.

```
launchSceneButton.addEventListener("click", event=>{
    const world = document.getElementById("world");
    world.requestVolumetricScene();
});
```

There’s a lot more to discover with the feature, which you can read about in the dedicated article, [Introducing spatial CSS: A developer preview](https://webkit.org/blog/18621/introducing-spatial-css-a-developer-preview/). This limited preview is also part of a wider API proposal, which has been adopted as a draft proposal at the W3C CSS Working Group.

## Web API

Safari 27.3 brings a variety of API improvements.

-   Shared workers can now create dedicated workers, so they can hand off heavy work without blocking the other pages they serve.
-   In IndexedDB, `getAllRecords()` returns keys, primary keys, and values together in a single call. The `getAll()`, `getAllKeys()`, and `getAllRecords()` methods now also accept a `direction`, so you can fetch the newest records first without opening a cursor.
-   You can now serialize `FileSystemHandle` objects, so you can store them in IndexedDB or send them with `postMessage()`.
-   The `QuotaExceededError` exception is now its own `DOMException` subclass, with `quota` and `requested` properties, so you can see how much storage you asked for and what the limit is.
-   Every `DOMException` now has a `stack` property, like other error objects, so it’s easier to trace where an error came from.
-   The Digital Credentials API can now request OpenID4VP credentials.
-   The `NavigationTransition` interface now has a `to` property. And you can intercept a navigation with a precommit handler, which runs before the URL changes, so you can load data or redirect first.

And to match the HTML specification, the non-standard `DataTransferItemList.prototype.item()` method is removed. Use index access such as `items[0]` instead.

## Animations

Animations of `transform`, `opacity`, `filter`, and a few other properties can run off the main thread, so they stay smooth even when your page’s JavaScript is busy, use less power, and can update at 120 Hz on ProMotion displays. Until now, though, some animations missed out and ran on the main thread instead.

Safari 27.3 introduces Threaded Animations, a new system for running these animations, and lifts those limits. Safari can now accelerate animations of `offset`, animations with a `playbackRate` other than 1, animations using a `cubic-bezier()` easing with values outside of the 0–1 range, and animations that use `add` or `accumulate` composition. It can also accelerate an element that has both scroll-driven and time-based animations. You don’t need to change any code to get the benefit.

## Web Inspector

In Safari 27.3, you can throttle the network speed of the inspected page in Web Inspector, to see how your site behaves on a slow connection.

The Canvas tab gets a lot better for WebGPU. You can edit WebGPU shaders and highlight render pipelines, and recordings show flag names like `GPUBufferUsage.COPY_DST` instead of raw numbers. Canvas recordings also show object arguments and return values, with syntax highlighting. And the estimated memory use of WebGL and WebGPU canvases now includes their GPU resources, such as textures and buffers.

Web Inspector also adds support for the range mappings proposal in source maps, and per-element `Layout Invalidated` events that show how many elements a layout invalidation affects. And the console now logs any site-specific quirks that are active on the page.

## SVG

SVG can now reference resources in external documents, so you can keep gradients, filters, and masks in one shared file instead of repeating them inside every SVG. Use `url()` to point to them, and `fill` and `stroke` can reference paint servers there too.

```
.logo {
  fill: url(brand.svg#gradient);
}
```

The `<textPath>` element now supports the SVG 2 `path` attribute, so text can follow a path defined inline, without a separate `<path>` element.

```
<text>
  <textPath path="M 10 110 C 80 10, 220 10, 290 110">Text that follows an inline curve</textPath>
</text>
```

![A text phrase following a curved path](https://webkit.org/wp-content/uploads/curved-textpath-withSVG_light.png)

And `text-overflow` now works as an SVG presentation attribute. To match SVG 2, the `use-script`, `no-change`, and `reset-size` values of `dominant-baseline` are removed.

## WebAssembly

Safari 27.3 adds support for relaxed SIMD instructions and Memory64 in WebAssembly. Memory64 lets a module use more than 4 GB of memory when the device allows, but comes at a performance cost relative to 32-bit memories.

## Media

Safari 27.3 adds support for the WebCodecs `ImageDecoder` API, for decoding images, including each frame of an animated image, in script.

It also adds `HTMLMediaElement.removeTextTrack()` which removes a text track while firing a `removetrack` event.

And WebRTC gets a software fallback for AV1.

## WebGPU

WebGPU adds support for subgroups, and for the `snorm10-10-10-2` value of `GPUVertexFormat`.

## Rendering

The XML document viewer now supports dark mode. And Safari now logs a console warning when a document declares an XML external entity.

## Security

Starting in Safari 27.3, you can send the `Origin-Agent-Cluster` header, and your page stops honoring `document.domain`, so pages on other subdomains of your site can’t use it to reach into yours. It’s an easy way to tighten your page’s security boundary.  
You can now view 2-QWAC certification information for a webpage.

## Privacy

Safari 27.3 adds an advanced user setting to enable [Global Privacy Control](https://www.w3.org/TR/gpc/). As a developer using WebKit APIs like WKWebView, or WebPage for SwiftUI, you can add your own user setting to control it. Learn more about it in [Global Privacy Control (GPC) WebKit API](https://webkit.org/blog/18646/global-privacy-control-gpc-webkit-api/).

## Web Extensions

Safari 27.3 adds support for the `offscreen` API, `scripting.ExecutionWorld`, and `setAccessLevel()` on the `local` and `sync` storage areas.

## Updating to Safari 27.3

Safari 27.3 is available on iOS 27.3, iPadOS 27.3, visionOS 27.3, macOS 27.3 Golden Gate, macOS 26 Tahoe, macOS Sequoia, and HomeView software version 27.3. On iOS, iPadOS, visionOS, HomeView, and macOS 27.3 Golden Gate, you can update to Safari 27.3 as part of the OS update in Settings > General > Software Update. On older versions of macOS, if you want to only update Safari, you can do so in Software Update, by choosing “more”.

## Feedback

We love hearing from you. To share your thoughts, find our web evangelists online: Jen Simmons on [Bluesky](https://bsky.app/profile/jensimmons.bsky.social) | [Mastodon](https://front-end.social/@jensimmons), Saron Yitbarek on [Bluesky](https://bsky.app/profile/saron.bsky.social) | [Mastodon](https://front-end.social/@saron), and Jon Davis on [Bluesky](https://bsky.app/profile/jondavis.bsky.social) | [Mastodon](https://mastodon.social/@jondavis). You can follow WebKit [on LinkedIn](https://www.linkedin.com/in/apple-webkit/). If you run into any issues, we welcome your [feedback](https://feedbackassistant.apple.com/) on Safari UI (learn more about [filing Feedback](https://developer.apple.com/bug-reporting/)), or your [WebKit bug report](https://bugs.webkit.org/) about web technologies or Web Inspector. If you run into a website that isn’t working as expected, please file a report at [webcompat.com](https://webcompat.com/). Filing issues really does make a difference.

## Fixes and more

In addition to all the new features, WebKit for Safari 27.3 includes 435 resolved issues. We dedicated ourselves this year to significantly improving the quality of existing features in our browser engine. This December release brings the total number of 2026 bug fixes to over 1,500.

### Accessibility

-   Fixed the accessible name of a `display: contents` element incorrectly including text from its siblings. (185108892)
-   Fixed list marker text being included in accessible names and values that requested text without list markers. (185422271)
-   Fixed list, table, tree, and canvas content being omitted from the accessible name or description when the containing element is referenced by `aria-labelledby` or `aria-describedby`. (186015032)
-   Fixed an issue where VoiceOver announced `aria-keyshortcuts` values containing `Meta` or `Alt` literally instead of using the macOS terminology `Command` and `Option`. (186342070)
-   Fixed the list marker missing from the accessibility text of a list item with block content. (186687365)
-   Fixed VoiceOver on iOS automatically expanding `<select>` and date pickers after swiping from a text field. (187789276)
-   Fixed VoiceOver announcing every focused ARIA menu item as “selected”. (188921930)
-   Fixed VoiceOver being unable to press buttons with `pointer-events: none`. (188980125)
-   Fixed VoiceOver activation dispatching `click` events with a `detail` of `0` and no pointer events, so they now mimic a mouse click. (189417259)
-   Fixed text hidden with `clip` and `overflow: hidden` still being exposed in the accessibility tree. (189824370)
-   Fixed VoiceOver being unable to reach the content of an `<iframe>` nested inside an iframe with `role="none"` or `role="presentation"`. (190043178)
-   Fixed the `content` of a `::marker` pseudo-element not being exposed in the accessibility tree. (190150062)
-   Fixed VoiceOver on iOS dispatching two sets of `pointerdown` events on pages with touch or pointer event listeners. (191127608)

### Animations

-   Fixed an issue where calling `play()` on a finite scroll-driven animation timeline did not reset its start time to the current time. (181712713)
-   Fixed an issue where `animation-timeline` did not use the last matching timeline when it matched multiple timelines. (182405676)
-   Fixed an issue where `animation-timeline` could match a timeline outside the nearest `timeline-scope` element with that name. (182417407)
-   Fixed an unresolved current time for a progress-based timeline being treated as a progress timeline boundary. (183902668)
-   Fixed an animation of `width` or `height` being incorrectly accelerated when only some keyframes have a size-dependent `transform`. (185153675)
-   Fixed view timeline range boundaries discarding subpixel adjustments for sticky positioned elements. (185162728)
-   Fixed keyframes using `revert-layer` or `revert-rule` no longer being recomputed after a `KeyframeEffect` is copied. (185164643)
-   Fixed scroll-driven animations with a zero-length attachment range, such as `contain 50% contain 50%`, producing infinite computed keyframe offsets. (185204758)
-   Fixed `scroll-timeline-name` and `view-timeline-name` to be loosely matched across shadow tree boundaries. (185206745)
-   Fixed `getAnimations()` returning animations on `::picker-icon` and `::-webkit-scrollbar` pseudo-elements in the wrong composite order. (185270753)
-   Fixed an issue where an animation attached to a view timeline’s scroll range was not updated when the scroll container’s scrollable overflow changed. (185328465)
-   Fixed style-originated scroll timelines to match globally, allowing them to be defined outside of the target’s hierarchy or that of an element with a `timeline-scope` property. (186261285)
-   Fixed an issue where a style-originated timeline defined outside of a `timeline-scope` hierarchy could remain active instead of yielding an inactive timeline. (186330965)
-   Fixed an issue where changing a `timeline-scope` value did not update timelines for animations outside of its hierarchy. (186331685)
-   Fixed an issue where the `ViewTimeline` constructor did not require a `subject` parameter. (187200265)
-   Fixed the text cursor being misaligned in an input while an animation is running, by reverting a change to accelerated animation style invalidation. (190732406)

### CSS

-   Fixed text overflowing a `max-width` constrained box when the page is zoomed out, by scaling the minimum font size with the zoom factor. (66569768)
-   Fixed a background image not being repainted when only the URL fragment identifier changes. (105118256)
-   Fixed an issue where a near-zero fixed `background-size` value collapsed the image tile to nothing. (140387662)
-   Fixed outside list markers disappearing or being mispositioned around line breaks. (159277763)
-   Fixed an issue where the `[class~=foo]` attribute selector did not perform as well as an equivalent class selector. (164128575)
-   Fixed an issue where setting `view-transition-name` dynamically did not create a stacking context. (178316558)
-   Fixed the computed value of `outline-offset` not being snapped as a line width. (180054053)
-   Fixed an issue where CSS Grid items with a computed preferred size that behaves as `auto` did not correctly compute their minimum content contribution. (181146154)
-   Fixed an issue where visually overflowing content in a CSS Grid item may not have been painted. (181277780)
-   Fixed an issue where an empty editable flex container did not reserve a line’s worth of block size in vertical writing modes. (181485387)
-   Fixed `:focus-visible` being shown after calling `focus()` inside an already focused ancestor. (181570771)
-   Fixed an issue where CSS Grid did not correctly increase track sizes to accommodate items spanning flexible tracks. (181635324)
-   Fixed an issue where stretch alignment did not trigger stretch sizing for CSS Grid items. (181750071)
-   Fixed an issue where CSS Grid items could retain stale block sizes after a subsequent layout. (182144347)
-   Fixed multi-column height ignoring `min-height` when it exceeds `max-height`. (182381903)
-   Fixed an issue where `clip-path` shapes could render with incorrect arcs. (182443333)
-   Fixed an issue where `::highlight()` and `::target-text` ignored `text-underline-offset`. (182466757)
-   Fixed an issue where `::highlight()` decoration replaced the originating element’s decoration instead of layering over it. (182523249)
-   Fixed `random()` and `random-item()` with an `auto` caching key in the same property value producing the same random value. (182846761)
-   Fixed the serialization of an unrecognized media query to preserve the original text as closely as possible. (182958311)
-   Fixed the serialization of an unrecognized media query feature name to preserve the original casing. (183065105)
-   Fixed the originating element of `::part()` in `@container` queries to be the element itself. (183154183)
-   Fixed `::highlight()` pseudo-elements not inheriting from the parent element’s highlight. (183702060)
-   Fixed trailing whitespace not being trimmed when setting a style property to a value containing `var()`, `env()`, or `attr()` through the CSSOM. (183735232)
-   Fixed `clip` on a child being ignored when determining whether an ancestor’s background is obscured. (183841775)
-   Fixed `var()` not behaving as an arbitrary substitution function. (183913427)
-   Fixed margins trimmed by `margin-trim` being reflected in computed style per CSSWG resolution. (184215336)
-   Fixed the computed value of `line-height` to more closely match how it was specified. (184232888)
-   Fixed `font-*` properties resolving font-relative units against their own font instead of the parent element’s font metrics. (184336424)
-   Fixed the `rangeStart` and `rangeEnd` animation attributes accepting length values that are not computationally independent when set from script. (184363719)
    
-   Fixed `-webkit-text-stroke` not applying to highlighted text. (184375039)
    
-   Fixed the `ViewTimelineOptions` `inset` member accepting length values that are not computationally independent when set from script. (184504829)
-   Fixed subgrid columns ignoring the parent grid’s content distribution from `justify-content`. (184542148)
-   Fixed `::highlight()` not repainting after a CSS rule change. (184643272)
-   Fixed `::highlight()` not repainting when a highlight’s range is changed with `CSS.highlights.set()`. (184672580)
-   Fixed a `@function` body not inheriting computed custom property values from the calling context. (184701762)
-   Fixed arguments that invoke a `@function` being treated as a cycle. (184711017)
-   Fixed the `random()` caching key not including the custom property name. (184722866)
-   Fixed the resolution of font-relative lengths when a minimum font size is in effect. (184727481)
-   Fixed an issue where grid item margins were not included in the intrinsic size contributions of a grid container. (184789473)
-   Fixed an `auto` `<random-key>` not being element-scoped, so every element shared the same item. (184845561)
-   Fixed an issue where extra space was not distributed beyond growth limits when sizing grid tracks. (184933769)
-   Fixed `::selection` failing to repaint when its style changes. (184994906)
-   Fixed `getComputedStyle()` returning stale values for elements in the shadow tree of a `display: none` host after an inherited property changed on the host. (185079066)
-   Fixed invalidation and serialization of properties that use `attr()` with a number or percentage value. (185088893)
-   Fixed `anchor(right)` not resolving to an inline anchor’s right edge in `vertical-rl` writing mode. (185108663)
-   Fixed `px` values inside `calc()` expressions being serialized incorrectly in computed style when `zoom` is applied. (185156231)
-   Fixed font load status changes being reported with an incorrect previous state when script runs in response to a `FontFace` `loaded` promise. (185462848)
-   Fixed incorrect style sharing between elements when a computed value depends on the `lh` unit. (185508307)
-   Fixed: Removed the `inline`, `inline-start`, and `inline-end` values from `margin-trim`, which now accepts `none | block | [ block-start || block-end ]`. (185527437)
-   Fixed an issue where outside list markers were only repositioned after layout when their first formatted line was in a descendant block, instead of for every outside list marker. (185529863)
-   Fixed: Changed `calc()` simplification so that `clamp(none, a, b)` becomes `max(a, b)` and `clamp(a, b, none)` becomes `min(a, b)`. (185531467)
-   Fixed `align-content` moving a floated child twice in block containers. (185536955)
-   Fixed an issue where an inset `box-shadow` with a large spread on a wrapped inline element painted outside the element as full-width bands. (185651318)
-   Fixed an issue where `CSS.highlights` iterated in hash order instead of registration order after its wrapper was garbage collected. (185754041)
-   Fixed `background-size: contain`, `background-size: cover`, and automatic sizing ignoring SVG images that have one intrinsic dimension and no aspect ratio. (185970333)
-   Fixed arguments to registered custom functions so that they are evaluated in the calling context. (185975255)
-   Fixed `:target` no longer matching an element after it was removed from the document and inserted again. (186059506)
-   Fixed an issue where a grid item with an `aspect-ratio` could keep a stale inline size contribution when the grid container shrank. (186101273)
-   Fixed an issue where flexible grid tracks did not respect the grid container’s minimum and maximum size. (186103325)
-   Fixed an issue where fixed grid track sizing functions were overridden to zero while sizing tracks to fit non-spanning items. (186117142)
-   Fixed an issue where explicitly-placed grid items advanced the auto-placement cursor. (186118858)
-   Fixed an issue where the propagated root background was painted in the wrong position in `vertical-rl` writing mode. (186274088)
-   Fixed `shape-outside` placing the shape in the wrong position when the float has margins. (186327525)
-   Fixed an issue where a typed parameter of a CSS custom function did not keep its type. (186439114)
-   Fixed an issue where `attr()` stopped invalidating on attribute changes after a view transition. (186467515)
-   Fixed an issue where `fit-tolerance` did not interpolate between `<length-percentage>` values. (186509338)
-   Fixed an issue where a grid item’s automatic minimum size was not clamped to a fixed maximum track sizing function. (186606479)
-   Fixed a regression where the line-height quirk in quirks mode was not applied to line boxes inside a nested `inline-block` element that had no `line-height` of its own. (186614663)
-   Fixed an issue where interpolating a `<length-percentage>` from a `calc()` value to a pure `<length>` dropped the percentage component at 100% progress. (186628152)
-   Fixed an issue where `text-decoration-thickness` and `text-underline-offset` did not preserve percentage values when interpolating. (186628810)
-   Fixed an issue where `align-content` left the list marker behind. (186676835)
-   Fixed an issue where `text-indent` moved an outside list marker along with the indented text. (186678552)
-   Fixed an issue where a float in a list item’s content pushed the outside list marker inward with the line. (186680551)
-   Fixed an issue where a tab character rendered too narrow when `tab-size` was small in a proportional font. (186698040)
-   Fixed an issue where a gradient in the `content` property painted blank. (186742805)
-   Fixed an issue where `fit-content()` grid tracks could be stretched beyond their argument instead of capping the track’s growth limit. (186961437)
-   Fixed an issue where an orthogonal `<caption>`‘s margins were missing from the table. (187137359)
-   Fixed an issue where an orthogonal `<caption>` ignored its margin against the table edge. (187139068)
-   Fixed an issue where transforming a table row group could misplace its absolutely positioned children. (187252945)
-   Fixed an issue where the resolved `right` and `bottom` values of an out-of-flow positioned element were wrong inside a vertical inline containing block. (187295559)
-   Fixed an issue where the identity and translation fast path of a transformation matrix ignored the `w` component when mapping a 4-component point. (187297446)
-   Fixed `@container` style queries on a pseudo-element’s host element using outdated style data. (187814567)
-   Fixed layout performance for percentage `flex-basis` in nested column flex containers. (188404460)
-   Fixed elements with `aspect-ratio` not shrinking inside a column `display: flex` container. (188649852)
-   Fixed `aspect-ratio` being ignored on out-of-flow boxes with `height: fit-content`, `min-content`, or `max-content`. (188834114)
-   Fixed table cells after a `width: 0` column being positioned incorrectly. (188939862)
-   Fixed the initial value of `position-visibility` to be `anchor-visible`. (189049110)
-   Fixed grid items with `aspect-ratio` and a percentage height not shrinking when the grid became narrower. (189253538)
-   Fixed scroll snap animation taking a long time to settle on iOS after flicking past the last snap position. (189473962)
-   Fixed word joiners breaking punctuation wrapping. (189968795)
-   Fixed `light-dark()` inside `image-set()` incorrectly accepting a bare string as an image URL. (190560743)
-   Fixed `word-break: keep-all` allowing incorrect line breaks, such as after commas within numbers and after opening parentheses. (190641823)
-   Fixed `document.fonts.ready` never resolving when an unused `@font-face` has a failing `local()` source followed by a `url()` source. (191158203)
-   Fixed content in flex containers being cut off, by reverting a change to the flex base size of items with `min-width` or `max-width`. (191245011)

### Canvas

-   Fixed `ctx.font` not re-resolving relative font sizes when set to the same string after the canvas element’s style changed. (184194378)
-   Fixed the canvas `font` keywords `larger` and `smaller` scaling by 1.02 instead of approximately 1.2. (184312611)
-   Fixed `isPointInPath()`, `isPointInStroke()`, and transform methods on a canvas with zero width or height returning wrong results or being ignored. (185387739)
-   Fixed an issue where a placeholder `<canvas>` element with no pushed `OffscreenCanvas` frame would fail instead of returning a transparent black image. (186229685)
-   Fixed an issue where an off-by-one error in the bottom-row check caused canvas noise injection to misclassify the bottom-left pixel. (186640624)
-   Fixed a performance regression where drawing a canvas onto itself with `drawImage` prevented its backing surface from being recycled. (186731221)
-   Fixed an issue where a canvas 2D context remained unusable after a temporary failure to allocate its backing store. (186799597)
-   Fixed an issue where drawing to `<canvas>` computed path bounds unnecessarily when the whole backing store was already marked dirty. (186946552)
-   Fixed a WebGL regression with texture uploads that specify a format and type. (190047059)

### DOM

-   Fixed the realm of nodes to match the DOM Standard, including when a node is adopted into another document or its frame is removed. (182513680)
-   Fixed `document` named property lookup for nested `<object>` and `<embed>` elements so it matches `Object.getOwnPropertyNames(document)`. (185692850)
-   Fixed `window.open()` with `noopener` setting an opener on a reused window and returning `null` instead of the window when targeting `_self`. (185957071)
-   Fixed cloned documents losing their opt-in to declarative shadow roots, and fixed documents from `Document.parseHTMLUnsafe()` having an opaque origin. (186535718)

### Editing

-   Fixed an issue that `<font face>` disallowed font names that were not valid CSS identifiers. (51409819)
-   Fixed aborting a dead key composition not firing `compositionend`, or firing it with empty `data` instead of the dead key character. (166881240)
-   Fixed choosing a spelling suggestion firing input events with `inputType` set to `insertText` instead of `insertReplacementText`. (166940428)
-   Fixed pasted text being cut off in some web-based code editors. (184653264)
-   Fixed typing a space in editable content inside a `<summary>` or `<button>` element also activating that element. (185479319)
-   Fixed an issue on macOS where the Copy option was enabled in the edit menu after selecting text in a PDF that disallows copying. (186648332)

### Forms

-   Fixed an issue where the `datalist` popup menu was presented in the wrong place on a screen to the left of the main screen. (181967418)
-   Fixed `<select multiple>` on iOS not updating its button text when the selection changes. (185150121)
-   Fixed dragging the thumb of a vertical or transformed `<input type="checkbox" switch>` toggling it at the wrong position. (185284079)
-   Fixed the thumb of `<input type="checkbox" switch>` being tinted while pressed on macOS. (185957232)
-   Fixed only one new window opening when a page submitted several forms or followed several links with `target="_blank"` in a row. (186253237)
-   Fixed `ElementInternals`’s `setValidity()` not normalizing newlines in the validation message the way `setCustomValidity()` does. (186355497)
-   Fixed email address AutoFill suggestions remaining visible after a page hides the text field. (186460446)
-   Fixed search fields missing their magnifying glass icon. (188825692)
-   Fixed customizable `<select>` picking an option on `mousedown` and `keypress`, so you can now press, drag to an option, and release to choose it. (188830823)
-   Fixed `<select>` to update every `<selectedcontent>` element it contains, not just the first one, to match the updated HTML specification. (189041604)
-   Fixed `<optgroup>` labels so only a `<legend>` that is the first element child is used, falling back to the `label` attribute, to match the HTML specification. (189042427)
-   Fixed an `<option>` being chosen by its access key when it is disabled. (189042890)
-   Fixed picking an option in an `appearance: base-select` picker to set its dirtiness and to not pick in a disabled `<select>`. (189043002)
-   Fixed `<selectedcontent>` not updating when the user picked an option in a single-select list box. (189043051)
-   Fixed `<select>` computing the style of its selected option from outdated ancestor styles. (189167314)
-   Fixed creating a `<select>` triggering a Content Security Policy `style-src` violation. (190641471)

### HTML

-   Fixed a color input with `display: none` not opening when its `<label>` is clicked. (100476630)
-   Fixed CDATA sections not being allowed at integration points during fragment parsing. (182349692)
-   Fixed the HTML parser building invalid DOM trees when script moved elements into another document, a shadow root, or a `<template>` while the page was still being parsed. (183256491)
-   Fixed a `<label>` default action triggering when clicked interactive content removes itself. (184381262)
-   Fixed clicking an element nested inside a checkbox or radio input wrongly activating the ancestor input. (184441087)
-   Fixed focus not being restored to the correct element when a `<dialog>` is closed. (184751412)
-   Fixed confirming an IME composition removing its containing positioned element. (184918934)
-   Fixed the dialog focusing steps not moving focus after calling `show()` because the `<dialog>` was still treated as unrendered. (185156091)
-   Fixed `dialog.close()` restoring focus even when focus was not inside the dialog and the dialog was not modal. (185549474)
-   Fixed `documentElement.focus()` to move focus to the viewport instead of doing nothing. (185567540)
-   Fixed the HTML parser inserting an element into its own subtree when a custom element’s constructor moved the element’s parent into a shadow root or a `<template>` during parsing. (185861243)
-   Fixed script elements parsed from XML by `DOMParser` executing after being cloned. (185943138)
-   Fixed content placed outside a misnested `<table>` being inserted in the wrong place, or dropped, when script moved the table while the page was still being parsed. (186340113)
-   Fixed setting `innerHTML` on a `<template>` inside a `<form>` dropping nested `<form>` elements from the parsed content. (186888019)
-   Fixed setting `innerHTML` on SVG or MathML elements dropping NULL characters at the start of the content instead of replacing them with U+FFFD, and treating a leading CDATA section as a comment. (187185909)
-   Fixed NULL characters being dropped instead of replaced with U+FFFD when setting `innerHTML` on elements such as `<textarea>`, `<title>`, and `<style>`. (187277178)

### Images

-   Fixed an `<img>` showing an SVG with `height="0"`, a `viewBox`, and no width filling its container instead of rendering at zero width. (186891076)

### JavaScript

-   Fixed `worker.terminate()` and page reloads not terminating a worker that is blocked in `Atomics.wait` or a WebAssembly `atomic.wait`. (147482360)
-   Fixed an issue in JavaScriptCore where a stale inline cache for a custom accessor on a previously flattened dictionary could persist after the accessor was shadowed, which could cause code that replaces built-in properties at runtime (such as a test mocking library overriding `XMLHttpRequest`) to keep using the original value. (180048596)
-   Fixed an issue where `Intl.DurationFormat` in `digital` style included a stray separator when `minutesDisplay` was set to `"auto"` and minutes ended up hidden. (180722012)
-   Fixed JavaScript module imports that failed with an HTTP or network error being cached, so a later `import()` of the same module can now retry. (182908208)
-   Fixed the `String.prototype.localeCompare()` collator cache going stale after a language change. (184096794)
-   Fixed `Array.prototype.sort()` not being stable when called without a comparator. (184189734)
-   Fixed global object attribute getters and setters throwing when called as bare functions from global scope. (184273476)
-   Fixed `Iterator.prototype.join()` to match the latest specification. (184321382)
-   Fixed `Iterator.prototype.chunks()` and `Iterator.prototype.windows()` to match the latest specification. (184321801)
-   Fixed `Intl.Locale` collections not being sorted. (184322384)
-   Fixed `formatToParts()` omitting the era separator that `format()` inserts. (184382546)
-   Fixed the `import defer` implementation to match the updated proposal. (184423667)
-   Fixed an issue where `Array.prototype.toSpliced` threw a `TypeError` instead of a `RangeError` when the array’s length was `Infinity`. (184438837)
-   Fixed `\P{...}` on the right side of a `v` mode `&&` or `--` operation being treated as a union. (184443379)
-   Fixed non-ISO calendar date field resolution at the edges of the supported range. (184478785)
-   Fixed a regular expression string-list alternative containing a non-BMP character matching on only its leading code units. (184582034)
-   Fixed the `WebAssembly.Global` `value` setter not treating a missing argument as `undefined`. (184608074)
-   Fixed Unicode property escapes ignoring case-insensitive matching in `u` and `v` modes. (184762230)
-   Fixed the Before Hijra era year being computed from rendered text instead of the calendar. (184853584)
-   Fixed `Promise.try()` to resolve its result with `PromiseResolve`, so a promise returned by the callback is no longer wrapped in an extra promise. (185064567)
-   Fixed `Uint8Array.prototype.setFromBase64()` so that nothing is read and no error is thrown when the target array has zero length. (185073630)
-   Fixed the `Referer` header sent for descendant and dynamically imported module script fetches. (185943042)
-   Fixed `String.prototype.replace` with a unicode regular expression splitting a surrogate pair after an empty match. (186143674)
-   Fixed an issue where `TypedArray` `setFromTypedArray` could not use `memmove` when the region was intentionally overlapping and the spec algorithm needed to read back the modified result. (186145219)
-   Fixed an issue where the `TypedArray` constructor could produce incorrect results when copying `Array` content whose element access has side effects. (186227333)
-   Fixed an issue where a character following a class set operand in a `/v` mode regular expression class incorrectly added `U+0000` to the class. (186319779)
-   Fixed an issue where `Object.freeze()` did not invalidate the megamorphic inline cache epoch, which could cause stale property accesses on a frozen object. (186393610)
-   Fixed an issue where deleting a property of a dictionary prototype in place did not invalidate the megamorphic store cache. (186513123)
-   Fixed an issue where regular expression lookbehind assertions could fail to match, or match at an invalid position, due to incorrect handling of surrogate pairs in the regular expression interpreter. (186536137)
-   Fixed an issue where `Atomics.isLockFree()` converted its argument with a 32-bit integer conversion instead of `ToIntegerOrInfinity`, which could cause it to incorrectly return `true` for large size values. (186610789)
-   Fixed an issue where a JIT fast path for `RegExp.prototype.test` could skip the required read of `lastIndex`, silently dropping observable side effects. (186792229)
-   Fixed an issue where tail-call optimization was skipped for `eval` calls that didn’t resolve to the real `eval` function, and incorrectly applied inside generator and async function bodies, which could produce incorrect results. (186840477)
-   Fixed an issue where `RegExp.escape` incorrectly narrowed supplementary code points to 16 bits. (186962453)
-   Fixed an issue where a `\-` following a class set operand in a `/v` mode regular expression class incorrectly threw a `SyntaxError`. (186962513)
-   Fixed an issue where `RegExp::deleteCode()` cleared a regular expression’s cached pattern atom, which could cause incorrect values from static `RegExp` properties such as `leftContext` and `rightContext` after the compiled code was reclaimed while idle. (187104089)
-   Fixed an issue where `String.prototype.at` and `String.prototype.codePointAt` could return an incorrect value for an out-of-bounds or negative index because the JIT compiler could eliminate their bounds check. (187336661)

### MathML

-   Fixed an issue where U+2016 (DOUBLE VERTICAL LINE) was missing the symmetric property in the MathML operator dictionary. (179558196)

### Media

-   Fixed garbled audio when playing WebM files that use `BlockGroup` elements instead of `SimpleBlock` elements. (158943997)
-   Fixed videos immediately exiting fullscreen back to inline after an earlier video had been played in fullscreen. (174807377)
-   Fixed an issue where interacting with the inline media controls could dismiss a site’s custom video presentation. (181244652)
-   Fixed an issue where finding text starting from a selection could resolve to the wrong caption cue instead of the one nearest the video’s playhead. (182001231)
-   Fixed video failing with `MEDIA_ERR_ABORTED` and restarting from the beginning after restoring a page from the back/forward cache. (183119720)
-   Fixed `requestFullscreen()` and `requestPictureInPicture()` not consuming user activation. (183621577)
-   Fixed `MediaRecorder` dropping pending video frames when recording is stopped. (183975207)
-   Fixed the auto position of a WebVTT cue with `start` or `end` text alignment to be 50%. (184039946)
-   Fixed `MediaRecorder` dropping a frame whenever the writer input reports that it is not ready. (184271782)
-   Fixed an issue where wireless playback could create a remote media session helper too eagerly, which could delay switching an active playback route to a wireless device. (184536781)
-   Fixed an issue where a video could begin playing ahead of another video that requested playback earlier while audio session activation was still pending. (185043324)
-   Fixed an issue where `MediaRecorder` could hold back a lone video keyframe indefinitely instead of using it to start a new recording segment. (186229843)
-   Fixed an issue where an AV1 sequence header that exactly filled the buffer was incorrectly rejected due to an off-by-one bounds check. (187306821)
-   Fixed an issue where black video-range pixel buffers were produced with super-black values instead of legal black. (187309125)
-   Fixed the `play()` promise not resolving for MSE content when the FairPlay content key is already known. (188022794)
-   Fixed the WebCodecs H.264 encoder buffering too many frames. (188201578)
-   Fixed video disappearing when returning from Picture-in-Picture to element fullscreen and then inline on iOS. (188256091)
-   Fixed paused video starting to play again without user interaction in a hidden or minimized window. (188824968)
-   Fixed WebCodecs VP8, VP9, and AV1 encoders encoding uninitialized data for 10-bit frames. (189532957)
-   Fixed Media Source Extensions playback permanently stalling after a video track is flushed. (190456521)
-   Fixed swiping down a fullscreen video putting it into mini-player mode. (191046166)
-   Fixed `readyState` not returning to `HAVE_METADATA` when seeking to an unbuffered range, which paused video while scrubbing. (191310594)

### Navigation API

-   Fixed `sourceElement` reporting the deepest clicked element instead of the element responsible for the navigation. (184581613)
-   Fixed `NavigationHistoryEntry` returning `null` instead of the empty string for `url`, `key`, and `id` when the document is not fully active. (184590003)
-   Fixed `navigateEvent.scroll()` not scrolling to the beginning of the document when the fragment does not exist. (184595100)
-   Fixed `navigation.activation.from` not being `null` when navigating away from the initial `about:blank`. (184624752)
-   Fixed `navigateerror` not firing for a navigation started from a `navigateerror` handler. (184633618)

### Networking

-   Fixed `application/json` responses with no `charset` showing garbled text when displayed in a frame, by decoding them as UTF-8. (71522231)
-   Fixed a same-frame fragment navigation cancelling a download started by a `download` attribute click in the same task. (165498647)
-   Fixed `<link rel=preload as>` keywords not being matched ASCII case-insensitively. (184013239)
-   Fixed CORS preflight requests hanging indefinitely when the server’s `OPTIONS` response body never finished, by deciding the preflight from the response headers. (184231090)
-   Fixed PDF byte-range requests being blocked by the `connect-src` Content Security Policy directive instead of `object-src`. (184258237)
-   Fixed a Content Security Policy `host-source` of the form `*:*/path` not matching. (184902666)
    
-   Fixed a policy decision that outlives its navigation being applied to an unrelated load. (184974939)
    
-   Fixed cookies being stored as session cookies when their `Expires` date uses the month-before-day format produced by `Date.prototype.toString()`. (185840799)
-   Fixed parsing of `Range` header values for `blob:` URLs and CORS-safelisted requests to match the Fetch Standard. (186856678)
-   Fixed an issue where reading a file-backed `Blob` range larger than 2GB truncated the read length due to an integer overflow. (187207663)
-   Fixed an issue where validation of an HTTP header value did not check its final character, allowing control characters and DEL to be accepted as valid. (187288970)
-   Fixed failed speculative prefetches causing the actual navigation to fail. (188633133)
-   Fixed non-ASCII `Last-Event-ID` request header values being UTF-8 encoded twice, including for `EventSource` reconnects through a redirect. (190165073)
-   Fixed the third-party IP address cloaking defense capping the lifetime of cookies set by `google.com` subdomains. (191056176)

### Performance

-   Fixed hidden page throttling heuristics not being applied to newly created pages. (185461584)
-   Fixed excessive CPU and power usage caused by `IntersectionObserver` observation on pages with many observed elements. (185839711)
-   Fixed an issue where style resolution for elements sharing a `scroll-timeline` name could block the main thread for multiple seconds. (186090970)
-   Fixed an issue where `ScrollingStateTree::insertNode` performed redundant work reordering children on pages with many sibling scrolling nodes. (186143008)
-   Fixed an issue where ordinary property changes, such as toggling `overflow: hidden`, could trigger an unnecessary full-layer repaint. (186422878)

### Rendering

-   Fixed text selection highlighting extending incorrectly when a float precedes the text. (109610452)
-   Fixed an issue where a layer with a negative `z-index` inside a stacking context failed to composite correctly when overlapping an externally composited layer. (130595406)
-   Fixed text underlines rendering incorrectly for Urdu text. (161299983)
-   Fixed an issue where `box-shadow` rendering broke when the page was zoomed. (169167365)
-   Fixed an issue where the `<mo>` operator dictionary was consulted even when the element contained non-text content. (173078723)
-   Fixed characters overlapping adjacent text when a space glyph’s base advance is substituted. (180227130)
-   Fixed incorrect element dimensions being reported for content inside an `iframe` whose owner element generates no box. (181639379)
-   Fixed content overlapping when an element gains a scrollbar during layout. (183465635)
-   Fixed Arabic letters in adjacent inline boxes not being joined. (184071471)
-   Fixed a self-collapsing block nested in an inline box losing its margin when the root has a border. (184145672)
-   Fixed trailing whitespace not being collapsed before a block nested in an inline box. (184151239)
-   Fixed baseline alignment ignoring the offset of a block level box nested in an inline box. (184153324)
-   Fixed an empty orthogonal block nested in an inline box stretching the line. (184158817)
-   Fixed the margin after a block level box on a line being lost on relayout. (184159645)
-   Fixed an empty editable container with only an out-of-flow child losing its line. (184176269)
-   Fixed a float inside a block nested in an inline box intruding at the wrong position. (184184683)
-   Fixed the baseline of an inline-block whose last line box holds a block level box dropping that line’s offset. (184222186)
-   Fixed nested inline boxes around a block level box being stretched by their nesting depth. (184222677)
-   Fixed an inline box with cloned decorations generating an extra line between two block level boxes. (184241600)
-   Fixed a block whose content is a table being treated as self-collapsing. (184337051)
-   Fixed a block level box’s margin after being counted twice when only that box needs layout. (184344633)
-   Fixed an outside list marker making its list item’s children inline. (184380304)
-   Fixed an excluded list marker aligning with a block level box on a line instead of the first line of text. (184405037)
-   Fixed text autosizing on iOS enlarging text too much when a block-level box sits on the same line as text. (184505321)
-   Fixed a block level box on a line reporting its scrollable overflow at its static position. (184505703)
-   Fixed a block level box on a line not starting a new paragraph for `unicode-bidi: plaintext` and `text-indent: each-line`. (184505835)
-   Fixed a highlight on the line after a block level box covering the box’s margin. (184506039)
-   Fixed a block level box on a line switching off `text-wrap: balance` for the whole container. (184508888)
-   Fixed inline boxes that are not relatively positioned offsetting their out-of-flow children by the position of the line. (184512485)
-   Fixed a block level box on a line not contributing its margin box to its container’s overflow. (184526625)
-   Fixed list-based hit testing reporting the container before a block level box on an earlier line. (184527135)
-   Fixed selection gaps not being filled around a block level box on a line. (184527621)
-   Fixed a forced page break after a block level box on a line not moving the following content to the next page. (184712866)
-   Fixed a float not being offered to the caret when its container has a block level box on a line. (184713698)
-   Fixed a `<fieldset>` on a line taking its legend’s overhang twice. (184714637)
-   Fixed a `visibility: visible` child with `overflow: hidden` staying hidden inside a positioned `visibility: hidden` parent. (184801325)
-   Fixed a box that collapsed through with clearance on a line pushing the following content down by its margin. (184917509)
-   Fixed intrinsic width computation when a line holds a block level box. (184968113)
-   Fixed a list marker overlapping the list item content when the marker text is right-to-left. (185048387)
-   Fixed an outside list marker keeping a line of its own when a block is appended to an empty list item. (185109123)
-   Fixed a block-level box on a line being handed its own float as an intruding float. (185109160)
-   Fixed list markers not updating when the list item’s font changes dynamically. (185330733)
-   Fixed an issue where adjoining margins did not collapse when a container’s first child was a float or an out-of-flow box. (185591842)
-   Fixed an issue where margins did not collapse after a self-collapsing block-level box on a line. (185598333)
-   Fixed an issue where a list marker was painted on top of the list item’s content instead of behind it. (185741211)
-   Fixed an issue where a block-level box on a line was left behind when a column break moved the line. (185787568)
-   Fixed an issue where a `max-width` length was not honored on an out-of-flow replaced element with an intrinsic aspect ratio. (185831651)
-   Fixed a relatively positioned block-level box on a line reporting scrollable overflow as wide as the entire line. (185835450)
-   Fixed an issue where an orthogonal block-level box inside an inline box made its container as wide as the box instead of as wide as its content. (185890940)
-   Fixed the position of an orthogonal block-level box inside an inline box. (185895981)
-   Fixed `background-size: cover` painting nothing for an SVG image with an extreme natural aspect ratio. (186006463)
-   Fixed an issue where accents and other combining marks could be painted outside their base letter when letter-spacing, word-spacing, expansion, or synthetic bold were applied. (186013305)
-   Fixed a regression that caused extra spacing to appear between an image and surrounding content near the bottom of a page. (186102748)
-   Fixed an issue where hovering links could trigger unnecessarily wide repaints, by repainting ink-overflow-only style changes without running inline layout. (186104270)
-   Fixed an issue where text nodes inside a `display: contents` element received redundant updates during style resolution. (186246705)
-   Fixed an issue where content changing inside an element with a `blur()` filter did not properly repaint, leaving stale pixels around the edge of the filtered region. (186278957)
-   Fixed an issue where a MathML `rowspan="0"` attribute was incorrectly clamped to 1. (186420659)
-   Fixed an issue where non-MathML children of `<annotation>` and `<annotation-xml>` were not rendered. (186429768)
-   Fixed an issue where drawing a native image did not respect the requested `InterpolationQuality`, affecting image scaling across canvas, SVG, and PDF rendering paths. (186439811)
-   Fixed an issue where a layer with `clip-path` or `mask` could be treated as fully opaque, causing incorrect rendering. (186722177)
-   Fixed an issue where a `position: sticky` element with `-webkit-box-reflect` applied could composite its reflection incorrectly. (186812790)
-   Fixed text in the Best Buy Apple Pay button rendering inverted, by reverting a change to how glyphs are drawn. (187741746)

### SVG

-   Fixed an issue where SVG conditional processing attributes on `clipPath`, `mask`, and `pattern` elements incorrectly prevented the resource from being referenced. (19103270)
-   Fixed an issue where SVG number attributes did not revert to their initial value when removed or set to an invalid value. (165378154)
-   Fixed `SVGSVGElement.currentScale` being a no-op on an outermost `<svg>` that is not the document root. (180889449)
-   Fixed a `clip-path` basic shape being mispositioned on a `<foreignObject>` with a non-zero `x` or `y`. (182755161)
-   Fixed changes to the `href` of an SVG `<image>` not updating the `<use>` elements that reference it. (183402463)
-   Fixed SVG enumerated attributes not reverting to their initial value when removed or set to an invalid value. (184076505)
-   Fixed a `clip-path` basic shape being mispositioned on a rotated or scaled SVG element. (184494108)
-   Fixed `<animateMotion>` ignoring a zero-length motion path. (184569273)
-   Fixed an issue where a SMIL animation of a presentation attribute was never released after the animated element was detached from the document, permanently freezing the animated value. (185452156)
-   Fixed an issue where `SVGLength` resolved `ex` units by rounding the font’s x-height up to a whole pixel, causing the SVG DOM and `getComputedStyle` to disagree. (185984854)
-   Fixed an issue where additive color animations in SVG lost precision due to per-layer 8-bit rounding. (186223510)
-   Fixed an issue where an SVG transform change could leave an ancestor layer’s cached repaint rects stale, resulting in incorrect repainting. (187005898)
-   Fixed an issue where SVG images used in `<img>` elements or CSS `url()` references were treated as animating even when they contained no animations, and where CSS animations inside an SVG image were not counted as animation. (187106396)
-   Fixed tearing down SMIL animation correctly even if its target element or its attribute name changes in reentrant code. (189708246)
-   Fixed removing or retargeting an active `<animateMotion>` leaving its previous target in an animated state. (191240656)

### Scrolling

-   Fixed an issue where re-snapping did not select the snap area aligned in both axes when multiple targets were aligned. (182285397)
-   Fixed an issue where `scroll-snap-align` was not respected when scrolling to an anchor or calling `scrollIntoView()`. (182544180)
-   Fixed `element.scroll()` and `element.scrollTo()` not scrolling inside a `content-visibility: hidden` subtree. (184935071)

### Security

-   Fixed an issue where navigations to external URLs in subframes were not consistently blocked. (185801936)
-   Fixed an issue where `CredentialStorage::removeCredentialsWithOrigin` failed to purge HTTPS credentials that used the default port. (187210150)

### Spatial Web

-   Fixed an issue where the background color of `HTMLModelElement` did not match spec for non-opaque colors. (181641249)

### Web API

-   Fixed an issue where `scrollWidth` and `clientWidth` returned inconsistent values when the page was zoomed in or out due to rounding. (121879134)
-   Fixed a missing `resize` event when an iframe transitions from `display: none` to visible. (174638256)
-   Fixed an issue where a user gesture authorization token was not properly verified for Digital Credentials requests. (174908839)
-   Fixed an issue where Scroll To Text Fragment directives could run outside `text/html` and `text/plain` documents. (181763736)
-   Fixed an issue where `replaceChildren()` could not replace a document’s children. (181921026)
-   Fixed exceptions in workers, including script parse errors, not being reported correctly. (182111908)
-   Fixed the Digital Credentials API settling the `navigator.credentials.get()` promise synchronously instead of queuing a global task as required by the specification. (182678875)
-   Fixed `getBoundingClientRect()` returning a non-zero rect for SVG elements inside hidden containers. (183425103)
-   Fixed several `URLPattern` matching issues affecting Service Worker routing, including incorrect encoding of the `username` and `password` components and unhandled unclosed pattern groups. (183434701)
-   Fixed an issue where WebDriver reported an empty URL instead of `about:blank` for a browsing context that had not yet navigated. (183468933)
-   Fixed reentrant custom element construction by implementing the active custom element constructor map. (184050659)
-   Fixed fullscreen state not being unwound when entering fullscreen fails. (184157871)
-   Fixed the `SharedWorkerGlobalScope` prototype not being an immutable prototype exotic object. (184190755)
-   Fixed the `scrollend` event not firing when wheel-scrolling a subframe. (184352772)
-   Fixed `DataTransfer.getData("url")` returning the whole `text/uri-list` instead of only its first URL. (184988378)
-   Fixed `DataTransferItem.kind` to return an empty string once the item is no longer part of an active drag data store. (185010027)
-   Fixed a streaming `fetch()` response body being withheld from the reader until the next network chunk arrived. (185883588)
-   Fixed an issue where `Cache.delete()` and `Cache.keys()` swallowed exceptions thrown while constructing a `Request` from a URL string. (186636105)
-   Fixed a regression where WebXR hit testing failed with a `TypeError` when `offsetRay` was not specified. (186997100)
-   Fixed `DataTransferItemList.clear()` removing items when the drag data store is not in read/write mode. (187160061)
-   Fixed randomized `navigator.hardwareConcurrency` values in known fingerprinting scripts, which now alternate between 4 and 8. (190053521)
-   Fixed: Improved performance of repeated `document.querySelector()` calls by caching results. (190071412)
-   Fixed “Copy to clipboard” actions not always working the first time after script evaluated on behalf of a client consumed the page’s transient user activation. (190767489)

### Web Apps

-   Fixed an issue where Home Screen web apps showed an overly pronounced blur at the top of the screen. (190659242)

### Web Audio

-   Fixed `AudioWorkletGlobalScope.currentFrame` reporting `0` for a worklet created while the context is suspended. (184081765)
-   Fixed an `AudioWorkletProcessor` being torn down too early after `process()` returns `false`. (184107806)
-   Fixed the `AudioWorkletNode` `processorerror` event missing `filename`, `lineno`, and `colno`. (184224032)
-   Fixed `MediaStreamAudioSourceNode` capturing the wrong track and continuing to play after the track ends. (184224142)
-   Fixed a zero-duration `exponentialRampToValueAtTime()` at a non-frame-aligned time rendering `NaN`. (184434164)
-   Fixed setting `ConvolverNode.buffer` to `null` not releasing the impulse response. (184434803)
-   Fixed reverse playback of buffers longer than 2^23 frames extrapolating outside the source samples. (184439324)
-   Fixed `AudioBufferSourceNode` ignoring the offset passed to `start()` when using a negative `playbackRate`. (184484940)
-   Fixed `AudioBufferSourceNode` to clamp out-of-range `loopStart` and `loopEnd` values. (185752079)
-   Fixed an issue where `AudioBufferSourceNode` rendered only silence when `start()` was called with an out-of-bounds offset and a negative `playbackRate`. (185769043)

### Web Extensions

-   Fixed an issue where `i18n.getMessage()` dropped non-string substitution arguments instead of coercing them to strings. (149855718)
-   Fixed an issue where `webRequest.onBeforeRequest` reported the resource type `main_frame` instead of `sub_frame` for subframe document loads. (167403388)
-   Fixed an issue where a high priority static declarativeNetRequest redirect rule was not favored over a low priority session redirect rule. (176176246)
-   Fixed an issue where `webRequest` events did not fire for loads blocked by a declarativeNetRequest rule. (176177851)
-   Fixed an issue where `webRequest` events did not fire for page loads created with `tabs.create`. (177727052)

### Web Inspector

-   Fixed Canvas recordings that are no longer in use continuing to hold memory. (35893620)
-   Fixed resource search returning duplicate results for the same resource. (42879586)
-   Fixed an issue where every `<input>` element showed a Scroll badge in the Elements tab. (101661656)
-   Fixed an issue where search results did not select the corresponding source code line for fetched JSON. (118115749)
-   Fixed an issue where search in Web Inspector did not find results inside the shadow DOM. (126458322)
-   Fixed Find in Page not working in Responsive Design Mode. (158871569)
-   Fixed an issue where Web Inspector could crash when selecting a popover matching a nested `@scope` with a bare declaration. (181745000)
-   Fixed an issue where Web Inspector mapped the `crimson` named color to the wrong RGB value. (182090064)
-   Fixed an issue where the gradient editor in Web Inspector dropped explicit `0%` color stops and misparsed leading radial color stops. (182172439)
-   Fixed an issue where autocompleting a vendor-prefixed value in Styles could duplicate the prefix, for example producing `-apple--apple-system`. (182178871)
-   Fixed `file://` resources showing unnamed folders in the Sources tab when grouped by path. (182657742)
-   Fixed WebGPU canvases being treated as CSS canvases in the Canvas tab. (184346714)
-   Fixed an exception when selecting a CDATA section in the DOM tree. (185027124)
-   Fixed `WebSocket` handshake headers sometimes missing from the Network tab. (185255819)
-   Fixed scripts from other frames disappearing from the Sources tab when an iframe navigates. (187042936)
-   Fixed the Styles panel showing incorrect information for CSS rules that mix nested `@media` rules with declarations. (187701896)
-   Fixed the “Request Data” arrow in the Network tab’s Headers view opening the response body instead of the request body. (188816643)
-   Fixed the Sources tab showing no scripts when inspecting a device running an older OS. (188830442)
-   Fixed Timelines recordings after the first one capturing no data. (189690367)
-   Fixed Safari extension content scripts missing from the Sources tab. (190789931)

### WebAssembly

-   Fixed inconsistent `CompileError` messages when compiling a WebAssembly module with more than one invalid function by always reporting the error for the lowest function index. (140651602)
-   Fixed a re-exported imported `WebAssembly.Tag` not being the same object as the one that was imported. (185121644)
-   Fixed re-exporting an imported immutable `WebAssembly.Global` so that the exports object returns the same object instead of a new wrapper. (185184951)
-   Fixed `WebAssembly.Module.imports()` and `WebAssembly.Module.exports()` exposing the `type` field from the unfinished JS Type Reflection proposal. (185281658)
-   Fixed an issue where JS string builtins and imported string constants were not applied when compiling WebAssembly modules loaded as ES modules. (186037843)
-   Fixed an issue where the `WebAssembly.Exception` constructor rejected `null` options and incorrectly accepted non-object options. (186319813)
-   Fixed an issue where the WebAssembly validator rejected `i31.get_s` and `i31.get_u` when the operand’s static type was a bottom reference type. (186660590)

### WebDriver

-   Fixed WebDriver BiDi `script.callFunction` cutting off part of error messages. (186311752)
-   Fixed the Delete All Cookies command returning before all cookies were deleted. (186410147)
-   Fixed SafariDriver mis-parsing the next request on a keep-alive connection after a `GET` request with a body. (186496411)
-   Fixed WebDriver passing malformed or unknown element and shadow root references to scripts instead of returning an error. (186602209)
-   Fixed WebDriver returning a “stale element reference” error instead of “no such element” for an element from a different browsing context. (186615759)
-   Fixed WebDriver reporting “no such element” instead of “no such shadow root” for a shadow root reference from a different browsing context. (186698241)
-   Fixed WebDriver not handling right-side modifier keys, such as `ShiftRight` and `ControlRight`, on Apple platforms. (186961436)
-   Fixed the Add Cookie command dropping a cookie that has no `sameSite` attribute. (187193380)
-   Fixed WebDriver reporting “no such element” instead of “stale element reference” when a script returns a stale node. (188826494)

### WebGL

-   Fixed an issue where WebGL contexts created with `premultipliedAlpha: false` were composited incorrectly. (53509398)
-   Fixed the orientation and improved the performance of WebGL canvas contents copied into an image, such as when drawing a WebGL canvas into a 2D canvas or an `ImageBitmap`. (184913852)
-   Fixed `getAttribLocation()` and `getUniformLocation()` not reporting an `INVALID_OPERATION` error when querying an unlinked program with a reserved name prefix. (185565011)

### WebGPU

-   Fixed an issue where uploading a `canvas` as a WebGPU texture had very poor performance. (153642354)
-   Fixed `GPUQueue.copyExternalImageToTexture()` uploading indexed PNG images incorrectly. (184529653)
-   Fixed a GPU hang when a render pass issued repeated `drawIndirect()` or `drawIndexedIndirect()` calls using the same buffer. (185057290)
-   Fixed a typo in WGSL diagnostics that named the `sampler_comparison` type incorrectly. (186031593)
-   Fixed an issue where `GPUDevice.createBindGroup()`‘s fast path failed to reuse bind groups containing a `GPUBuffer` entry alongside an external texture, forcing an unnecessary full rebuild. (186379208)
-   Fixed an issue where a WebGPU external texture imported from a `video` element using WebM or MSE playback rendered as a black placeholder instead of the video frame. (186470526)
-   Fixed an issue where using WebGPU render bundles on some GPUs could cause the device to be unexpectedly lost. (186688781)
-   Fixed an issue where WebGPU could report the `primitive-index` feature as available on GPUs that don’t support it, resulting in an uncaptured error. (186690340)
-   Fixed an issue in WebGPU where an array value constructor referenced through a type alias could generate invalid Metal Shading Language, silently producing incorrect compute results. (186803296)
-   Fixed an issue in WebGPU where inlining three or more calls to a function operating on a large struct could silently miscompile on some devices, producing incorrect results. (186804865)
-   Fixed an issue where asynchronous pipeline creation could stall rendering. (187296614)

### WebKit API

-   Fixed `WebPage.backForwardList` in the SwiftUI WebKit API not reflecting navigations, so the list now updates reliably and changes to it can be observed. (184634983)
-   Fixed an issue where `WKWebView.magnification` reported the pre-gesture scale for a few moments after a pinch-to-zoom gesture ended, instead of the scale about to commit. (185381317)

### WebRTC

-   Fixed TURN server URLs containing query-string parameters such as `?transport=tcp` being rejected, which prevented relay ICE candidates from being gathered. (184556197)
-   Fixed 8-bit YUV 4:2:2 VP9 frames from the software decoder being converted with the U and V planes swapped. (189584834)