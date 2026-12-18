---
title: "Release Notes for Safari Technology Preview 259"
source: "https://webkit.org/blog/18688/release-notes-for-safari-technology-preview-259/"
publishedDate: "2026-12-17"
category: "web-standards"
feedName: "WebKit Blog"
---

[Safari Technology Preview](https://webkit.org/blog/6017/introducing-safari-technology-preview/) Release 259 is now [available for download](https://developer.apple.com/safari/resources/) for macOS Golden Gate and macOS Tahoe. If you already have Safari Technology Preview installed, you can update it in System Settings under General → Software Update.

This release includes WebKit changes between: [326864@main…328940@main](https://github.com/WebKit/WebKit/compare/9252a9c68da8c62c0dda3f0c2b09469985d7e466...90f77e042d15b5d4a1bd366b4bc9773556640cef).

### Accessibility

#### Resolved Issues

-   Fixed `<table>` elements to expose `AXTitleUIElement` pointing to their `<caption>`. ([328666@main](https://commits.webkit.org/328666@main)) (187911352)
-   Fixed generated content from the CSS `content` property failing to provide, or duplicating, alt text. ([327031@main](https://commits.webkit.org/327031@main)) (190055306)
-   Fixed an ARIA `tree` containing a role-less `div` or `span` being exposed as a generic group, which prevented its `treeitem` elements from being navigable by assistive technologies. ([326873@main](https://commits.webkit.org/326873@main)) (191606543)
-   Fixed inside and outside list markers being exposed differently to assistive technologies by representing both with the list marker role. ([327205@main](https://commits.webkit.org/327205@main)) (192959210)
-   Fixed VoiceOver reading the filename of an `<img>` with empty `alt` text inside a `<figure>`. ([328720@main](https://commits.webkit.org/328720@main)) (193049170)

### Animations

#### New Features

-   Added support for the `CustomEffect` interface in Safari Technology Preview. ([328862@main](https://commits.webkit.org/328862@main)) (194304792)

#### Resolved Issues

-   Fixed scroll timelines being inactive when a pseudo-element is the scroll container. ([328484@main](https://commits.webkit.org/328484@main)) (190902056)
-   Fixed a running `opacity` transition being cancelled and restarted every frame while an inherited `color` transitions. ([327124@main](https://commits.webkit.org/327124@main)) (192872983)
-   Fixed `updatePlaybackRate(0)` on a running animation resetting its current time to zero instead of holding it. ([327820@main](https://commits.webkit.org/327820@main)) (193638520)
-   Fixed `timeline-scope` to apply to the element that declares it. ([327818@main](https://commits.webkit.org/327818@main)) (193665789)
-   Fixed `updatePlaybackRate(0)` on a finished animation setting its start time to `-Infinity`. ([327920@main](https://commits.webkit.org/327920@main)) (193685722)
-   Fixed `KeyframeEffect.setKeyframes()` committing partially processed keyframes when processing an iterable throws. ([327925@main](https://commits.webkit.org/327925@main)) (193686660)

### CSS

#### New Features

-   Added support for `AccentColor` system color using the element’s `accent-color` value when one is set. ([327413@main](https://commits.webkit.org/327413@main)) (182555280)
-   Added support for indexed `env()`, such as `env(name 0 1, fallback)`. ([327136@main](https://commits.webkit.org/327136@main)) (190544713)
-   Added support for percentage `@page` margins when printing, resolving left and right percentages against the page box width and top and bottom percentages against its height. ([328343@main](https://commits.webkit.org/328343@main)) (191464164)
-   Added support for the `page` property so a change of page name between adjacent blocks starts a new page when printing. ([327281@main](https://commits.webkit.org/327281@main)) (191874651)
-   Added support for `start`, `center`, `end`, and `stretch` self-alignment in the stacking axis of `display: grid-lanes` containers. ([327553@main](https://commits.webkit.org/327553@main)) (192806792)
-   Added support for the CSS `stretch()` and `fit-content()` sizing functions. ([327134@main](https://commits.webkit.org/327134@main)) (192905639)
-   Added support for the `cross-origin()`, `integrity()`, and `referrer-policy()` URL request modifiers on font URLs in `@font-face`. ([327049@main](https://commits.webkit.org/327049@main)) (193036466)
-   Added support for `ua-early-` random caching names in `random()`. ([328008@main](https://commits.webkit.org/328008@main)) (193726897)
-   Added support for wrapping the `attr()` fallback argument in braces. ([327955@main](https://commits.webkit.org/327955@main)) (193737286)
-   Added support for the CSS `d` property. ([328330@main](https://commits.webkit.org/328330@main)) (194003296)

#### Resolved Issues

-   Fixed an issue where changing the `transform` of an element with a composited layer did not update the scrollable overflow of its ancestors, leaving `scrollWidth`, `scrollHeight`, and programmatic scrolling out of date. ([327849@main](https://commits.webkit.org/327849@main)) (11104524)
-   Fixed `position-visibility: anchor-valid` to only check the default anchor. ([327962@main](https://commits.webkit.org/327962@main)) (178191284)
-   Fixed `position-try-order` to sort the base style together with the fallback positions. ([327894@main](https://commits.webkit.org/327894@main)) (181315055)
-   Fixed re-snapping after a scroll snap alignment change to respect `scroll-behavior: smooth`. ([328152@main](https://commits.webkit.org/328152@main)) (181874357)
-   Fixed content revealed by `content-visibility: auto` keeping a stale zero-height layout, which left parts of the page blank. ([327963@main](https://commits.webkit.org/327963@main)) (184631915)
-   Fixed `<textarea>` placeholder text being sized with `zoom` applied twice, which caused phantom overflow and scrollbars. ([327206@main](https://commits.webkit.org/327206@main)) (188640652)
-   Fixed overlapping custom highlights painting in the wrong order or crashing. ([328238@main](https://commits.webkit.org/328238@main)) (189052058)
-   Fixed elements with `offset-path` keeping a stale transform after simplified, movement-only, or line-clamped layout. ([327764@main](https://commits.webkit.org/327764@main)) (189135422)
-   Fixed container names set by `:host` or defined in a parent shadow root not being visible to container queries in nested shadow trees and slotted children. ([328518@main](https://commits.webkit.org/328518@main), [328525@main](https://commits.webkit.org/328525@main)) (189305147)
-   Fixed counter style `system: cyclic` picking the wrong symbol for negative values at or below minus the symbol count. ([327351@main](https://commits.webkit.org/327351@main)) (190186816)
-   Fixed viewport units and percentage heights to resolve against the page area instead of the window size when printing. ([327011@main](https://commits.webkit.org/327011@main)) (191464194)
-   Fixed `CSSPageRule.selectorText` so setting it keeps page pseudo-classes such as `:left`, `:first`, and `:right` instead of ignoring the new value. ([328934@main](https://commits.webkit.org/328934@main)) (192203967)
-   Fixed a 1px sliver of cell background showing at fractional column edges in fixed layout tables with collapsed borders. ([327235@main](https://commits.webkit.org/327235@main)) (192265861)
-   Fixed `repeat(auto-fit)` in grid lanes layout to collapse empty tracks as specified. ([327221@main](https://commits.webkit.org/327221@main)) (192634134)
-   Fixed items of an auto-placed subgrid in grid lanes layout skipping tracks that the subgrid could span. ([327035@main](https://commits.webkit.org/327035@main)) (192634220)
-   Fixed percentage `top` and `bottom` values on a relatively positioned child of a stretched grid item resolving as `auto`. ([327063@main](https://commits.webkit.org/327063@main)) (192735365)
-   Fixed composited elements with `corner-shape` losing their `box-shadow`. ([326930@main](https://commits.webkit.org/326930@main)) (192744353)
-   Fixed selection gaps not being clipped out around absolutely positioned boxes in `vertical-rl` writing mode. ([327440@main](https://commits.webkit.org/327440@main)) (192771943)
-   Fixed scrollable overflow of `display: grid-lanes` containers leaving out the tracks, end padding, and item margins. ([327546@main](https://commits.webkit.org/327546@main)) (192806570)
-   Fixed `fit-tolerance` percentages in `display: grid-lanes` resolving against the stacking axis instead of the grid axis size of the container. ([327161@main](https://commits.webkit.org/327161@main)) (192806585)
-   Fixed size containment being ignored for the intrinsic inline size of a row `display: grid-lanes` container. ([327162@main](https://commits.webkit.org/327162@main)) (192806615)
-   Fixed `align-content` and `justify-content` in the stacking axis of `display: grid-lanes` containers ignoring the stacking range. ([327377@main](https://commits.webkit.org/327377@main)) (192806972)
-   Fixed only the innermost outside list marker moving with `align-content` when nested list items share a line. ([326884@main](https://commits.webkit.org/326884@main)) (192819819)
-   Fixed multicolumn containers with equal column heights being treated as having non-uniform heights after a `column-span: all` element, which left lines with tall ink overflow straddling a column boundary. ([326914@main](https://commits.webkit.org/326914@main)) (192838175)
-   Fixed grid items with replaced content from `content: url()` being sized as 0x0 boxes. ([327079@main](https://commits.webkit.org/327079@main)) (192919005)
-   Fixed gradients with `oklch()` and other non-legacy color function stops that use `calc()` interpolating in sRGB instead of OKLab. ([327196@main](https://commits.webkit.org/327196@main)) (192941314)
-   Fixed external SVG resources referenced from CSS to be keyed by both URL and URL request modifiers, such as `integrity()`. ([326954@main](https://commits.webkit.org/326954@main)) (192951320)
-   Fixed an outside list marker overlapping the content of a first line that runs in a different direction from its list item. ([327209@main](https://commits.webkit.org/327209@main)) (193034108)
-   Fixed `line-clamp: auto` clamping all the content of a box whose height behaves as `auto`. ([327658@main](https://commits.webkit.org/327658@main)) (193049686)
-   Fixed an outside list marker with content hanging below its line. ([327287@main](https://commits.webkit.org/327287@main)) (193072523)
-   Fixed `offset-path: ray()` with a `<coord-box>` other than `border-box` being misplaced, and changes to only the box being ignored. ([327216@main](https://commits.webkit.org/327216@main)) (193083544)
-   Fixed CSS counters not updating after an element with `counter-increment`, `counter-reset`, or `counter-set` starts generating a box. ([327772@main](https://commits.webkit.org/327772@main)) (193117827)
-   Fixed `justify-self` on an absolutely-positioned box at its static position aligning within the containing block instead of the static-position rectangle. ([327522@main](https://commits.webkit.org/327522@main)) (193136901)
-   Fixed `justify-self` on a statically-positioned box in the top layer to align within the initial containing block. ([327441@main](https://commits.webkit.org/327441@main)) (193175345)
-   Fixed `justify-self: anchor-center` on an absolutely-positioned box at its static position with no default anchor to center the box instead of aligning it to the start. ([327439@main](https://commits.webkit.org/327439@main)) (193175409)
-   Fixed `justify-self` start and end alignment on an absolutely-positioned box at its static position resolving against the containing block’s direction instead of its parent’s direction. ([327514@main](https://commits.webkit.org/327514@main)) (193183984)
-   Fixed CSS scroll snap re-snapping from a position equidistant between two snap positions to match other browsers. ([327404@main](https://commits.webkit.org/327404@main)) (193188670)
-   Fixed `justify-self` on an absolutely-positioned box at its static position not updating when its parent’s width changes. ([327543@main](https://commits.webkit.org/327543@main)) (193251787)
-   Fixed grid containers using `stretch`, `-webkit-fill-available`, `intrinsic`, `min-intrinsic` or `calc-size()` in `min-width`, `max-width`, `min-height` or `max-height` not applying those constraints. ([327631@main](https://commits.webkit.org/327631@main)) (193260354)
-   Fixed percentage margins on grid items to resolve against the inline size of the grid area. ([327509@main](https://commits.webkit.org/327509@main)) (193264203)
-   Fixed the baseline of a column `display: grid-lanes` container to come from the items placed first or last in every track instead of a single item. ([328160@main](https://commits.webkit.org/328160@main)) (193269269)
-   Fixed `grid-auto-flow: dense` in `display: grid-lanes` containers to fill the space left above a spanning item. ([328371@main](https://commits.webkit.org/328371@main)) (193287687)
-   Fixed an absolutely positioned box with a specified `top` and `left: auto` being moved vertically when a preceding `display: none` inline containing a block becomes visible. ([327478@main](https://commits.webkit.org/327478@main)) (193319643)
-   Fixed a block-level absolutely positioned box not moving to its new static position when inline content before it changes inside a fixed-size `overflow: hidden` box. ([327620@main](https://commits.webkit.org/327620@main)) (193324319)
-   Fixed floats not being painted and hit tested in tree order. ([327541@main](https://commits.webkit.org/327541@main)) (193338818)
-   Fixed an empty line in a vertical writing mode not being placed on the ideographic baseline. ([327537@main](https://commits.webkit.org/327537@main)) (193341094)
-   Fixed single-character text being measured with the wrong font when `::first-line` specifies a different font, which misplaced the character under `text-align`. ([327646@main](https://commits.webkit.org/327646@main)) (193388226)
-   Fixed the marker of an outer list item moving onto a nested list item when the block holding the nested item’s first line has border or padding. ([327853@main](https://commits.webkit.org/327853@main)) (193423338)
-   Fixed floats following a float with a fractional height being placed at the wrong position. ([327782@main](https://commits.webkit.org/327782@main)) (193463178)
-   Fixed a float wider than its containing block being pushed below a float that takes no room from it. ([327709@main](https://commits.webkit.org/327709@main)) (193507575)
-   Fixed a box that establishes a block formatting context making room for a float with an empty margin box. ([327784@main](https://commits.webkit.org/327784@main)) (193519595)
-   Fixed `shape-outside` being mirrored for some shapes in right-to-left content. ([327792@main](https://commits.webkit.org/327792@main)) (193520272)
-   Fixed a box overlapping a float whose bottom edge is fractional. ([327832@main](https://commits.webkit.org/327832@main)) (193520375)
-   Fixed a zero-height box next to a float ignoring a `polygon()` `shape-outside`. ([327838@main](https://commits.webkit.org/327838@main)) (193524599)
-   Fixed grid track sizing to avoid finalizing the growth limits of tracks that no item in a span group spans when distributing extra space. ([327800@main](https://commits.webkit.org/327800@main)) (193583608)
-   Fixed unknown `<url-modifier>`s in `url()` to be treated as invalid. ([327795@main](https://commits.webkit.org/327795@main)) (193667040)
-   Fixed lines continuing to wrap around a float’s previous shape after `shape-outside` changes to `none`. ([327883@main](https://commits.webkit.org/327883@main)) (193668628)
-   Fixed floats not being clipped inside a `line-clamp` container when the content fits within the maximum number of lines. ([327811@main](https://commits.webkit.org/327811@main)) (193682159)
-   Fixed each longhand of a shorthand picking its own item when using `random-item()`. ([327911@main](https://commits.webkit.org/327911@main)) (193705447)
-   Fixed `line-clamp` counting and clamping lines inside flex items, grid items, table cells, and buttons. ([327863@main](https://commits.webkit.org/327863@main)) (193711758)
-   Fixed `line-clamp` counting and clamping lines inside table captions. ([327945@main](https://commits.webkit.org/327945@main)) (193717546)
-   Fixed printed headers and footers being cut off on macOS when `@page` margins are smaller than them. ([328231@main](https://commits.webkit.org/328231@main)) (193720832)
-   Fixed grid lanes subgrid track sizing counting an item in a track that its subgrid does not span. ([328157@main](https://commits.webkit.org/328157@main)) (193723467)
-   Fixed `text-box-trim: trim-start` moving an initial letter up only when the content fits on one line. ([328023@main](https://commits.webkit.org/328023@main)) (193749699)
-   Fixed inline layout placing a float’s border box against the wrong side of its margin box in `vertical-lr` writing mode. ([328151@main](https://commits.webkit.org/328151@main)) (193784146)
-   Fixed the CSS parser fast path accepting numbers, such as `1.e1px`, that the full CSS parser rejects. ([328653@main](https://commits.webkit.org/328653@main)) (193784874)
-   Fixed the `@property` `syntax` descriptor accepting trailing characters after an identifier component’s multiplier, such as `"foo+bar"`. ([328047@main](https://commits.webkit.org/328047@main)) (193785603)
-   Fixed `stretch` sizing shrinking floats and inline-level boxes to avoid other floats. ([328247@main](https://commits.webkit.org/328247@main)) (193823315)
-   Fixed `line-clamp` clamping the content of flex containers, which are not block containers. ([328118@main](https://commits.webkit.org/328118@main)) (193887985)
-   Fixed `elementFromPoint()` and other script hit testing returning elements hidden by `position-visibility`. ([328453@main](https://commits.webkit.org/328453@main)) (194004573)
-   Fixed an issue where a grid container’s percentage padding and margins were resolved against the wrong width when the grid container is itself a grid item. ([328496@main](https://commits.webkit.org/328496@main)) (194019557)
-   Fixed grid items with `first baseline` or `last baseline` alignment that do not participate in baseline alignment to use the safe `self-start` or `self-end` fallback alignment. ([328491@main](https://commits.webkit.org/328491@main)) (194028441)
-   Fixed a `<button>` losing `:active` when layout changes the hit target during a mouse press. ([328559@main](https://commits.webkit.org/328559@main)) (194154270)
-   Fixed grids whose `justify-content` or `align-content` values keep the tracks at the start, such as `start`, `flex-start` and `stretch`, not using the next-generation grid layout engine. ([328766@main](https://commits.webkit.org/328766@main)) (194212271)
-   Fixed grid items dropping border and padding when their automatic minimum size falls back to zero. ([328841@main](https://commits.webkit.org/328841@main)) (194235383)
-   Fixed the last child’s bottom margin collapsing through a parent whose height is shortened by `max-height`. ([328935@main](https://commits.webkit.org/328935@main)) (194284257)
-   Fixed incremental block-in-inline layout letting the last child’s bottom margin collapse through a block with `min-height`. ([328905@main](https://commits.webkit.org/328905@main)) (194294135)
-   Fixed the quirky bottom margin of a block being kept in a quirks-mode table cell when `min-height` stops the last child’s margin from collapsing through it. ([328929@main](https://commits.webkit.org/328929@main)) (194301686)
-   Fixed HSL and HWB origin colors serializing as `color(srgb ...)` instead of `hsl()` and `hwb()`. ([328940@main](https://commits.webkit.org/328940@main)) (194427525)

### Canvas

#### Resolved Issues

-   Fixed canvas `CanvasPattern.setTransform()` and `CanvasGradient.addColorStop()` being ignored after the pattern or gradient was assigned to `fillStyle` or `strokeStyle` when the GPU process draws the canvas. ([327114@main](https://commits.webkit.org/327114@main)) (192236984)
-   Fixed setting `fillStyle` or `strokeStyle` to `currentColor` a second time not updating the color after the element’s `color` changed. ([327268@main](https://commits.webkit.org/327268@main)) (192359208)
-   Fixed `getContext()` to convert its options regardless of the canvas’s current mode. ([328463@main](https://commits.webkit.org/328463@main)) (193972066)

### Editing

#### Resolved Issues

-   Fixed an issue where double-clicking a word and dragging back onto the space or punctuation before it made `getSelection()` contain only that character instead of the word as well. ([326963@main](https://commits.webkit.org/326963@main)) (121386091)
-   Fixed inserting the first line break past the middle of a long `<textarea>` blocking for seconds. ([327078@main](https://commits.webkit.org/327078@main)) (189294572)
-   Fixed copying and pasting images on macOS to preserve the original image format, such as PNG or JPEG, instead of always producing TIFF. ([327171@main](https://commits.webkit.org/327171@main)) (192949994)
-   Fixed pressing Enter in a `contenteditable` element copying the `id` attribute to the new block. ([328108@main](https://commits.webkit.org/328108@main)) (193838471)
-   Fixed `execCommand('selectAll')` selecting the whole document instead of the editing host when the host is focused but has no selection range. ([328111@main](https://commits.webkit.org/328111@main)) (193839621)
-   Fixed an issue where scrolling with `scrollTo()` right after focusing a text field was overridden by a deferred caret reveal. ([328654@main](https://commits.webkit.org/328654@main)) (194161997)

### Forms

#### New Features

-   Added a console warning when `<input type="color">` is clicked without a user gesture. ([328434@main](https://commits.webkit.org/328434@main)) (117393527)

#### Resolved Issues

-   Fixed `<input type="checkbox" switch>` with `appearance: none` to be `inline-block` instead of `inline`. ([327029@main](https://commits.webkit.org/327029@main)) (192968586)

### HTML

#### Resolved Issues

-   Fixed backwards focus navigation with Shift+Tab getting stuck on a focusable element when the click that focused it was near the start of its content. ([327454@main](https://commits.webkit.org/327454@main)) (178464109)

### JavaScript

#### Resolved Issues

-   Fixed `delete` of a private name in an optional chain to throw a `SyntaxError`. ([327893@main](https://commits.webkit.org/327893@main)) (190779045)
-   Fixed garbage collection in Web Workers, Service Workers, Shared Workers and AudioWorklets discarding objects still in use, which could stop event listeners from firing, make values such as `AbortSignal.reason` read as `undefined`, or rarely cause a crash. ([327470@main](https://commits.webkit.org/327470@main)) (193256141)
-   Fixed `indexOf`, `includes`, and `lastIndexOf` on `Float16Array` and `Float32Array` matching an integer value that the array’s element type cannot represent exactly. ([327468@main](https://commits.webkit.org/327468@main)) (193360697)
-   Fixed computed property assignment on `null` or `undefined` to throw a `TypeError` before converting the property key. ([327895@main](https://commits.webkit.org/327895@main)) (193620578)
-   Fixed an array iterator resuming iteration after a nested `next()` call finished it inside the `length` getter. ([327797@main](https://commits.webkit.org/327797@main)) (193670629)
-   Fixed `new String(value)` to convert its argument before reading `newTarget.prototype`. ([327869@main](https://commits.webkit.org/327869@main)) (193714244)
-   Fixed the `TypedArray` constructor to read the length of an array-like object after looking up `Symbol.iterator`. ([328754@main](https://commits.webkit.org/328754@main)) (194058942)
-   Fixed class fields named `static` or `async` not being accepted when followed by `}`. ([328449@main](https://commits.webkit.org/328449@main)) (194078267)
-   Fixed a tagged template whose tag is `"use strict"` being treated as a directive. ([328698@main](https://commits.webkit.org/328698@main)) (194240201)
-   Fixed an escaped `await` being accepted as an imported binding name. ([328737@main](https://commits.webkit.org/328737@main)) (194271001)

### MathML

#### Resolved Issues

-   Fixed an absolutely positioned child of a MathML element getting zero width when using a percentage `width`, percentage insets, or `inset: 0`. ([328904@main](https://commits.webkit.org/328904@main)) (192359064)
-   Fixed block `<math>` ignoring horizontal border and padding when centering or overflowing its content. ([327434@main](https://commits.webkit.org/327434@main)) (193084702)
-   Fixed `float` taking children of MathML layout boxes out of flow, so it is now ignored on them as specified by MathML Core. ([327976@main](https://commits.webkit.org/327976@main)) (193338194)
-   Fixed block `<math>` elements growing to fit overflowing content instead of overflowing with safe alignment. ([328021@main](https://commits.webkit.org/328021@main)) (193772948)
-   Fixed the radical overbar being painted in every paint phase, which darkened translucent colors. ([328909@main](https://commits.webkit.org/328909@main)) (194361270)

### Media

#### New Features

-   Added support for video with more than 8 bits per channel in WebCodecs. ([328555@main](https://commits.webkit.org/328555@main)) (188771193)
-   Added support for the `rotation` attribute and init members of WebCodecs `VideoFrame` on Cocoa platforms. ([327608@main](https://commits.webkit.org/327608@main)) (191216008)
-   Added support for constructing and copying `VideoFrame` objects in the `I422` and `I444` formats and the 10-bit and 12-bit planar formats. ([327111@main](https://commits.webkit.org/327111@main)) (192727752)
-   Added support for the `I420AP10`, `I420AP12`, `I422A`, `I422AP10`, `I422AP12`, `I444A`, `I444AP10`, `I444AP12` `VideoPixelFormat` values. ([327660@main](https://commits.webkit.org/327660@main)) (192861778)
-   Added support for lazy loading of `<audio>` and `<video>` elements using the `loading` attribute. ([327299@main](https://commits.webkit.org/327299@main)) (193233071)

#### Resolved Issues

-   Fixed a `MediaStreamAudioDestinationNode` replaying the last chunk of audio as distorted sound after its input was disconnected, so it now stays silent. ([327628@main](https://commits.webkit.org/327628@main)) (130507752)
-   Fixed a `DelayNode` not playing its full delayed audio when its source node was garbage collected. ([327627@main](https://commits.webkit.org/327627@main)) (135868082)
-   Fixed media playback failing when many media elements are open by coalescing media session status updates. ([327066@main](https://commits.webkit.org/327066@main)) (182715054)
-   Fixed `decodeAudioData()` decoding HE-AAC v2 MP4 audio as mono and band-limited by now decoding the SBR and Parametric Stereo layers. ([326979@main](https://commits.webkit.org/326979@main)) (190165499)
-   Fixed a camera preview being painted at about 56% of its size after a second `getUserMedia` stream was assigned to the same `video` element. ([327326@main](https://commits.webkit.org/327326@main)) (192409079)
-   Fixed `VideoFrame` construction ignoring the plane offsets and strides given in the `layout` option. ([327099@main](https://commits.webkit.org/327099@main)) (192730880)
-   Fixed `VideoFrame` objects decoded from 10-bit, 4:2:2, and 4:4:4 content reporting a null `format`, which caused `copyTo()` to reject. ([327256@main](https://commits.webkit.org/327256@main)) (192754399)
-   Fixed `VideoDecoder` failing to decode AV1 and VP9 video smaller than 64 pixels in either dimension. ([327648@main](https://commits.webkit.org/327648@main)) (192767666)
-   Fixed the VP9 profile 2 `VideoEncoder` reducing 10-bit `VideoFrame` objects to 8 bits. ([327283@main](https://commits.webkit.org/327283@main)) (192841583)
-   Fixed the HEVC `VideoEncoder` ignoring the profile in the codec string. ([327396@main](https://commits.webkit.org/327396@main)) (192842644)
-   Fixed the HEVC `VideoDecoder` outputting 4:2:2 and 4:4:4 streams as 4:2:0. ([327385@main](https://commits.webkit.org/327385@main)) (192844715)
-   Fixed AV1 decoding and HEVC encoding failing in some configurations where hardware codecs were unavailable. ([327084@main](https://commits.webkit.org/327084@main)) (192853168)
-   Fixed converting WebCodecs `VideoFrame` objects in the alpha planar formats to RGB producing wrong colors or losing alpha. ([327783@main](https://commits.webkit.org/327783@main)) (193099244)
-   Fixed `AudioDecoder.configure()` and `VideoDecoder.configure()` dropping frames that were still being decoded by the previous configuration. ([327623@main](https://commits.webkit.org/327623@main)) (193290390)
-   Fixed `VideoFrame` reporting `null` as its `format` for some hardware-decoded video. ([328415@main](https://commits.webkit.org/328415@main)) (193466617)
-   Fixed VP9 8-bit 4:2:2 video decoded by libvpx being reduced to 4:2:0. ([327619@main](https://commits.webkit.org/327619@main)) (193481596)
-   Fixed `VideoEncoder` encoding `VideoFrame`s in alpha planar formats with the wrong colors. ([327995@main](https://commits.webkit.org/327995@main)) (193713488)
-   Fixed 10-bit video with alpha losing alpha precision and displaying incorrect colors on Cocoa platforms. ([327994@main](https://commits.webkit.org/327994@main)) (193734060)
-   Fixed slow conversion of planar video frames to interleaved chroma formats. ([328418@main](https://commits.webkit.org/328418@main)) (193804608)
-   Fixed `::cue(#id)` matching nested WebVTT node objects as well as the cue root. ([328820@main](https://commits.webkit.org/328820@main)) (193946798)
-   Fixed WebCodecs `VideoDecoder` dropping the alpha layer of HEVC streams. ([328534@main](https://commits.webkit.org/328534@main)) (193949228)

### Networking

#### Resolved Issues

-   Fixed an issue where an asynchronous `XMLHttpRequest` that failed immediately or was blocked by Content Security Policy cleared its send flag too early, so `abort()` now works as the specification requires. ([328299@main](https://commits.webkit.org/328299@main)) (135874067)
-   Fixed an `Authorization` header with stored credentials being sent after a same-origin redirect for requests that should not include credentials, such as `fetch()` with `credentials: "omit"`. ([326866@main](https://commits.webkit.org/326866@main)) (192775066)
-   Fixed requests made without credentials sending TLS client certificates. ([327345@main](https://commits.webkit.org/327345@main)) (192999698)
-   Fixed resources loaded from an external style sheet, such as images, using the style sheet’s URL as their referrer. ([327520@main](https://commits.webkit.org/327520@main)) (193405147)
-   Fixed a `no-cors` request redirected to another origin advertising a compression dictionary. ([327834@main](https://commits.webkit.org/327834@main)) (193468278)
-   Fixed a style sheet’s `Referrer-Policy` response header not being applied to the resources the style sheet loads. ([327651@main](https://commits.webkit.org/327651@main)) (193535543)
-   Fixed the `referrerpolicy` attribute not being applied to all preload scanner requests. ([327779@main](https://commits.webkit.org/327779@main)) (193652363)
-   Fixed `XMLHttpRequest` upload listeners forcing a CORS preflight request for requests without a body. ([328426@main](https://commits.webkit.org/328426@main)) (193988277)
-   Fixed an issue where a service worker’s first load could be dropped, preventing its registration from completing. ([328648@main](https://commits.webkit.org/328648@main)) (194144239)

### Performance

#### Resolved Issues

-   Fixed slow page loads for pages with many `<video controls>` elements by building their media controls only when they are near the visible area, gain focus, or are reached by accessibility. ([326889@main](https://commits.webkit.org/326889@main)) (158490207)
-   Fixed an issue where going back in one tab could drop another tab’s page from the back/forward cache, causing it to reload instead of being restored. ([327386@main](https://commits.webkit.org/327386@main)) (191848272)
-   Fixed slow painting of gradient background images by no longer creating a cached tile image when only a single tile would be drawn. ([327503@main](https://commits.webkit.org/327503@main)) (193173657)
-   Fixed slow performance of `TextEncoder`‘s `encodeInto()`. ([328068@main](https://commits.webkit.org/328068@main)) (193499633)
-   Fixed slow layout for pages with many floats. ([327882@main](https://commits.webkit.org/327882@main)) (193531664)

### Rendering

#### Resolved Issues

-   Fixed an issue where text selection highlights, carets, and `::highlight()` ranges were positioned too low when wrapped text was inside an inline box with vertical padding or border. ([327245@main](https://commits.webkit.org/327245@main)) (141417268)
-   Fixed hairline gaps and overlaps in text selection painting, such as in table layout. ([326919@main](https://commits.webkit.org/326919@main)) (162724128)
-   Fixed trackpad scrolling stuttering on content that appears under the cursor mid-gesture when the page’s root element cannot scroll. ([326875@main](https://commits.webkit.org/326875@main)) (183967570)
-   Fixed a sticky header narrower than the viewport sometimes not getting a fixed color extension at the top of the page. ([328037@main](https://commits.webkit.org/328037@main)) (189574637)
-   Fixed an issue where switching between portrait and landscape in print preview could produce a different page layout than the original because `@page` margins were applied inconsistently. ([327393@main](https://commits.webkit.org/327393@main)) (191204112)
-   Fixed an issue where a `position: sticky` element stuck at the top of a scroll container at a fractional device pixel offset left a one-pixel row of scrolled content visible above it. ([327056@main](https://commits.webkit.org/327056@main)) (191322632)
-   Fixed an issue where text painted after right-to-left text containing a left-to-right embedding could be clipped away. ([326959@main](https://commits.webkit.org/326959@main)) (192131051)
-   Fixed image flickering and content jumping at the end of small trackpad pinch zoom gestures on macOS. ([327821@main](https://commits.webkit.org/327821@main)) (192313827)
-   Fixed an issue where a `position: fixed` element that initially had no visible content could leave repaint trails when scrolling after it became visible. ([327147@main](https://commits.webkit.org/327147@main)) (192328168)
-   Fixed text selection painting in table cells so it no longer fills cell padding or over-fills short cells. ([326890@main](https://commits.webkit.org/326890@main)) (192396769)
-   Fixed snapshots painted by the web process on macOS leaving out the scroll bars of the page and of iframes. ([327113@main](https://commits.webkit.org/327113@main)) (192839640)
-   Fixed iframe scroll bars keeping the old style when the system scroll bar preference changes until the page is reloaded. ([327038@main](https://commits.webkit.org/327038@main)) (192999673)
-   Fixed hairline gaps appearing in the selection highlight of selected text after a partial repaint. ([327064@main](https://commits.webkit.org/327064@main)) (193038598)
-   Fixed `offsetWidth` of `<col>` and `<colgroup>` elements including later columns when the column lies in a track spanned by a single cell. ([327505@main](https://commits.webkit.org/327505@main)) (193091041)
-   Fixed SVG filter effects always being applied in the sRGB color space on Cocoa platforms. ([327125@main](https://commits.webkit.org/327125@main)) (193115884)
-   Fixed dark text on a dark background for tables in quirks mode pages when Adaptive Dark Mode is enabled. ([328505@main](https://commits.webkit.org/328505@main)) (193225775)
-   Fixed lines being pushed below a float with a fractional bottom edge overlapping the float. ([327931@main](https://commits.webkit.org/327931@main)) (193660483)
-   Fixed a float being placed twice when a line wraps its trailing out-of-flow content. ([328106@main](https://commits.webkit.org/328106@main)) (193760738)
-   Fixed an iframe with composited content staying blank after its container changed from `visibility: hidden` to visible. ([328287@main](https://commits.webkit.org/328287@main)) (193761027)
-   Fixed an issue where changing the background of the root element after page load did not update the extended background tiles shown when scrolling past the edge of the page. ([328936@main](https://commits.webkit.org/328936@main)) (194315672)

### SVG

#### New Features

-   Added support for the `download` attribute on SVG `<a>` elements. ([327198@main](https://commits.webkit.org/327198@main)) (160232156)

#### Resolved Issues

-   Fixed SVG text with a pattern fill or stroke rendering inconsistently when the text is drawn with a scaled transform. ([327089@main](https://commits.webkit.org/327089@main)) (149759529)
-   Fixed the root element of an SVG document to be focusable. ([327476@main](https://commits.webkit.org/327476@main)) (188665005)
-   Fixed stroked text decorations painting a stray mark for zero-width SVG text fragments. ([327790@main](https://commits.webkit.org/327790@main)) (189115280)
-   Fixed slow SVG performance caused by quadratic resource teardown. ([327224@main](https://commits.webkit.org/327224@main)) (189557645)
-   Fixed `text-anchor` on `<textPath>` to account for `textLength` instead of anchoring on the unadjusted advance. ([327472@main](https://commits.webkit.org/327472@main)) (189581742)
-   Fixed zero-radius arcs in SVG paths being rewritten as line segments in unaltered parsing mode. ([327498@main](https://commits.webkit.org/327498@main)) (189981594)
-   Fixed SVG arcs with tiny radii being dropped. ([327536@main](https://commits.webkit.org/327536@main)) (189982709)
-   Fixed `<use>` keeping a stale external document when its `href` changes to a `data:` URL. ([327473@main](https://commits.webkit.org/327473@main)) (189990462)
-   Fixed SVG animation timing so that adding or multiplying very large finite times no longer overflows into the indefinite range and prevents animations from starting. ([327097@main](https://commits.webkit.org/327097@main)) (192444675)
-   Fixed `feConvolveMatrix` to handle invalid `kernelMatrix`, `order`, `targetX`, `targetY`, `preserveAlpha`, and `divisor` values as specified instead of not displaying the filtered element. ([327087@main](https://commits.webkit.org/327087@main)) (192449982)
-   Fixed SVG text layout measuring characters in isolation, which ignored kerning and ligatures. ([326993@main](https://commits.webkit.org/326993@main)) (193000728)
-   Fixed caret hit-testing in scaled SVG text picking the wrong text fragment. ([327201@main](https://commits.webkit.org/327201@main)) (193082818)
-   Fixed SVG `orient="auto"` markers next to a closepath segment using (0,0) instead of the start of the subpath. ([327217@main](https://commits.webkit.org/327217@main)) (193087977)
-   Fixed the SVG text DOM APIs to work on typographic characters in logical order, including right-to-left, mixed, and vertical text and letter and word spacing. ([327117@main](https://commits.webkit.org/327117@main)) (193109968)
-   Fixed SVG text with right-to-left runs, such as Arabic, placing characters at the wrong positions in layout and in the text DOM APIs. ([327416@main](https://commits.webkit.org/327416@main)) (193297842)
-   Fixed SVG animation elements not targeting a `<textPath>` that is inserted into the document after the animation element references its `id`. ([327563@main](https://commits.webkit.org/327563@main)) (193388899)
-   Fixed SVG marker bounds to account for the non-scaling stroke adjustment applied to `markerUnits="strokeWidth"` markers. ([327796@main](https://commits.webkit.org/327796@main)) (193602710)
-   Fixed SVG filters ignoring `color-interpolation-filters: sRGB` when drawn into a non-sRGB context. ([327780@main](https://commits.webkit.org/327780@main)) (193652181)
-   Fixed caret positions in SVG text with `lengthAdjust="spacingAndGlyphs"`. ([327810@main](https://commits.webkit.org/327810@main)) (193682045)
-   Fixed stale SMIL instance times from `beginElement()` and `endElement()` surviving a backwards `setCurrentTime()` seek and replaying their intervals. ([328046@main](https://commits.webkit.org/328046@main)) (193836058)

### Security

#### Resolved Issues

-   Fixed mixed content checking to allow requests from `https:` pages to custom schemes registered with `WKURLSchemeHandler` for all resource types, not just images, audio, and video. ([327615@main](https://commits.webkit.org/327615@main)) (158601768)
-   Fixed visited link styles being used when painting negative `z-index` children and link backgrounds, which could bypass the mitigation against leaking visited links through filter timing. ([326869@main](https://commits.webkit.org/326869@main)) (192365396)

### Web API

#### New Features

-   Added support for `fetchLater()`, which queues a request to be sent when the page is closed or after a specified delay. ([326936@main](https://commits.webkit.org/326936@main)) (192935537)

#### Resolved Issues

-   Fixed `formData()` to parse the `Content-Type` header with the MIME Type parser, which lowercases parameter names, handles escapes in quoted values, and skips empty values. ([328428@main](https://commits.webkit.org/328428@main)) (108788047)
-   Fixed `window.open()` being blocked as a pop-up when called from a script inserted by a click handler. ([326951@main](https://commits.webkit.org/326951@main)) (190643893)
-   Fixed drag and drop on macOS ignoring `DataTransfer.effectAllowed`. ([328699@main](https://commits.webkit.org/328699@main)) (190870604)
-   Fixed typed array views, such as `ImageData.data` and the `view` of a `ReadableStreamBYOBRequest`, to return the same JavaScript object each time they are accessed. ([327862@main](https://commits.webkit.org/327862@main)) (191484619)
-   Fixed `WakeLock.request()` to reject with `InvalidStateError` when the document is not fully active or is hidden, and with `AbortError` when the document stops being fully active while the request is pending. ([327119@main](https://commits.webkit.org/327119@main)) (192325057)
-   Fixed `MessagePort.postMessage()` on a closed port not detaching the transferred `MessagePort` objects, so transferring them again now throws a `DataCloneError`. ([327236@main](https://commits.webkit.org/327236@main)) (192692983)
-   Fixed adopted and cloned elements not getting the custom element registry required by the DOM specification. ([326972@main](https://commits.webkit.org/326972@main)) (192874034)
-   Fixed the service worker static router `cacheName` source falling through to other caches when the named cache lacks the request. ([327103@main](https://commits.webkit.org/327103@main)) (192883869)
-   Fixed `customElements.getName()` to throw a `TypeError` when its argument isn’t callable. ([326994@main](https://commits.webkit.org/326994@main)) (192969369)
-   Fixed the `customelementregistry` attribute to match the latest HTML proposal, reflecting it as `htmlCustomElementRegistry` and keeping a parser-created null registry when cloning, importing, or adopting. ([327670@main](https://commits.webkit.org/327670@main)) (193008811)
-   Fixed `ApplePaySession.completePayment()` not validating `orderDetails`, so an invalid `webServiceURL` now throws a `TypeError`. ([327881@main](https://commits.webkit.org/327881@main)) (193045208)
-   Fixed reporting of the `TypeError` for a non-callable `handleEvent` sometimes reporting a previously caught exception instead. ([327387@main](https://commits.webkit.org/327387@main)) (193096508)
-   Fixed `TextDecoder` to reset when `decode()` throws so the next call starts anew. ([327445@main](https://commits.webkit.org/327445@main)) (193118928)
-   Fixed a Digital Credentials chooser response to an aborted request, or to a request from a document that went away, settling a later request. ([327304@main](https://commits.webkit.org/327304@main)) (193156188)
-   Fixed Resource Timing reporting `initiatorType` as `other` instead of `ping` for requests sent by the `ping` attribute of `<a>`. ([328049@main](https://commits.webkit.org/328049@main)) (193340592)
-   Fixed the `data` attribute of `ImageData` to be exposed as an accessor on the prototype, as specified by Web IDL. ([327794@main](https://commits.webkit.org/327794@main)) (193449585)
-   Fixed SVG and MathML `<a>` elements not handling non-parsable URLs like HTML `<a>` for `origin`, `protocol`, and `Origin.from()`. ([327729@main](https://commits.webkit.org/327729@main)) (193511830)
-   Fixed XML serialization to include the `customelementregistry` attribute. ([327776@main](https://commits.webkit.org/327776@main)) (193582163)
-   Fixed `decodeAudioData()` to pass a `DOMException` to the error callback instead of `null`. ([327753@main](https://commits.webkit.org/327753@main)) (193627621)
-   Fixed Digital Credentials request validation to reject request data that is not a JSON object with a `TypeError`. ([328923@main](https://commits.webkit.org/328923@main)) (193681347)
-   Fixed `ScreenOrientation` change events to fire at the top-level document before its subframes. ([328081@main](https://commits.webkit.org/328081@main)) (193694297)
-   Fixed `DOMParser` and `Document.parseHTMLUnsafe()` parsing simple markup without a DOCTYPE in no-quirks mode instead of quirks mode. ([328719@main](https://commits.webkit.org/328719@main)) (193853949)
-   Fixed Gamepad and WebXR timestamps to be high resolution times relative to the time origin. ([328925@main](https://commits.webkit.org/328925@main)) (194361097)

### Web Extensions

#### New Features

-   Added a `serialization` option to `runtime.sendMessage()`, `runtime.connect()`, `tabs.sendMessage()` and `tabs.connect()` that lets a message use either `json` or `structured-clone` serialization, including from web pages that opt in through `externally_connectable`. ([328145@main](https://commits.webkit.org/328145@main)) (191848990)

#### Resolved Issues

-   Fixed `browser.runtime` messaging APIs to allow sending a message from an iframe in an offscreen page to the offscreen page. ([327305@main](https://commits.webkit.org/327305@main)) (193149707)
-   Fixed `focus`, `blur` and `focusout` events not being dispatched in extension popup pages that are not yet focused. ([328279@main](https://commits.webkit.org/328279@main)) (193175215)
-   Fixed non-persistent background content of a web extension being unloaded before it finishes loading. ([328395@main](https://commits.webkit.org/328395@main)) (193476858)
-   Fixed non-persistent background content of a web extension being unloaded while a `runtime.onMessage` listener is still replying. ([328396@main](https://commits.webkit.org/328396@main)) (193476863)

### Web Inspector

#### New Features

-   Added a dedicated timeline in the Timelines tab that shows User Timing entries. ([328404@main](https://commits.webkit.org/328404@main)) (181448203)
-   Added support for performing more operations on multiple selected nodes in the Elements tab of Web Inspector, including toggling pseudo-classes, setting DOM breakpoints, copying selector paths and XPaths, logging nodes to the Console, and taking screenshots. ([328485@main](https://commits.webkit.org/328485@main)) (182046443)
-   Added support for editing breakpoint triggers. ([328225@main](https://commits.webkit.org/328225@main)) (186183935)
-   Added support for a scale, an image format and a quality to `Page.snapshotRect` in the Web Inspector protocol. ([328649@main](https://commits.webkit.org/328649@main)) (194210128)

#### Resolved Issues

-   Fixed an issue where resources with the same file name in different folders appeared identical in Web Inspector, which now shows the parent folder to tell them apart. ([328532@main](https://commits.webkit.org/328532@main)) (20509200)
-   Fixed the CPU Usage timeline graph in Web Inspector extending past the end of the recording so that it now matches the overview graph. ([327146@main](https://commits.webkit.org/327146@main)) (68671004)
-   Fixed the CPU timeline details view in Web Inspector staying empty when it was visible during an automatic recording on page load. ([328144@main](https://commits.webkit.org/328144@main)) (89660755)
-   Fixed pretty printing of JavaScript in Web Inspector fusing adjacent `+` or `-` operators and `1 .toString` into `++`, `--`, and `1.toString`, which changed or broke the code. ([328115@main](https://commits.webkit.org/328115@main)) (152044607)
-   Fixed Web Inspector’s bootstrap script not being inserted into worker contexts. ([328417@main](https://commits.webkit.org/328417@main)) (170059695)
-   Fixed Web Inspector CSS autocompletion to use the full list of supported properties, keywords, and functions provided by WebCore. ([328747@main](https://commits.webkit.org/328747@main)) (180892531)
-   Fixed slow Console performance with large logs by only rendering the visible portion of the log. ([328738@main](https://commits.webkit.org/328738@main)) (182079653)
-   Fixed reverse source map range mappings to preserve column information. ([328166@main](https://commits.webkit.org/328166@main)) (182660506)
-   Fixed Web Inspector leaving stale frontend state behind after a target is destroyed. ([328384@main](https://commits.webkit.org/328384@main)) (183875737)
-   Fixed the “Failed to parse source text of type \\”script\\”” error when formatting `<script>` elements that contain JSON or other non-JavaScript content, and fixed initiator links not navigating to the correct line. ([328300@main](https://commits.webkit.org/328300@main)) (184222804)
-   Fixed slow performance in the Timelines tab by rendering the overview graphs with a single `<canvas>`. ([328628@main](https://commits.webkit.org/328628@main)) (184233571)
-   Fixed JavaScript runtime completions in the Console to stay isolated by execution context. ([328637@main](https://commits.webkit.org/328637@main)) (186985430)
-   Fixed JavaScript runtime completions in the Console to use the paused target while paused in the debugger. ([328510@main](https://commits.webkit.org/328510@main)) (186985888)
-   Fixed the Font section in the Elements tab to show computed values for font properties that reference a CSS variable. ([328176@main](https://commits.webkit.org/328176@main)) (189779912)
-   Fixed a URL breakpoint that matches a load with no JavaScript on the stack so it no longer causes the next pause to be reported with the wrong reason. ([328323@main](https://commits.webkit.org/328323@main)) (191455711)
-   Fixed an issue where Pause did nothing after the debugger dropped a pending pause. ([327193@main](https://commits.webkit.org/327193@main)) (191604855)
-   Fixed Timelines recordings not being able to finish stopping when a target doesn’t report that it stopped, by adding a “Finish Now” button to the Timelines tab. ([327336@main](https://commits.webkit.org/327336@main)) (192099920)
-   Fixed `-webkit-` prefixed CSS properties such as `-webkit-text-orientation` getting the unprefixed property’s keyword completions. ([326883@main](https://commits.webkit.org/326883@main)) (192326520)
-   Fixed heap snapshot object ids being reused when another target’s Heap domain is disabled. ([327398@main](https://commits.webkit.org/327398@main)) (192635771)
-   Fixed the average and energy impact in the CPU Usage timeline being skewed by records outside a short selected range by weighting the average by time. ([327334@main](https://commits.webkit.org/327334@main)) (192786724)
-   Fixed the Settings checkboxes for showing the grid overlay and the flexbox overlay during element selection controlling each other’s overlay. ([327317@main](https://commits.webkit.org/327317@main)) (193151791)
-   Fixed the Demo Audit descriptions to name the correct `WebInspectorAudit` APIs. ([327877@main](https://commits.webkit.org/327877@main)) (193151801)
-   Fixed the Zoom dropdown in Settings being blank at most zoom levels. ([327320@main](https://commits.webkit.org/327320@main)) (193151840)
-   Fixed exported Timelines recordings losing their Media & Animations records when imported, and exporting altering the live recording. ([327886@main](https://commits.webkit.org/327886@main)) (193151869)
-   Fixed HAR export giving redirect entries a `startedDateTime` in 1970. ([327880@main](https://commits.webkit.org/327880@main)) (193151901)
-   Fixed the JavaScript & Events and Call Trees views in the Timelines tab staying empty or stale after a recording stops. ([327601@main](https://commits.webkit.org/327601@main)) (193151963)
-   Fixed logging a plain object or array running the traps of `Proxy` objects nested in it or in its prototype chain. ([328173@main](https://commits.webkit.org/328173@main)) (193151979)
-   Fixed the canvas header showing “(null)” as the color space for canvases using linear color spaces such as `srgb-linear` and `display-p3-linear`. ([327879@main](https://commits.webkit.org/327879@main)) (193152003)
-   Fixed HAR export `pageTimings` values to be relative to the start of the page load. ([327598@main](https://commits.webkit.org/327598@main)) (193152009)
-   Fixed deleting the Demo Audit disabling the Accessibility audit after relaunching Web Inspector. ([328650@main](https://commits.webkit.org/328650@main)) (193152053)
-   Fixed the Layers tab 3D view not listing the backdrop root compositing reason, and added five compositing reasons that were never reported. ([327590@main](https://commits.webkit.org/327590@main)) (193152063)
-   Fixed the Web Inspector tab bar tabs not being usable with the keyboard. ([328770@main](https://commits.webkit.org/328770@main)) (193152078)
-   Fixed importing a HAR that omits optional timings producing `NaN` timing data. ([327874@main](https://commits.webkit.org/327874@main)) (193152082)
-   Fixed a `Set-Cookie` header with only `Max-Age` showing as a session cookie and exporting an empty `expires` in HAR. ([328217@main](https://commits.webkit.org/328217@main)) (193152113)
-   Fixed the Timelines tab drawing CSS animations and transitions that had ended as still running until the recording stopped. ([328258@main](https://commits.webkit.org/328258@main)) (193152132)
-   Fixed previews calling user getters that are bound functions, callable `Proxy` objects, or that override `toString`. ([327653@main](https://commits.webkit.org/327653@main)) (193152152)
-   Fixed canvas recordings dropping call stacks that have only one frame or no frames. ([327591@main](https://commits.webkit.org/327591@main)) (193152167)
-   Fixed the Screenshots views in the Timelines tab showing every screenshot instead of only those in the selected time range. ([328221@main](https://commits.webkit.org/328221@main)) (193152217)
-   Fixed incorrect source labels on console messages, so security, storage, media, WebRTC and payment messages are no longer reported as JavaScript errors. ([327234@main](https://commits.webkit.org/327234@main)) (193164976)
-   Fixed Web Inspector reverting a later undo or redo of style edits when an inspector style sheet is refreshed. ([328119@main](https://commits.webkit.org/328119@main)) (193331127)
-   Fixed Web Inspector freezing for seconds when stopping a JavaScript-heavy timeline recording. ([328425@main](https://commits.webkit.org/328425@main)) (193837693)
-   Fixed `console.group()` and `console.groupCollapsed()` titles showing only the first argument. ([328772@main](https://commits.webkit.org/328772@main)) (193838081)
-   Fixed Web Inspector’s `Runtime.evaluate`, `Runtime.callFunctionOn`, and `Runtime.awaitPromise` serializing properties whose value is `undefined` as `null` when returning by value. ([328350@main](https://commits.webkit.org/328350@main)) (194013031)
-   Fixed an issue where network requests from different web processes of one page had the same `requestId`. ([328365@main](https://commits.webkit.org/328365@main)) (194023341)
-   Fixed an issue where adding or editing a breakpoint automatically enabled all breakpoints. ([328409@main](https://commits.webkit.org/328409@main)) (194052133)
-   Fixed an uncaught exception in a promise not triggering the break on uncaught exceptions breakpoint. ([328413@main](https://commits.webkit.org/328413@main)) (194056505)
-   Fixed the Media & Animations timeline not showing the active part of a CSS animation or transition that has a delay. ([328739@main](https://commits.webkit.org/328739@main)) (194067533)
-   Fixed a redirect that moves a navigation to another process being reported as a failed request and a new request instead of as a redirect. ([328700@main](https://commits.webkit.org/328700@main)) (194141974)
-   Fixed execution contexts not being reported for frames that cannot run scripts, such as sandboxed iframes without `allow-scripts`. ([328757@main](https://commits.webkit.org/328757@main)) (194282933)
-   Fixed no execution context being reported for an iframe whose first load fails. ([328773@main](https://commits.webkit.org/328773@main)) (194296594)
-   Fixed a frame having no parent in Web Inspector until its first load commits. ([328774@main](https://commits.webkit.org/328774@main)) (194297222)

### WebAssembly

#### Resolved Issues

-   Fixed reading the `value` of a `WebAssembly.Global` of type `v128` or `exnref` throwing `RuntimeError` instead of `TypeError`. ([326918@main](https://commits.webkit.org/326918@main)) (192923065)
-   Fixed the `WebAssembly.Exception` constructor to throw a `TypeError` when the payload isn’t an object. ([326942@main](https://commits.webkit.org/326942@main)) (192942582)
-   Fixed `WebAssembly.Memory.prototype.toResizableBuffer()` to throw a `TypeError` when the memory has no maximum. ([326946@main](https://commits.webkit.org/326946@main)) (192943699)
-   Fixed valid WebAssembly GC modules being rejected when `br_on_null`, `br_on_non_null`, or `br_on_cast` appears in unreachable code inside a block. ([327889@main](https://commits.webkit.org/327889@main)) (192967153)
-   Fixed the `RangeError` message thrown by `WebAssembly.Memory` when `maximum` is less than `initial`. ([327105@main](https://commits.webkit.org/327105@main)) (193095422)
-   Fixed `WebAssembly.compile()` and `WebAssembly.instantiate()` throwing synchronously instead of returning a rejected promise when converting the `options` argument throws. ([327106@main](https://commits.webkit.org/327106@main)) (193095642)
-   Fixed `wasm:js-string` imports that are not JS string builtins to be looked up in the import object instead of failing to instantiate. ([327285@main](https://commits.webkit.org/327285@main)) (193216666)
-   Fixed slow WebAssembly performance of short `memory.copy` operations. ([327704@main](https://commits.webkit.org/327704@main)) (193568961)
-   Fixed slow WebAssembly performance for memory accesses at constant addresses. ([327761@main](https://commits.webkit.org/327761@main)) (193597535)
-   Fixed slow WebAssembly performance for modules with a large number of functions that use GC types and globals. ([328232@main](https://commits.webkit.org/328232@main)) (193597774)
-   Fixed slow WebAssembly GC performance for struct and array reads through a `select` of two references. ([328242@main](https://commits.webkit.org/328242@main)) (193613483)
-   Fixed slow WebAssembly startup by publishing optimized function tiers without interrupting every Wasm thread. ([328276@main](https://commits.webkit.org/328276@main)) (193951912)
-   Fixed WebAssembly tier-up decisions to account for the estimated number of executed opcodes in calls and loops. ([328812@main](https://commits.webkit.org/328812@main)) (194169041)
-   Fixed slow WebAssembly performance by treating call sites that ran at most once as rarely executed code in the OMG tier. ([328714@main](https://commits.webkit.org/328714@main)) (194229185)
-   Fixed slow WebAssembly GC performance by accessing struct fields and array elements inline in the interpreter. ([328900@main](https://commits.webkit.org/328900@main)) (194338865)
-   Fixed the `wasm:js-string` builtin `equals` to return 0 when only one argument is null. ([328919@main](https://commits.webkit.org/328919@main)) (194412166)

### WebDriver

#### Resolved Issues

-   Fixed an issue on macOS where Take Screenshot could capture the page from before the most recent change, such as right after Element Click. ([327024@main](https://commits.webkit.org/327024@main)) (191194717)
-   Fixed WebDriver Set Timeouts and New Session rejecting `null` for the `pageLoad` and `implicit` timeouts. ([327390@main](https://commits.webkit.org/327390@main)) (192872514)
-   Fixed WebDriver Back and Forward skipping history entries added by a page from script, and history traversals not returning when only a frame navigates. ([328207@main](https://commits.webkit.org/328207@main)) (193352865)
-   Fixed child frames restored from the back/forward cache getting new browsing context IDs in WebDriver. ([327480@main](https://commits.webkit.org/327480@main)) (193363922)

### WebGPU

#### New Features

-   Added support for the WGSL `buffer_view` language extension. ([328782@main](https://commits.webkit.org/328782@main)) (193754781)
-   Added support for the WGSL `immediate_address_space` language extension, `setImmediates()`, and `GPUSupportedLimits.maxImmediateSize`. ([328829@main](https://commits.webkit.org/328829@main)) (193754993)
-   Added support for the WGSL `texture_and_sampler_let`, `uniform_buffer_standard_layout`, and `fragment_depth` language extensions, and increased the maximum combined size of function and private variables from 8 KB to 32 KB. ([328389@main](https://commits.webkit.org/328389@main)) (193894339)
-   Added support for the WGSL `linear_indexing` language extension. ([328412@main](https://commits.webkit.org/328412@main)) (193894369)
-   Added support for the WGSL `swizzle_assignment` language extension. ([328514@main](https://commits.webkit.org/328514@main)) (193894394)

#### Resolved Issues

-   Fixed `navigator.gpu` never providing an adapter that can create devices again after the GPU process exits. ([327008@main](https://commits.webkit.org/327008@main)) (192507627)
-   Fixed `importExternalTexture()` failing when called more than once on the same video element. ([327231@main](https://commits.webkit.org/327231@main)) (192700800)
-   Fixed slow WebGPU performance when interleaving `writeBuffer()` and `createBindGroup()` calls, clearing textures, and performing strided buffer copies. ([327975@main](https://commits.webkit.org/327975@main)) (192711300)
-   Fixed `drawIndexed()` with triangle-strip or line-strip topology rendering nothing when the pipeline has no per-vertex buffer. ([327391@main](https://commits.webkit.org/327391@main)) (193107266)
-   Fixed WebGPU render bundle replay with dynamic offsets and `frag_depth` producing incorrect results on Intel-based Macs. ([328680@main](https://commits.webkit.org/328680@main)) (193234015)
-   Fixed `uncapturederror` events being dropped when many errors are generated in quick succession, and fired them in order. ([327739@main](https://commits.webkit.org/327739@main)) (193460335)
-   Fixed WebGPU promises being settled ahead of earlier queued WebGPU tasks, such as `uncapturederror` events, so they now resolve in the order specified. ([327683@main](https://commits.webkit.org/327683@main)) (193501408)
-   Fixed video frames of extended range WebGPU canvases being clamped before conversion to sRGB. ([328278@main](https://commits.webkit.org/328278@main)) (193738311)
-   Fixed WebGPU validation of texture views created from destroyed textures and of buffer mapping, exposed `GPUPipelineError` to workers, and improved conformance of 4:2:0 external video textures. ([328856@main](https://commits.webkit.org/328856@main)) (193754776)
-   Fixed extra pixels being drawn with indexed draws when the viewport changes within a single render pass. ([328248@main](https://commits.webkit.org/328248@main)) (193755046)
-   Fixed `GPUDevice` and `GPUAdapter` being permanently lost after about three seconds of queued GPU work. ([328314@main](https://commits.webkit.org/328314@main)) (193996256)

### WebKit API

#### Resolved Issues

-   Fixed SwiftUI `WebView` on macOS beeping on every Find Next when the page has more than one match. ([327969@main](https://commits.webkit.org/327969@main)) (192827361)

### WebRTC

#### Resolved Issues

-   Fixed `MediaStreamTrack.getSettings()` to expose only a restricted set of properties once the track has ended. ([327603@main](https://commits.webkit.org/327603@main)) (169617372)
-   Fixed WebRTC connections failing when an mDNS name registered with an IPv4 address was resolved with an IPv6 address. ([326983@main](https://commits.webkit.org/326983@main)) (192857790)
-   Fixed `RTCRtpSender` `maxFramerate` not being respected for canvas capture and `VideoTrackGenerator` sources. ([327301@main](https://commits.webkit.org/327301@main)) (192878777)
-   Fixed a captured tab not being reported as visible when it is in the background. ([327837@main](https://commits.webkit.org/327837@main)) (193680484)