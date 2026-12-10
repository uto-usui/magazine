---
title: "CSS Wrapped 2026"
source: "https://chrome.dev/css-wrapped-2026/"
publishedDate: "2026-12-10"
category: "design"
feedName: "Sidebar"
---

Give a big hand to this year’s web UI!

From CSS components and animations, to new ways of streaming and rendering HTML, the web keeps leveling up. Building richer, faster, and more accessible experiences with modern web platform features is at your fingertips. Here’s a selection of what shipped in Chrome this year.

### [#](#focusgroup)\[focusgroup\]

Implement the “roving tabindex” pattern without JavaScript

Building composite widgets like toolbars, tablists, menus, radiogroups, and listboxes according to the [ARIA Authoring Practices Guide](https://www.w3.org/WAI/ARIA/apg/) usually means hand-coding [the “roving tabindex” pattern](https://developer.mozilla.org/docs/Web/Accessibility/Guides/Keyboard-navigable_JavaScript_widgets#technique_1_roving_tabindex) in JavaScript.

The global `focusgroup` HTML attribute makes this declarative. In the interactive editor below it is used to group the buttons. Press `Tab` to jump across all four toolbar groups and use `←`/`→` to move within each group:

Text editor toolbar with four independent `focusgroup` containers. Press `Tab` to switch groups and `←`/`→` to navigate within each group.

To opt a container into `focusgroup`, add a behavior token (`toolbar`, `tablist`, `radiogroup`, `listbox`, `menu`, or `menubar`) along with optional modifiers (`inline`, `block`, `wrap`, `nowrap`, `nomemory`). For example, the text editor toolbar above pairs separate `focusgroup` instances for formatting toggles and alignment radio controls:

```
<!-- Single Tab stop, inline arrows, wraps, remembers last focus -->
<div focusgroup="toolbar wrap" aria-label="Text formatting">
  <button type="button" aria-pressed="false">Bold</button>
  <button type="button" aria-pressed="false">Italic</button>
  <button type="button" aria-pressed="false">Underline</button>
  <button type="button" aria-pressed="false">Strikethrough</button>
</div>

<!-- Infers radio roles; nomemory + focusgroupstart enters on the active option -->
<div focusgroup="radiogroup wrap nomemory" aria-label="Text alignment">
  <button type="button" aria-checked="true" focusgroupstart>Align left</button>
  <button type="button" aria-checked="false">Align center</button>
  <button type="button" aria-checked="false">Align right</button>
</div>
```

With those attributes alone, the browser collapses all sequentially focusable descendants (including nested wrappers and Shadow DOM) into one Tab stop per group, handles arrow-key navigation, restores focus to the last-focused item on re-entry (unless `nomemory` is set), and infers minimum ARIA roles on generic containers and `<button>` items when no explicit `role` is provided.

In browsers without `focusgroup`, native controls like `<button>` remain reachable via the `Tab` key, though users lose arrow-key navigation, single-Tab-stop behavior, and inferred ARIA roles. Feature-detect support with `'focusGroup' in HTMLElement.prototype` and fall back to a JavaScript roving-tabindex helper and explicit `role` attributes where needed. A [polyfill](https://github.com/microsoft/polyfills/tree/main/packages/focusgroup) is also available.

### [#](#customizable-select-listbox)Customizable Select Listbox

Customizable select support to the listbox rendering mode, including single-select and multi-select in listbox mode

Customizable `<select>` via `appearance: base-select` originally applied only to dropdown selects. It now extends to `<select>` controls in "listbox rendering mode", triggered by the `multiple` attribute or a `size` greater than `1` (such as `<select size="5">` or `<select multiple>`).

Because a listbox renders directly in flow with no trigger button or floating popup, styling it is simpler than styling a regular customizable select: there is no `::picker(select)`, `::picker-icon`, or `<selectedcontent>` to wire up.

```
<select name="features" multiple size="7" class="custom-listbox">
  <optgroup>
    <legend>Layout &amp; Color</legend>
    <option value="border-shape" selected>
      <span class="option-copy">
        <span class="option-title">border-shape</span>
        <span class="option-desc">Custom geometric borders</span>
      </span>
    </option>
    <!-- ... -->
  </optgroup>
</select>
```

```
.custom-listbox {
  appearance: base-select;
  display: flex;
  flex-direction: column;
  gap: 0.35rem;
}

.custom-listbox option::checkmark {
  order: 1;
  margin-inline-start: auto;
  visibility: visible;
  content: "";
}

.custom-listbox option:checked::checkmark {
  content: "✓";
}
```

The demo below pairs both modes side by side: a single-select `<select size="5">` listbox with icons and trailing checkmark badges, and a multi-select `<select multiple size="7">` listbox with `<optgroup><legend>` headings and `::checkmark` styled as checkboxes.

Side-by-side single-select (`<select size="5">`) and multi-select (`<select multiple>`) customizable listboxes built with `appearance: base-select`.

To ensure browsers without support still render a functional classic `<select>` listbox, gate your CSS behind a conditional using a little bit of JavaScript (see [CSSWG Issue #14915](https://github.com/w3c/csswg-drafts/issues/14915)).

### [#](#respect-overscroll-behavior-on-non-scrollable-scroll-containers)Respect overscroll-behavior on non-scrollable scroll containers

Prevent scroll chaining on any scroll container, even when it doesn’t overflow

Setting `overscroll-behavior: contain` on a scroll container prevents scroll chaining so that underlying elements don’t scroll when you reach the boundary. Previously, however, `overscroll-behavior` only kicked in when the scroll container was _actually_ scrollable—meaning it needed at least 1 pixel of overflow.

Starting in Chrome 144, `overscroll-behavior` works on all scroll containers, including non-scrollable ones such as an `overflow: auto` element whose content doesn’t currently overflow, or an element with `overflow: hidden`.

While this change might seem small, it solves a problem developers have been dealing with for ages: Preventing the underlying page from scrolling while a modal `<dialog>` is open, without setting `overflow: hidden` on the root element:

```
dialog {
  overscroll-behavior: contain;
}

dialog::backdrop {
  overflow: hidden;
  overscroll-behavior: contain;
}
```

The key is setting `overflow: hidden` on `dialog::backdrop`: this turns the backdrop into a non-scrollable scroll container so `overscroll-behavior: contain` stops scroll events on both the dialog and its backdrop from chaining to the page behind it.

Prevent a page from scrolling while a modal `<dialog>` is open.

### [#](#scroll-triggered-animations)Scroll-Triggered Animations

Start or stop CSS animations when an element is within or outside a scrolling range

Scroll-Driven Animations [became Baseline Newly available in 2026](https://scroll-driven-animations.style/demos/baseline-newly-available/css/). Where the animations advance or rewind an animation based on scroll progress, Scroll-Triggered Animations are time-based animations that trigger when crossing a specific scroll offset. Say goodbye to `IntersectionObserver` for this type of effect, as you can now do it declaratively in CSS.

Scroll-Triggered Animations are built upon animation triggers: When a trigger becomes active or inactive, an animation can respond to it by playing forwards, playing backwards, pausing, or resetting. For Scroll-Triggered Animations, those triggers are timeline triggers powered by `ScrollTimeline` and `ViewTimeline`, concepts known from Scroll-Driven Animations.

Use `timeline-trigger` to define a named trigger with a timeline source and activation range, and link it to a regular CSS animation using `animation-trigger`:

```
.subject {
  timeline-trigger: --t view() entry 100% exit 0%;
  animation: unclip 0.35s ease-in-out both;
  animation-trigger: --t play-forwards play-backwards;
}
```

When `.subject` is within the specified activation range `entry 100% exit 0%`, the `--t` trigger activates. In response to that activation, the `unclip` animation plays forwards (`play-forwards`). When the subject leaves that range, the trigger deactivates and the animation plays backwards (`play-backwards`) in response.

Basic demo

The API offers many more options, such as using different activation and active ranges. To help you debug these animations, use the [Scroll-Triggered Animations Debugger Extension](https://www.bram.us/2026/10/14/scroll-triggered-animations-debugger-devtools-extension/) for use with Chrome DevTools.

### [#](#scroll-state-scrolled-support)@scroll-state scrolled support

Style descendants based on the most recent scrolling direction.

Chrome 144 extends [`scroll-state` container queries](https://developer.chrome.com/blog/css-scroll-state-queries) with support for the `scrolled` feature. This state query lets you detect the direction of the most recent relative scroll on a `container-type: scroll-state` container.

For example, if you last scrolled towards the bottom of a scroller, the reported value is `bottom` (or the logical variant `block-end`), along with `top` (`block-start`), `left` (`inline-start`), `right` (`inline-end`), axis shorthands (`x`, `y`, `block`, `inline`), or `none` if the container hasn’t been scrolled yet.

This `scrolled` state query can be used to build a pattern we like to call “The Hidey Bar”: When you are scrolling—or have scrolled—towards the end of the page, you want the header or navigation bar to hide itself, and only reveal itself again when you scroll back up the page.

“The Hidey Bar” built with `@container scroll-state(scrolled: bottom)`.

The CSS looks like this:

```
html {
  container-type: scroll-state;
}

/* Show by default */
header {
  position: fixed;
  inset: 0 0 auto;
  transition: translate 0.2s;
  translate: 0 0;

  /* Hide when you scroll toward the bottom */
  @container scroll-state(scrolled: bottom) {
    translate: 0 -100%;
  }
}
```

First, it sets up a `scroll-state` container on the `html` element. By default, the `header` bar is visible, but when you’ve scrolled down it gets placed out of view using the `@container scroll-state(scrolled: bottom)` query, with a regular CSS `transition` handling the animation.

In browsers with no support for `@container scroll-state(scrolled: bottom)`, the header remains in place as you scroll.

### [#](#element-scoped-view-transitions)Element-Scoped View Transitions

Run concurrent and nested view transitions

With `document.startViewTransition()`, the browser runs a view transition on top of the entire document. It is limited to a single transition at a time, freezes interactivity across the whole page while it runs, and puts the `::view-transition` layer on top of everything else. This breaks ancestor `overflow` clipping and causes elements that are part of the view transition to obscure `position: fixed` or top-layer elements like popovers.

Shipped in Chrome 147, element-scoped view transitions let you call `startViewTransition()` directly on any HTML element to scope a same-document transition to that element’s subtree:

```
const list = document.querySelector("ul");

if ('startViewTransition' in Element.prototype) {
  list.startViewTransition(() => shuffleElements(list));
} else {
  shuffleElements(list);
}
```

Because the `::view-transition` pseudo-element tree attaches to the transition root instead of `:root`, everything outside that subtree stays interactive, multiple transitions can run concurrently (or even nested without `view-transition-name` collisions, thanks to automatic `view-transition-scope: all`), and overflow clipping and stacking order are preserved automatically.

Try it in the demo below: open the top-layer popover and click **Reorder List**. The transition stays clipped inside the scrollable `<ul>` and animates cleanly _underneath_ the open popover, while the buttons outside the list remain clickable.

Reorder a scrollable list with an element-scoped view transition while an open top-layer popover stays cleanly above it.

Because calling `element.startViewTransition()` throws in unsupported browsers, always feature-detect with `'startViewTransition' in Element.prototype` and fall back to updating the DOM directly. When a full-page transition is acceptable you can also fall back to calling `document.startViewTransition()`.

Alternatively, use [`view-transitions-mock`](https://chrome.dev/view-transitions-mock/) to polyfill element-scoped view transitions in a non-visual way in browsers with no support.

### [#](#csspseudoelement-objects)CSSPseudoElement objects

JavaScript access to pseudo-elements

Introduced in Chrome 147, the `CSSPseudoElement` interface exposes pseudo-elements to JavaScript as proxy objects via `element.pseudo(type)`. Each instance has a `type` (for example `"::before"`), an ultimate originating `element`, an immediate `parent` (which can be another `CSSPseudoElement` for nested pseudo-elements), a `pseudo()` method for sub-pseudo-elements, and geometry utilities like `getBoxQuads()`.

Alongside it, `UIEvent`, `AnimationEvent`, and `TransitionEvent` gained a read-only `pseudoTarget` property that returns the targeted `CSSPseudoElement` (or `null`), while leaving `event.target` unchanged for backward compatibility:

```
const before = btn.pseudo("::before");

btn.addEventListener("click", (event) => {
  if (event.pseudoTarget?.type === "::after") {
    console.log("Clicked ::after on", event.pseudoTarget.element);
  }
});
```

Chrome 152 expanded `CSSPseudoElement` beyond `::before`, `::after`, and `::marker` to also cover `::backdrop` (making it trivial to detect clicks on a `<dialog>` backdrop), `::scroll-marker`, and view transition pseudo-elements.

In the following demo, click the button label, the yellow star icon (`::before`), or the red `NEW` tag (`::after`) to inspect `event.target`, `event.pseudoTarget`, `parent`, and `element` in real time.

Click the button, its `::before` star icon, or its `::after` tag to inspect `event.pseudoTarget` and `CSSPseudoElement` properties.

Feature-detect support in JavaScript with `'CSSPseudoElement' in window` (and `'pseudoTarget' in UIEvent.prototype` for events). Where interactive pseudo-element targets must work in unsupported browsers, fall back to real DOM child elements instead of generated content.

### [#](#the-named-timeline-range-scroll)The Named Timeline Range “scroll”

Target the full range of the scroll container on which the view progress timeline is defined

View progress timelines (`view()`) already offer named timeline ranges (`cover`, `contain`, `entry`, `exit`, `entry-crossing`, and `exit-crossing`) that let you bind animations to phases where a subject element is visible inside its scrollport. However, none of those ranges let you reference positions _outside_ the subject’s visibility window, such as the very start or end of the scroll container.

Shipped in Chrome 147, the new `scroll` named timeline range fills that gap by targeting the full range of the scroll container underlying a view progress timeline: `scroll 0%` is the startmost scroll position and `scroll 100%` is the endmost scroll position.

This removes the need for JavaScript offset calculations or magic-number workarounds like `cover 10000%` across both Scroll-Driven Animations (`animation-range` and keyframe selectors) and [Scroll-Triggered Animations](#scroll-triggered-animations) (`timeline-trigger`):

```
/* Track progress before, during, and after a section is in view */
.indicator-before { animation-range: scroll 0% entry 0%; }
.indicator-in     { animation-range: entry 0% exit 100%; }
.indicator-after  { animation-range: exit 100% scroll 100%; }

/* One-sided Scroll-Triggered Animation: stays active to the end of the scroller */
.card {
  timeline-trigger: --reveal view() entry 50% scroll 100%;
  animation: slide-in 0.3s ease-out both;
  animation-trigger: --reveal play-forwards play-backwards;
}
```

In the one-sided trigger above, `.card` animates in once it crosses `entry 50%` and remains active all the way to `scroll 100%`, so scrolling past the top of the viewport never reverses it.

Because browsers that don’t recognize `scroll` as a `<timeline-range-name>` will ignore the declaration, pair it with a preceding fallback range or gate it with `@supports (animation-range: scroll 0% scroll 100%)` when an effect depends on it.

### [#](#css-scroll-axis-lock)CSS scroll-axis-lock

Control whether the browser should lock a scrolling gesture to a single axis or not

When you scroll a two-dimensional scroll container with a touchscreen or trackpad, browsers typically apply an axis-locking heuristic called “railing”: If a gesture starts _mostly_ along one axis, the browser locks scrolling to that axis and ignores perpendicular movement to prevent accidental drift while reading.

That heuristic gets in the way on 2D panning surfaces like interactive maps, zoomed images, infinite canvases, or 2D scroll-snap grids. On these surfaces, users want to pan diagonally or curve smoothly mid-gesture. Shipped in Chrome 153, the `scroll-axis-lock` property lets you opt a scroll container out of axis locking:

-   `auto` _(default)_: Allows the browser to apply its platform-dependent axis-locking heuristic.
-   `none`: Disables axis locking so the scroll container follows raw 2D gesture deltas immediately while preserving native compositor scrolling, momentum physics, and scrollbars.

Apply `scroll-axis-lock: none` directly on the scroll container, and optionally pair it with `overscroll-behavior: contain` (or `none`) so panning to an edge doesn’t chain to the page or trigger swipe navigation:

```
.canvas-viewport {
  overflow: auto;
  overscroll-behavior: contain;
  scroll-axis-lock: none;
}
```

Try scrolling diagonally or in circles on the grid below using a trackpad or touchscreen, toggling between `auto` and `none`. The live status badge and SVG trace compare your **Raw Input** (dashed red line) against the **Actual Scroll** (solid blue line) so you can see where axis locking kicks in, and also that the locking disappears once `none` is active.

Toggle `scroll-axis-lock` between `auto` and `none` on a 2D panning grid and compare raw input against actual scroll.

In most cases `scroll-axis-lock: none` works cleanly as a progressive enhancement and unsupported browsers keep native 2D scrolling with default railing.

### [#](#scroll-marker-group-modes)scroll-marker-group modes

Should scroll markers behave like links or tabs?

CSS Carousels let you generate `::scroll-marker` navigation dots or tabs straight from a scroll container using `scroll-marker-group`. Until now, those markers only used one interaction model, forcing tab-style carousels and anchor-link lists into the same accessibility and keyboard behavior.

Shipped in Chrome 154, `scroll-marker-group` adds an explicit mode keyword alongside placement (values like `before` or `after`) so you can pick the semantics that fit your component:

-   `links` _(default)_: Mimics a `<nav>` with anchor links (`navigation` and `link` roles). Every marker is its own `Tab` stop, slides keep their natural roles, and activating a marker moves the sequential focus starting point to the target slide.
-   `tabs`: Replicates the WAI-ARIA Tabs pattern (`tablist`, `tab`, and `tabpanel` roles). Only the active marker is a `Tab` stop while arrow keys move between markers (similar to [`focusgroup`](#focusgroup)), pressing `Tab` moves straight into the active slide, and inactive slides are automatically hidden from the accessibility tree and made non-focusable.

```
.carousel {
  scroll-marker-group: before; /* Fallback for browsers without mode support */
  scroll-marker-group: before tabs;
}
```

In the demo below, toggle **Scroll Markers Placement** (`before` or `after`) and **Scroll Markers Mode** (`links` or `tabs`), then navigate the 3-slide carousel using `Tab` and the arrow keys. Watch the on-screen keystroke indicator and notice how `tabs` mode turns the markers into a single roving tab stop and skips the buttons on inactive slides. Alternatively, inspect the markers in DevTools to see their accessibility roles switch between `link` and `tab`.

Switch a CSS carousel’s `scroll-marker-group` between `links` and `tabs` mode to compare focus order and keyboard behavior.

Because earlier browsers that shipped `scroll-marker-group` (Chromium 135–153) don’t recognize the `links` or `tabs` keyword, writing only `scroll-marker-group: before tabs;` causes them to discard the entire declaration and render no markers at all. Always keep a placement-only fallback declaration right above it (as in the snippet), or gate mode-specific styles with `@supports (scroll-marker-group: before tabs)`.

### [#](#css-navigation-source)CSS :navigation-source

Select the element that initiated the navigation

Cross-document View Transitions often need to morph a single clicked item from an overview grid into a detail page. Previously, that meant either assigning unique `view-transition-name`s to every item on the page (which scales poorly) or wiring up JavaScript click or `pageswap` handlers to tag the clicked element right before navigation.

Shipped in Chrome 156 as part of CSS Navigation Matching, the `:navigation-source` pseudo-class solves this declaratively. It matches the element that initiated the current navigation such as a clicked `<a>`, `<area>`, `<button>`, or submitted `<form>`. The selector is the CSS counterpart to `NavigateEvent.sourceElement` and stays matched for the duration of the navigation. You can use it to assign transition names only to the element the user activated, or to style an in-flight link or submit button:

```
@view-transition {
  navigation: auto;
}

:navigation-source img {
  view-transition-name: handy-avatar;
}

:navigation-source .handy-name {
  view-transition-name: handy-name;
}
```

Click any card in the Handy gallery below to navigate to its detail page. `:navigation-source` applies `view-transition-name` exclusively to the clicked card’s illustration and heading during the outgoing navigation so they morph smoothly into the detail view, with no per-card transition names or click listeners required. Returning back to the grid still uses a small `pagereveal` helper, since `:navigation-source` only matches on the document where the navigation began.

Click any Handy card to trigger a cross-document View Transition powered declaratively by `:navigation-source`.

`:navigation-source` works cleanly as a progressive enhancement and browsers without support ignore the rule and cross-document View Transitions fall back to the default cross-fade. If you also want shared-element morphs in older browsers, check `@supports selector(:navigation-source)` (or `CSS.supports("selector(:navigation-source)")` in JavaScript) and attach a `pageswap` fallback only when unsupported.

### [#](#media-element-state-pseudo-classes)Media element state pseudo-classes

Match `<audio>` and `<video>` elements based on their playback state

Styling an `<audio>` or `<video>` player based on what it’s currently doing—playing, paused, muted, or buffering—has long meant wiring up JavaScript event listeners for `play`, `pause`, `waiting`, `seeking`, and `volumechange` just to toggle CSS classes.

The Selectors Level 4 media element state pseudo-classes shipped in Chrome 158 as part of Interop 2026, joining Safari and Firefox. These pseudo-classes expose those live states directly in CSS:

-   **Playback**: `:playing`, `:paused`, and `:seeking`
-   **Loading**: `:buffering` and `:stalled` (elements in either state still match `:playing`)
-   **Sound**: `:muted` and `:volume-locked` (when volume is locked by the user or OS)

Paired with `:has()`, they also let you style surrounding player chrome (such as overlays, badges, or custom controls) without touching JavaScript:

```
video:playing {
  border-color: var(--green);
}

video:paused {
  border-color: var(--yellow);
}

.video-frame:has(video:muted)::after {
  content: "MUTED";
}
```

Use the native controls or the quick action buttons (**Play / Pause**, **Toggle Mute**, **Seek +2s**) in the demo below, or scrub the timeline and throttle the network in DevTools. The video’s colored border, the corner `MUTED` badge, and the highlighted state pills beneath the player all update live using pure CSS, combining the seven media pseudo-classes with `:has()`.

Play, pause, mute, or seek the video to watch its border, muted badge, and state pills update purely with media pseudo-classes.

For decorative cues, these pseudo-classes enhance cleanly on their own. When critical custom-player UI depends on reflecting playback or mute state, feature-detect with `@supports selector(:playing)` and fall back to media event listeners in older browsers.

### [#](#single-axis-scroll-containers)Single-axis scroll containers

Allows scroll containers to be a scroller for only a single axis (and fix `position: sticky` along the way)

Historically in CSS, scroll containers were always two-dimensional. Setting `overflow-x: auto` forced a default `overflow-y: visible` to compute to `auto`. Even writing `overflow: scroll clip` also resulted in a two-dimensional scroller as that declaration computed to `scroll hidden`. This quiet conversion broke classic layout patterns such as a table with a sticky first row and sticky first column as the nearest ancestor scroller would become the sticky container for _both_ axes.

As of Chrome 156, this automatic conversion no longer happens, allowing a scroller to be a scroll container for only a single axis. This change unlocks the sticky table headers/column pattern, as `position: sticky` can now independently resolve which scroll container to use for the horizontal and vertical axes. This change [also affects other behaviors, detailed here](https://developer.chrome.com/blog/single-axis-scroll-containers-ready-for-testing#affected-behaviors).

In the case of the sticky table, the first column can stick to the `.table-wrapper` while the first row can stick to the page viewport.

```
.table-wrapper {
  overflow: scroll clip; /* Scrollable horizontally, clipped vertically */
}

thead {
  position: sticky;
  top: 0; /* Sticks to the page viewport */
}

:is(td, th):first-child {
  position: sticky;
  left: 0; /* Sticks to .table-wrapper */
}
```

Scroll the conference schedule horizontally and vertically to see independent per-axis `position: sticky` powered by `overflow: scroll clip`.

Watch out when feature-detecting: `@supports (overflow: scroll clip)` only checks syntax parsing and does not work here. Instead, use the new [`named-feature()`](#better-feature-detection-with-at-rule-and-named-feature) syntax: `@supports named-feature(single-axis-scroll-container)`. This allows unsupported browsers to fall back cleanly, such as capping the wrapper’s `max-block-size` so both axes stick inside it.

### [#](#css-anchor-positioning-with-transforms)CSS Anchor Positioning with transforms

Retaining the logical connection between elements, including transformed elements

Originally, CSS Anchor Positioning resolved against an anchor element’s untransformed layout box. If an anchor or one of its ancestors had a CSS transform applied (`transform`, `translate`, `scale`, or `rotate`), any positioned element tethered to it would remain anchored to the element’s original, pre-transform position.

As of Chrome 144, CSS Anchor Positioning is transform-aware. When an anchor-positioned element is tethered to a transformed anchor, `position-area`, `anchor()`, and `anchor-size()` resolve against the bounding box of the transformed anchor on screen.

This makes it seamless to keep tooltips, popovers, and other tethered UI elements visually connected to their anchors even as those anchors scale on hover, rotate, or move around the page with CSS transforms.

Comparison of untransformed vs. transform-aware anchor positioning.

You can [feature-detect this changed behavior in CSS](#better-feature-detection-with-at-rule-and-named-feature) using `@supports named-feature(anchor-position-follows-transforms)`.

### [#](#column-wrapping-for-multicol)Column Wrapping for Multicol

Wrap columns onto a new row in the block direction

In CSS Multi-column Layout Level 1, constraining a multicol container’s height caused excess content to spill into overflow columns in the inline direction, forcing awkward horizontal scrolling. Leaving the height unconstrained avoided horizontal scrollbars, but produced tall columns that made readers scroll down and back up just to continue reading.

Shipped in Chrome 145 from Multi-column Layout Level 2, `column-height` and `column-wrap` unlock two-dimensional multicol flows by letting overflow columns wrap onto new rows in the block direction:

-   `column-height`: Sets an explicit block size for each row of columns (`auto` or a `<length>`), independent of the container’s own height.
-   `column-wrap`: Controls where overflow columns go. A value of `wrap` starts a new row in the block direction separated by `row-gap`, while `nowrap` keeps the traditional inline overflow. Its default value, `auto`, automatically resolves to `wrap` whenever `column-height` is set to a length (and `nowrap` otherwise).

```
html {
  scroll-snap-type: y mandatory;
}

.pages {
  column-width: 14rem;
  column-height: 95dvh;
  column-wrap: wrap;
  column-fill: auto;
  column-gap: 1.75rem;
  row-gap: 5dvh;
  padding-block: 2.5dvh;
}

.pages::column {
  scroll-snap-align: center;
  scroll-snap-stop: always;
}
```

Here, combining `column-height: 95dvh` with a `5dvh` `row-gap` (and `2.5dvh` of block padding) gives each row of columns and its surrounding spacing an exact `100dvh` stride. Snapping on `::column` turns a single continuous article into viewport-sized vertical pages with zero JavaScript. Using `row-gap` or `row-rule` from [CSS Gap Decorations](#css-gap-decorations), row breaks are visually distinct so readers can clearly tell where one "page" ends and the next begins.

Scroll vertically inside the framed article to snap page by page through wrapped `95dvh` multi-column rows with a `5dvh` `row-gap`.

In unsupported browsers, `column-height` and `column-wrap` are safely ignored, so relying on `column-height` falls back naturally to a standard, vertically scrolling single-row multicol layout without horizontal overflow. If you want to adjust layout or gap spacing only when column wrapping is supported, gate those rules with `@supports (column-wrap: wrap)`.

### [#](#meta-name-text-scale)<meta name="text-scale">

Respect the user’s operating system font-size preference on the web

[Recent data](https://appt.org/en/stats/font-size) shows that over 30% of users on both Android and iOS have adjusted their default font size in the operating system’s accessibility settings. However, mobile browsers have historically ignored these system-level text scaling settings on the web to prevent older, fixed-pixel layouts from breaking.

With the `<meta name="text-scale">` tag (available from Chrome 146), you can opt your site in to respecting the user’s preferred font size—much like `<meta name="viewport">` opts a page in to mobile viewport sizing:

```
<meta name="text-scale" content="scale">
```

Setting `content="scale"` tells the browser that your site can handle scaled text sizes (and disables legacy mobile text-autosizing heuristics). When applied, the initial `font-size` on the root `<html>` element is determined by the operating system’s text scale setting, so you shouldn’t override `:root` with a fixed pixel `font-size`. Any lengths using font-relative units like `rem` and `em` (including inside `@media` queries) then automatically compute from that scaled base font size.

```
:root {
  /* No font-size set here! */
}

h1 {
  font-size: 1.85rem;
}
```

To test how your site responds while building, open the **Rendering** tab in Chrome DevTools and use the **Emulate OS text scale** dropdown to emulate different preferred font-size scales.

Your browser does not support video.

A screen recording of Chrome DevTools changing the emulated text-scale in the Rendering tab using the “Emulate OS text scale” control in the rendering drawer. In response, the website’s text adjusts itself.

### [#](#css-border-shape)CSS border-shape

Redefine the shape of an element’s border

Creating non-rectangular elements (like speech bubbles, chevrons, scalloped cards, or starbursts) has historically required `clip-path` or `mask`. However, those properties merely mask the element, slicing right through any `border` or `box-shadow` you’ve set. And while `corner-shape` lets you customize the corners of a box, it is still limited to a four-cornered rectangle.

The `border-shape` property solves this by redefining the actual geometry of the element’s border instead of just masking it. Because the element’s border path itself changes, it plays nicely with your declared border properties including `border-width`, `border-color`, and `border-style` values like `solid`, `dashed`, `dotted`, or `double`. Even `background`, `outline`, and `box-shadow` automatically follow the new contour, and `overflow: hidden` clips inner content to match.

`border-shape` accepts any `<basic-shape>` function (`circle()`, `ellipse()`, `inset()`, `polygon()`, `path()`, and especially `shape()`). When passed a single shape, the browser strokes the border centered along that shape’s path using the element’s `border-width`, `border-style`, and `border-color`:

```
.chevron {
  border: 3px dashed rebeccapurple;
  border-shape: shape(
    from top left,
    hline to calc(100% - 1.5rem),
    line to right center,
    line to calc(100% - 1.5rem) bottom,
    hline to left,
    close
  );
}
```

Chevron navigation styled with CSS border-shape.

Alternatively, you can pass two shapes to `border-shape` to define explicit outer and inner border boundaries (defaulting to `border-box` and `padding-box`). Instead of stroking a single path, the browser fills the region between the two shapes making it possible to create variable-width borders or inner cutouts:

```
.heart {
  aspect-ratio: 1;
  border-shape: circle() shape(from 50% 100%,line to 90% 59%,arc to 50% 18% of 1%,arc to 10% 59% of 1%, close);
  border: 20px solid #f71c2d;
}
```

Inner cutouts created by passing two shapes to CSS border-shape. Adapted from [a demo](https://codepen.io/t_afif/pen/LEbezMj) by by [Temani Afif](https://css-articles.com/)

You can detect support for `border-shape` with `@supports (border-shape: circle())`.

### [#](#css-contrast-color)CSS contrast-color

Automatically pick the most readable contrasting color for any background

Shipped in Chrome 147 as part of Interop 2026, `contrast-color()` is now Baseline Newly Available across all modern browsers. This CSS function takes a `<color>` value (typically a background color) and returns either `black` or `white`, depending on which has the higher contrast against the input color based on the WCAG 2 algorithm.

```
.button {
  background-color: var(--brand-color);
  color: contrast-color(var(--brand-color));
}
```

Instead of manually maintaining paired foreground and background variables for every theme, hover state, or user-customizable surface, you can manage a single background color variable and let the browser automatically pick the contrasting text color.

Automatically picking contrasting text colors with CSS contrast-color().

`contrast-color()` is currently limited to the WCAG 2 contrast algorithm (so take care with mid-tone backgrounds where perceptual contrast can differ) and only outputs `black` or `white`. However, you can [combine `contrast-color()` with `color-mix()` or style queries](https://una.im/advanced-contrast-color) to tint the result or switch between custom light and dark color palettes.

### [#](#css-gap-decorations)CSS Gap Decorations

Style the gaps between items in Grid, Flexbox, and multi-column layouts

Drawing visual dividers between items in Grid and Flexbox layouts has historically required workarounds with item borders, pseudo-elements, or background tricks which are approaches that depend on DOM structure and easily break when items wrap or span tracks. While `column-rule` existed for multi-column layouts, Grid and Flexbox lacked an equivalent.

With CSS Gap Decorations (available in Chrome 149), `column-rule` now works in Grid and Flexbox containers alongside a new `row-rule` property for horizontal gaps as well as a `rule` shorthand to set both axes at once. Gap decorations are purely visual and have no impact on layout or spacing.

Beyond standard width, style, and color values, gap decorations support `repeat()` syntax to vary styles across gaps, along with properties to control how lines behave at intersections (`rule-break`), how far they inset from edges or junctions (`rule-inset`), which axis paints on top (`rule-overlap`), and whether rules appear next to empty cells (`rule-visibility-items`):

```
.calendar {
  display: grid;
  gap: 1rem;
  column-rule: 1px solid #ccc;
  row-rule: repeat(auto, 2px solid #999, 1px dashed #ccc);
  rule-break: intersection;
  rule-inset: 4px;
}
```

To explore how all of these properties work across Grid, Flexbox, and multi-column layouts, check out the following demo, adapted from the [CSS Gap Decorations interactive playground](https://microsoftedge.github.io/Demos/css-gap-decorations/playground.html):

Gap Decorations Demo

### [#](#css-text-fit-property)CSS text-fit property

Dynamically scale font-size so lines of text fit the exact width of their container

Fitting lines of text to the exact width of their container has long required manual `font-size` trial and error or JavaScript measurement loops. Available from Chrome 150, the `text-fit` property solves this natively in CSS by dynamically scaling the used `font-size` so lines of text seamlessly align with both the start and end edges of their container achieving a visually balanced, “justified” appearance through size scaling rather than stretching word spacing.

To enable text-fitting, set `text-fit` to one of these two values:

-   **`grow`:** Enlarges lines that are narrower than the container.
-   **`shrink`:** Scales down overflowing text.

These can be optionally paired with a line-scaling mode and a `<percentage>` limit:

-   **`consistent` (default):** Scales all lines in the container uniformly using a single scaling factor based on the widest line.
-   **`per-line`:** Scales each line independently to fill the container width, leaving the last line (and lines ending in a forced break) unscaled.
-   **`per-line-all`:** Scales every line independently (including the last line) so every line spans edge-to-edge.
-   **`<percentage>`:** Caps the maximum scale when growing (for example, `150%`) or sets a minimum scale floor when shrinking (for example, `60%`) to keep text legible.

```
/* Scale up lines to fill the container width */
h1 {
  text-fit: grow;
}

/* Scale every line independently, up to 200% of the base font-size */
.poster-headline {
  text-fit: grow per-line-all 200%;
}

/* Shrink overflowing words down to at most 60% of the base font-size */
.card-title {
  text-fit: shrink 60%;
}
```

Try out the various combinations in the playground.

CSS text-fit Playground.

In browsers with no support for `text-fit: grow` you can use [a workaround built on top of container queries](https://kizu.dev/fit-to-width/).

### [#](#css-flex-wrap-balance)CSS flex-wrap: balance

Evenly distribute wrapped flex items across lines to prevent awkward orphans

Available from Chrome 150, `flex-wrap: balance` allows you to distribute content between flex-lines so that it appears more balanced. This is similar to `text-wrap: balance` for text. It determines the minimum number of lines required to fit the items and redistributes them across those lines so that the line lengths are as even as possible.

```
.tags {
  display: flex;
  flex-wrap: wrap; /* Fallback for browsers without balance support */
  flex-wrap: balance;
  gap: 0.5rem;
}
```

`balance` can be used on its own (`flex-wrap: balance`) or combined with `wrap` or `wrap-reverse` (`flex-wrap: wrap-reverse balance`) to control the cross-axis stacking direction. For layouts where you want to enforce a minimum number of lines (such as a `column` flexbox where the block-size isn’t constrained ahead of time), you can pair it with the companion `flex-line-count` property.

In browsers with no support, you can fall back to `flex-wrap: wrap`.

CSS flex-wrap: balance Playground.

### [#](#color-alpha-function)Color alpha() function

Adjust the transparency of any origin color without rewriting its color channels

Creating a semi-transparent version of a color used to mean either storing raw channel values in variables, reaching for `color-mix()`, or using relative color syntax like `oklch(from var(--color) l c h / 0.5)`. While relative color syntax works, it forces you to repeat every color channel keyword (`l c h`, `r g b`) and converts the color into that function’s color space even when all you want is “the same color, different opacity.”

Available from Chrome 152, the CSS Color 5 `alpha()` function provides a dedicated shorthand for relative alpha colors. It takes an origin color (`from <color>`) and returns that exact same color, in its original color space and with its color components untouched, while only modifying the alpha channel.

Inside the alpha function, you can pass a fixed `<number>` (`0` to `1`) or `<percentage>` (`0%` to `100%`), or use the `alpha` keyword inside `calc()` to scale the origin color’s existing transparency.

```
:root {
  --brand: hotpink;
}

.card {
  /* Set alpha to a fixed value (number or percentage) */
  background-color: alpha(from var(--brand) / 50%);

  /* Or adjust alpha relative to the origin color’s existing alpha */
  border-color: alpha(from var(--brand) / calc(alpha * 0.25));
}
```

Pick any origin color and adjust the tint opacity to auto-generate tints and an opacity ramp with CSS `alpha()`.

### [#](#responsively-sized-iframes)Responsively-sized iframes

Seamlessly embed third-party comment widgets, varying-height social media embeds, or any other type of embed that uses an `<iframe>`

By default, an `<iframe>` has its own fixed-size viewport and does not size itself to the natural dimensions of its embedded document, often resulting in unwanted nested scrollbars. Previously, working around this required measuring the embedded content in JavaScript, sending its dimensions to the parent page with `postMessage()`, and manually updating the `<iframe>` size. With responsively-sized iframes, the browser handles this natively through a two-way opt-in between the embedding and embedded documents.

In the embedding document, use the `frame-sizing` CSS property on the `<iframe>` to specify which dimension should match the embedded content (`content-height`, `content-width`, or their logical equivalents `content-block-size` and `content-inline-size`):

```
iframe.embed {
  width: 100%;
  frame-sizing: content-height;
}
```

For security and privacy reasons, the embedded document must explicitly opt in to sharing its layout size by including a `<meta name="responsive-embedded-sizing">` tag in its `<head>` at load time. For cross-origin embeds, use `allow-origins` to control which parent origins are allowed to size the frame:

```
<meta name="responsive-embedded-sizing" content="allow-origins=https://publisher.example">
```

To prevent infinite layout loops, the browser only sizes the `<iframe>` once when the embedded document loads. If the embedded content changes size later (for example, when loading additional comments or expanding a panel), the embedded document can trigger a recalculation by calling `window.requestResize()`.

Responsive iframes demo

### [#](#css-margin-trim)CSS margin-trim

Trim child margins where they adjoin a container’s edges

Inside containers like cards or articles, you usually want margins _between_ child elements, but not before the first child or after the last child where they add unwanted extra space against the container’s padding. Rather than reaching for fragile `:first-child` and `:last-child` overrides, you can now tell the container itself to trim those outer margins with `margin-trim`.

Available from Chrome 155 on block and multi-column containers, `margin-trim` accepts `block-start`, `block-end`, or `block` (both edges) to discard any adjoining child—or collapsed descendant—margins at the container’s edges:

```
.container {
  padding: 1.5rem;
  margin-trim: block;
}
```

Toggle `margin-trim` between `none`, `block-start`, `block-end`, and `block` to see how outer child margins are trimmed while sibling margins stay intact.

### [#](#better-feature-detection-with-at-rule-and-named-feature)Better feature detection with at-rule() and named-feature()

Feature detect support for specific at-rules (such as @function) or features that are otherwise “undetectable”

With `@supports` in CSS, you can feature-detect support for declarations (`property: value`), selectors (`selector(...)`), and font technologies (`font-tech(...)` and `font-format(...)`).

However, not everything in CSS could be detected this way. Two new functions from CSS Conditional Rules Level 5 plug those gaps:

#### `at-rule()`

Tests whether the browser recognizes a specific at-rule by its name, which is something that previously required JavaScript:

```
@supports at-rule(@function) {
  /* @function is supported */
}
```

#### `named-feature()`

Queries a predefined list of named features to detect behavioral changes or feature combinations that don’t introduce new syntax and are otherwise “undetectable” by parsing alone.

For example, you can check support for [Single-axis Scroll Containers](#single-axis-scroll-containers) with the `single-axis-scroll-container` keyword, or for [CSS anchor positioning with transforms](#css-anchor-positioning-with-transforms) using `anchor-position-follows-transforms`:

```
@supports named-feature(single-axis-scroll-container) {
  /* Single-axis scroll containers are supported */
}
```

Live `@supports at-rule()` and `named-feature()` checks for your current browser.

### [#](#css-light-dark-with-image-values)CSS light-dark() with image values

An upgrade for light-dark()

Originally limited to `<color>` values, `light-dark()` now accepts any two CSS `<image>` values (including `url()` assets and CSS gradients).

Instead of splitting light and dark imagery across `@media (prefers-color-scheme: dark)` blocks, you can declare both variants inline and respond automatically to the element’s local `color-scheme`.

For example, the demo below swaps both the CSS Wrapped 2026 banner artwork and a background gradient with a single declaration each:

```
.preview-stage {
  color-scheme: light dark;
}

.hero-artwork {
  background-image: light-dark(
    url("./images/social-light.jpg"),
    url("./images/social-dark.jpg")
  );
}

.gradient-banner {
  background-image: light-dark(
    linear-gradient(120deg, #9dd5ff, #90e1a5, #fde293),
    linear-gradient(120deg, #102a54, #143d23, #4d3800)
  );
}
```

Both arguments must share the same type: two `<color>`s or two `<image>`s (you cannot mix them). You can feature-detect image support with `@supports (background-image: light-dark(linear-gradient(red), linear-gradient(red)))`.

Switch the local `color-scheme` between `light dark`, `light`, and `dark` to swap both `url()` and `linear-gradient()` images via `light-dark()`.

### [#](#animationevent-animation)AnimationEvent.animation

An attribute on AnimationEvent and TransitionEvent that returns the associated Animation object that triggered the event

When listening to `AnimationEvent` (`animationstart`, `animationiteration`, `animationend`, `animationcancel`) or `TransitionEvent` (`transitionrun`, `transitionstart`, `transitionend`, `transitioncancel`), `event.target` only gives you the originating DOM element. Finding the specific animation used to require filtering `event.target.getAnimations()` by name—which breaks down for duplicate animation names, Web Animations API animations, or animations running on pseudo-elements.

Now Baseline Newly Available, the read-only `event.animation` property on both `AnimationEvent` and `TransitionEvent` gives you direct access to the exact `CSSAnimation`, `CSSTransition`, or `Animation` instance that triggered the event:

```
box.addEventListener("animationstart", (event) => {
  const { animation } = event;
  console.log(animation.animationName, animation.playState, animation.effect?.pseudoElement);

  // Control the Animation instance directly (e.g. pause/resume the spin)
  if (animation.animationName === "spin") {
    spinAnimation = animation;
  }
});
```

In the demo below, press **Start spin**, hover the box to trigger CSS transitions, or click it to fire an `::after` `ripple` animation. The live log inspects `event.animation` directly, including `effect.pseudoElement` for the `::after` ripple.

Live `event.animation` inspector across a `CSSAnimation` (`spin`), hover `CSSTransition`s, and a `::after` pseudo-element ripple.

Feature detection can be done by checking for `'animation'` on either `AnimationEvent.prototype` or `TransitionEvent.prototype`:

```
if ('animation' in AnimationEvent.prototype) { /* … */ };
if ('animation' in TransitionEvent.prototype) { /* … */ };
```

### [#](#the-opaquerange-interface)The OpaqueRange interface

Add custom highlights to `<input>` and `<textarea>` elements

Standard DOM `Range` and `StaticRange` objects cannot reference text inside `<input>` or `<textarea>` values. Until now, highlighting substrings or anchoring an autocomplete menu to the caret inside native text controls required fragile hidden “mirror `<div>`” hacks or swapping in `contenteditable`.

Shipped in Chromium 152, `OpaqueRange` gives text `<input>` and `<textarea>` elements first-class range support via `createValueRange(start, end)` without exposing their internal DOM. You can pass an `OpaqueRange` to the CSS Custom Highlight API to style tokens directly in CSS. Alternatively, you can call `range.getBoundingClientRect()` to anchor a popover right beneath the active token:

```
const range = input.createValueRange(start, end);
CSS.highlights.set("category", new Highlight(range));

// Anchor an autocomplete popover to the exact token coordinates
const rect = range.getBoundingClientRect();
```

```
::highlight(category) {
  background-color: light-dark(#e3c8ff, #4b2170);
  color: light-dark(#3d1466, #edd8ff);
}
```

The following demo embeds [`<rich-input>`](https://rich-input.netlify.app/), which uses `OpaqueRange` to highlight structured search filters (`author:`, `category:`, `year:`, `topic:`), flag invalid values with `::highlight(rich-input-invalid)`, and position its autocomplete popover. Because it is a regular text `<input>` under the hood, native selection, undo/redo, and form behavior remains intact.

`<rich-input>` search-filter component powered by `OpaqueRange` and the CSS Custom Highlight API.

You can feature-detect for `OpaqueRange` with `'createValueRange' in HTMLInputElement.prototype` and fall back to a `contenteditable` adapter like `<rich-input>` does in other browsers with no support.

### [#](#css-random)CSS random()

Random values, global or keyed to a specific element or property

CSS `random()` generates a random value between a minimum and maximum, with an optional step. It supports any numeric type (`<length>`, `<angle>`, `<time>`, `<percentage>`, `<number>`, and more), bringing playful variation and generative layouts directly to CSS without JavaScript.

Pass an optional `<random-key>` as the first argument to control how the random base value is shared across elements and properties, as shown on the four `.box` tiles in the demo below:

```
.box {
  inline-size: random(<random-key>, 5rem, 9.5rem);
  block-size: random(<random-key>, 5rem, 9.5rem);
  rotate: random(<random-key>, -7deg, 7deg);
}
```

-   **`auto` / omitted (maximum random)**  
    Each property gets a different value, and it differs per element too, giving you **different** random **rectangles**.
-   **`--box` (shared by name)**  
    All properties share the same base value across every element, giving you **identical** random **squares**.
-   **`element-scoped` (scoped per element)**  
    Properties share the same base value on a given element, but each element gets its own, giving you **different** random **squares**.
-   **`property-scoped` (scoped per property)**  
    Each property gets a different value, shared across every element, giving you **identical** random **rectangles**.

You can also use `property-index-scoped` for distinct calls within a single declaration, combine a `<dashed-ident>` with a scope keyword, or pass `fixed <number>` (`0`–`1`) for a deterministic seed.

Interactive CSS `random()` Caching Keys playground. Switch `<random-key>` to see how values are shared across four `.box` tiles.

### [#](#the-revert-rule-keyword)The revert-rule keyword

Roll back the cascade to the previous rule

Now Baseline Newly Available across modern browsers, `revert-rule` is a CSS-wide keyword that rolls back a property as if the current style rule had never matched. The cascade then resolves the value from whichever earlier declaration wins next; even another rule inside the same cascade layer.

It completes the list of cascade rollback keywords:

-   `revert` rolls back the entire style origin.
-   `revert-layer` rolls back the entire current `@layer` to the previous cascade layer.
-   `revert-rule` rolls back only the current style rule (or inline `style` attribute), keeping other rules in the same layer intact.

```
p {
  color: blue;
  font-weight: bold;
}

p.special {
  color: revert-rule; /* Falls back to blue from the p rule */
  border: 1px solid currentColor;
}
```

The `revert-rule` keyword works on any CSS property and can even be chained across multiple rules until the cascade finds a concrete value. Inside CSS animations, `revert-rule` behaves like `revert-layer`.

### [#](#out-of-order-streaming)Out-of-order Streaming

Use <template for> to patch HTML without JavaScript!

HTML gained a native patching function this year allowing out-of-order streaming rather than having to stick to the rigid top-to-bottom nature of HTML or turn to JavaScript.

It works by using processing instruction placeholders with either a lone marker `<?marker name="my-marker">`, or a set of start and end markers (`<?start name="my-marker">` and `<?end>`) with placeholder content in between. Then you replace those temporary markers by including a `<template for="my-marker">` element later in the HTML.

```
<h1>My article</h1>

<p>As you can see from this dynamic widget:</p>
<?start name="my-widget">Loading…<?end>

…

<template for="my-widget">
  <div>
    <!-- Whatever other HTML you want to include -->
  </div>
</template>
```

The browser will automatically move the contents of the `<template for>` to the appropriate named marker, replacing the marker and removing the `<template>`. For the above example this becomes the following in the DOM after the browser has processed the `<template for>`:

```
<h1>My article</h1>

<p>As you can see from this dynamic widget:</p>
  <div>
    <!–- Whatever other HTML you want to include -–>
  </div>
```

This opens the door to all sorts of new opportunities, including:

-   Delivering HTML earlier, without having to wait for slower, dynamic content that may take a while to generate on the server, and then patching that in later on in the HTML.
-   Streaming critical HTML needed for the first render first and patching off-screen content later. Such as navigation mega menus that can be hundreds of kilobytes of HTML, most of which is not needed initially but often is delivered before the real content as technically it’s at the top of the page.
-   Having native island architecture primitives that frameworks can build on, rather than having to reinvent themselves.

The following demo shows how a photo album skeleton can be delivered quickly, even if the images themselves require more processing to look up in a database:

Your browser does not support video.

A screen recording of a demo album site with Chrome DevTools open where we can see template elements being streamed late into the document in the network tab and being automatically placed into earlier parts of the DOM replacing processing instructions.

Of course all of this was possible before with JavaScript, but having this as part of HTML reduces dependencies and overhead as well as allowing patched content to _stream_ in as it’s downloading, rather than having to wait for JavaScript to run, the resources to be fetched and downloaded, before finally being added to the page.

For non-supporting browsers, a [polyfill for `<template for>`](https://github.com/GoogleChromeLabs/template-for-polyfill) is available and published as the [`template-for-polyfill` npm package](https://www.npmjs.com/package/template-for-polyfill).

### [#](#renewed-html-insertion-streaming-methods)Renewed HTML insertion & streaming methods

Dynamically inject HTML into the page with sanitization, script and streaming support

This year, we standardized a number of HTML insertion and streaming methods to make it easier for developers to insert content into your web pages. We’ve had a number of JavaScript APIs to set `innerHTML`, or `createContextualFragment`, or `insertAdjacentHTML` for some time now, but they all work in a slightly different way. The older methods also don’t work with the [HTML Sanitizer API](https://developer.mozilla.org/docs/Web/API/HTML_Sanitizer_API) to allow HTML to be inserted safely—a must in this day and age where untrusted user input can lead to security issues!

This year we expanded `setHTML()` and `setHTMLUnsafe()` introduced with the Sanitizer API to allow you to more easily insert HTML as a child of an element, before or after an element, as a first child, or a last child, or even to replace a whole element.

We also introduced streaming methods to allow you to stream HTML into an existing document—just like the original HTML document is streamed in when a document is first loaded. This gives the power of HTML streaming to content loaded after the document load, allowing users to benefit from content as it loads, instead of having to wait until it’s all been downloaded.

There are a lot of variations of these insertion methods—24 new methods in total! Which may seem intimidating, but the following demo shows that they are basically all variants of the same API:

Try out the different HTML insertion and streaming methods

For non-supporting browsers, a [polyfill for the new insertion and streaming APIs](https://github.com/GoogleChromeLabs/html-setters-polyfill) is available and published as the [`html-setters-polyfill` npm package](https://www.npmjs.com/package/html-setters-polyfill).

### [#](#html-in-canvas)HTML-in-Canvas

Draw live DOM subtrees directly into 2D, WebGL, or WebGPU canvas contexts

Building canvas-heavy apps, creative tools, or 3D WebGL/WebGPU scenes with rich text or UI has long forced an awkward trade-off. Drawing UI directly as pixels (like `fillText()`) sacrifices accessibility, text selection, Find-in-Page, autofill, and internationalized text layout; floating HTML overlays on top of the canvas suffers from frame-sync jitter, transform overhead, and the inability to clip or shade DOM elements inside a 3D scene.

Shipped in Chrome 157, the HTML-in-Canvas API bridges that gap by letting you draw live, CSS-styled DOM subtrees straight into 2D, WebGL, or WebGPU canvas contexts while preserving native browser capabilities:

-   **Opt-in markup**: Set `content="drawable"` on `<canvas>` so its descendants participate in layout instead of acting as hidden fallback content, and add the `drawable` attribute to each subtree you want to paint independently.
-   **Reactive painting**: Listen for the canvas `paint` event (`CanvasPaintEvent`), which fires automatically whenever a `drawable` descendant visually changes (listing updates in `event.changedElements`), or call `canvas.requestPaint()` for continuous animations.
-   **Draw & sync geometry**: Paint snapshots into 2D (`ctx.drawElementImage()`), WebGL (`gl.texElementSubImage2D()`), or WebGPU (`queue.drawElementImageToTexture()`). In 2D, `drawElementImage()` keeps hit-testing and accessibility bounds synced automatically; in 3D contexts, call `canvas.updateElementGeometry()` with a `DOMMatrix` so clicks, text selection, screen readers, Find-in-Page, and DevTools stay aligned with the rendered pixels.

```
<canvas width="600" height="400" content="drawable">
  <form id="card" drawable>
    <label for="name">Name:</label>
    <input id="name">
  </form>
</canvas>
```

```
const ctx = canvas.getContext("2d");

canvas.addEventListener("paint", () => {
  ctx.reset();
  ctx.drawElementImage(card, 100, 50);
});

// Size the canvas grid to match the device scale factor.
new ResizeObserver((entries) => {
  canvas.width = entries[0].devicePixelContentBoxSize[0].inlineSize;
  canvas.height = entries[0].devicePixelContentBoxSize[0].blockSize;
}).observe(canvas, { box: 'device-pixel-content-box' });
```

Libraries such as Three.js, Babylon.js, PlayCanvas, and PixiJS are already adding built-in bindings so you don’t have to manage texture uploads and matrices by hand.

Flip through **The Little Book of Handy** below—an 8-page storybook built with `<hic-pageflip>` that uploads live HTML pages as WebGL textures onto a 3D curling mesh using `texElementSubImage2D()` and syncs interactivity with `updateElementGeometry()`. Peel any page corner (or use the arrows and keyboard) to turn spreads: try highlighting text on page 4, or visit the **Hands-On Studio** on page 6 where real DOM buttons switch Handy’s pose and count high-fives right inside the 3D canvas.

Flip through The Little Book of Handy: live, interactive HTML pages rendered onto a 3D WebGL page-curl mesh with HTML-in-Canvas.

Because unsupported browsers treat `<canvas>` children as hidden, feature-detect support (`('content' in HTMLCanvasElement.prototype)`) before enabling canvas rendering. When unsupported, render a standard DOM alternative (just as the demo above falls back to a flat DOM book spread) or use floating HTML overlays.