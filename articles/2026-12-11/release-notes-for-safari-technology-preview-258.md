---
title: "Release Notes for Safari Technology Preview 258"
source: "https://webkit.org/blog/18658/release-notes-for-safari-technology-preview-258/"
publishedDate: "2026-12-10"
category: "web-standards"
feedName: "WebKit Blog"
---

[Safari Technology Preview](https://webkit.org/blog/6017/introducing-safari-technology-preview/) Release 258 is now [available for download](https://developer.apple.com/safari/resources/) for macOS Golden Gate and macOS Tahoe. If you already have Safari Technology Preview installed, you can update it in System Settings under General → Software Update.

This release includes WebKit changes between: [326097@main…326863@main](https://github.com/WebKit/WebKit/compare/8156ba68efabb4974a94857b1e72e056a51a02bc...eb7477cbe05f7f0486ff7f9bc2b790d53fd2ad86).

### Accessibility

#### Resolved Issues

-   Fixed an issue where the accessible name computed from content of an element with `display: contents` stopped at its first child that generates a separate box. ([326427@main](https://commits.webkit.org/326427@main)) (192073630)

### Animations

#### Resolved Issues

-   Fixed an issue where content, such as the Apple logo on apple.com, could flash when a page loads. ([326272@main](https://commits.webkit.org/326272@main)) (192093271)
-   Fixed an issue where scroll-driven animations snapped to the wrong timeline when `timeline-scope` was used on nested elements. ([326297@main](https://commits.webkit.org/326297@main)) (192178200)
-   Fixed an issue where opacity animations stopped advancing inside `::view-transition-new(root)` during a view transition. ([326317@main](https://commits.webkit.org/326317@main)) (192194820)

### CSS

#### New Features

-   Added support for `background-clip: text border-area`. ([326240@main](https://commits.webkit.org/326240@main)) (139394526)
-   Added support for the `integrity()` CSS URL request modifier. ([326537@main](https://commits.webkit.org/326537@main)) (192593458)
-   Added support for `white-space-trim: discard-inner` on block containers. ([326772@main](https://commits.webkit.org/326772@main)) (192688807)
-   Added support for the `half-border-box` reference box. ([326824@main](https://commits.webkit.org/326824@main)) (192714680)
-   Added support for request URL modifiers on `@import`. ([326720@main](https://commits.webkit.org/326720@main)) (192737287)
-   Added support for CSS URL Request Modifiers on SVG filter URLs. ([326774@main](https://commits.webkit.org/326774@main)) (192775463)

#### Resolved Issues

-   Fixed the `rec2020` color space to use the updated transfer functions with 2.4 gamma. ([326275@main](https://commits.webkit.org/326275@main)) (180138801)
-   Fixed collapsed table borders not being painted when CSS `zoom` makes them thinner than about half a CSS pixel. ([326241@main](https://commits.webkit.org/326241@main)) (188698834)
-   Fixed an issue where the scroll position shifted when a block inside a size query container was pinned and emptied. ([326257@main](https://commits.webkit.org/326257@main)) (190550308)
-   Fixed spurious chroma when converting low-lightness colors from Lab to XYZ. ([326316@main](https://commits.webkit.org/326316@main)) (191013237)
-   Fixed `line-clamp: auto` being unable to clamp between nested sibling blocks. ([326379@main](https://commits.webkit.org/326379@main)) (191345699)
-   Fixed a flex item containing a percentage-sized `<svg>` inside an `aspect-ratio` box being sized larger than its content. ([326112@main](https://commits.webkit.org/326112@main)) (191625502)
-   Fixed CSS `zoom` on `<iframe>` elements to apply as layout zoom instead of a scale transform. ([326415@main](https://commits.webkit.org/326415@main)) (191705237)
-   Fixed `FontFaceSet.check()` incorrectly returning `true` for a font face that failed to load. ([326718@main](https://commits.webkit.org/326718@main)) (191823160)
-   Fixed positioning of out-of-flow boxes relative to their inline box containing block in both axes. ([326189@main](https://commits.webkit.org/326189@main)) (191855262)
-   Fixed the anchor rect for anchors inside a block within an inline containing block. ([326269@main](https://commits.webkit.org/326269@main)) (191873075)
-   Fixed a lone negative `calc()` as a ratio making `(aspect-ratio > calc(-1))` evaluate as unknown. ([326111@main](https://commits.webkit.org/326111@main)) (191932768)
-   Fixed the location of out-of-flow boxes inside a relatively positioned inline box, which affected multi-column layout, hit testing, `anchor()`, and `scrollIntoView()`. ([326153@main](https://commits.webkit.org/326153@main)) (192174519)
-   Fixed `CSSKeyframesRule.cssText` to serialize CSS-wide keyword and `none` names as strings. ([326525@main](https://commits.webkit.org/326525@main)) (192203115)
-   Fixed `@page` rules to inherit from the root element. ([326238@main](https://commits.webkit.org/326238@main)) (192206700)
-   Fixed `@import` with a false `supports()` condition to not fetch the stylesheet. ([326678@main](https://commits.webkit.org/326678@main)) (192207102)
-   Fixed `text-overflow` strings to convert each sequence of forced line breaks to a single space. ([326188@main](https://commits.webkit.org/326188@main)) (192287248)
-   Fixed `scroll-timeline-name` to take precedence over `view-timeline-name` when both define the same timeline name. ([326283@main](https://commits.webkit.org/326283@main)) (192360440)
-   Fixed flex items to apply their `box-sizing` when resolving a percentage cross size. ([326298@main](https://commits.webkit.org/326298@main)) (192363371)
-   Fixed percentage padding on a grid item to resolve against its grid area instead of the grid container width. ([326435@main](https://commits.webkit.org/326435@main)) (192393713)
-   Fixed `text-wrap-style: balance` to account for the block ellipsis when used with `line-clamp`. ([326374@main](https://commits.webkit.org/326374@main)) (192441414)
-   Fixed a regression where a percentage `-webkit-text-size-adjust` compounded through inherited font sizes. ([326500@main](https://commits.webkit.org/326500@main)) (192484930)
-   Fixed a `line-clamp` block ellipsis that overflows its line to count as scrollable overflow. ([326487@main](https://commits.webkit.org/326487@main)) (192500946)
-   Fixed grid lanes layout moving a track’s running position backward when an item has negative margins larger than its size. ([326576@main](https://commits.webkit.org/326576@main)) (192512389)
-   Fixed the min-content width of a row grid lanes container so it is no longer smaller than the items laid out in it. ([326679@main](https://commits.webkit.org/326679@main)) (192524152)
-   Fixed an orthogonal subgrid checking the wrong axis of its grid lanes parent. ([326797@main](https://commits.webkit.org/326797@main)) (192634472)
-   Fixed `white-space-trim: discard-inner` trimming the white space around an element that contains only white space. ([326766@main](https://commits.webkit.org/326766@main)) (192688569)
-   Fixed `white-space-trim: discard-inner` on an inline box to discard preserved white space. ([326770@main](https://commits.webkit.org/326770@main)) (192688599)
-   Fixed `-webkit-line-align: edges` snapping lines to the wrong columns of the line grid. ([326773@main](https://commits.webkit.org/326773@main)) (192688921)
-   Fixed line breaking with `white-space-trim` where cached text breaking positions were built without the trimmed white space. ([326771@main](https://commits.webkit.org/326771@main)) (192691660)
-   Fixed `text-box-trim: trim-end` not trimming the last visible line before the clamp point when using `line-clamp`. ([326764@main](https://commits.webkit.org/326764@main)) (192770651)

#### Deprecations

-   Removed the `scroll-snap-margin-*` property aliases, which no other browser supports. ([326745@main](https://commits.webkit.org/326745@main)) (192754946)

### Canvas

#### New Features

-   Added support for CanvasToneMapping, e.g.: `c.getContext("2d", {colorType: "float16", toneMapping: {mode: "extended"}}`. ([330852@main](https://commits.webkit.org/330852@main)) (192324836)

#### Resolved Issues

-   Fixed canvas `fillStyle` and `strokeStyle` set to `"currentColor"` to use the computed `color` of the canvas instead of only its inline style. ([326825@main](https://commits.webkit.org/326825@main)) (135925969)
-   Fixed an issue where an offscreen canvas could occasionally flicker. ([326465@main](https://commits.webkit.org/326465@main)) (192283154)

### Forms

#### Resolved Issues

-   Fixed: Improved performance of inserting form controls by skipping the disabled `fieldset` ancestor walk when no disabled `fieldset` is in the document. ([326184@main](https://commits.webkit.org/326184@main)) (190571173)
-   Fixed a performance regression where inserting many `<option>` elements into a large `<select>` was quadratic and froze page load. ([326507@main](https://commits.webkit.org/326507@main)) (191550106)
-   Fixed `form.elements` and named lookups on a form returning an `<img>` that is no longer associated with that form. ([326755@main](https://commits.webkit.org/326755@main)) (192763033)
-   Fixed dragging the thumb of `<input type="checkbox" switch>` to the other end and back, or releasing outside the switch, being treated as a click. ([326857@main](https://commits.webkit.org/326857@main)) (192786482)
-   Fixed Tab key navigation treating radio buttons with the same name in separate shadow roots as a single group. ([326832@main](https://commits.webkit.org/326832@main)) (192836351)

### HTML

#### Resolved Issues

-   Fixed `<table rules="rows">` drawing the rules on the cells instead of the rows. ([326613@main](https://commits.webkit.org/326613@main)) (109765480)

### JavaScript

#### New Features

-   Added support for non-extensible objects rejecting the addition of private fields and methods, matching the nonextensible-applies-to-private change. ([326602@main](https://commits.webkit.org/326602@main)) (184474484)

#### Resolved Issues

-   Fixed `import` and `export` statements to allow a line break before the `with` clause. ([326169@main](https://commits.webkit.org/326169@main)) (189216527)
-   Fixed `indexOf`, `includes`, and `lastIndexOf` on typed arrays matching an out-of-range double value. ([326597@main](https://commits.webkit.org/326597@main)) (192644555)

### Media

#### Resolved Issues

-   Fixed VP9 video with transparency playing back slowly and with a gray background instead of a transparent one. ([326354@main](https://commits.webkit.org/326354@main)) (131062589)
-   Fixed a regression where seeking into an unbuffered range did not fire `timeupdate` before `waiting`, causing video to pause after tapping the skip back button. ([326381@main](https://commits.webkit.org/326381@main)) (184864486)
-   Fixed native HLS playback where `currentTime` stayed at 0 while the media element was muted or at volume 0. ([326357@main](https://commits.webkit.org/326357@main)) (188319342)
-   Fixed `SourceBuffer.remove()` leaving the first part of the audio buffered when removing the whole buffered range. ([326494@main](https://commits.webkit.org/326494@main)) (188320143)
-   Fixed an issue where HLS playback could fail to start on slow networks. ([326473@main](https://commits.webkit.org/326473@main)) (189995758)
-   Fixed an issue where a volume slider faded out when the mouse moved away during a drag, even though the drag was still active. ([326149@main](https://commits.webkit.org/326149@main)) (190769515)
-   Fixed compositing of WebM video with an alpha channel by copying the alpha plane into the decoded frame. ([326618@main](https://commits.webkit.org/326618@main)) (192100290)
-   Fixed WebCodecs to use the RGB matrix for the sRGB color space. ([326635@main](https://commits.webkit.org/326635@main)) (192191738)
-   Fixed the AV1 libaom encoder to set color space information. ([326385@main](https://commits.webkit.org/326385@main)) (192258277)
-   Fixed media decoding failing when samples precede the first sync sample by skipping those samples instead. ([326425@main](https://commits.webkit.org/326425@main)) (192442095)
-   Fixed: Improved the performance of compositing WebM video with an alpha channel by copying the alpha plane into the decoded frame instead of rendering through CoreImage. ([326618@main](https://commits.webkit.org/326618@main)) (192543078)
-   Fixed decoding of WebM video with a separate alpha stream so the alpha channel is no longer dropped. ([326673@main](https://commits.webkit.org/326673@main)) (192579830)

### Networking

#### Resolved Issues

-   Fixed `<link rel="preload">` to enforce Subresource Integrity, so a preloaded resource is no longer reused when its `integrity` metadata does not match. ([326739@main](https://commits.webkit.org/326739@main)) (90799969)
-   Fixed an issue where a WebSocket created in a worker did not receive new messages while the main thread was blocked. ([326248@main](https://commits.webkit.org/326248@main)) (189180146)
-   Fixed `Available-Dictionary` and `Dictionary-ID` to be treated as forbidden request headers in fetch. ([326603@main](https://commits.webkit.org/326603@main)) (192483187)
-   Fixed the disk cache to keep responses to requests with credentials and without credentials separate. ([326614@main](https://commits.webkit.org/326614@main)) (192555602)

### PDF

#### Resolved Issues

-   Fixed an issue where every other trackpad pinch gesture failed to zoom over a PDF in an `<iframe>`. ([326249@main](https://commits.webkit.org/326249@main)) (188799335)

### Performance

#### Resolved Issues

-   Fixed: Improved paint performance of large tables with collapsed borders. ([326454@main](https://commits.webkit.org/326454@main)) (185995335)
-   Fixed: Improved performance by avoiding unnecessary layout when restyling the shadow content of an image. ([326312@main](https://commits.webkit.org/326312@main)) (191608666)
-   Fixed going back or forward across cross-origin isolation missing the back/forward cache. ([326309@main](https://commits.webkit.org/326309@main)) (191848287)
-   Fixed: Improved hit testing performance by avoiding recomputing a container layer’s clip rects for every child layer. ([326666@main](https://commits.webkit.org/326666@main)) (192027012)
-   Fixed: Improved image rendering performance for unpremultiplied pixel buffers by marking them as straight alpha. ([326564@main](https://commits.webkit.org/326564@main)) (192499065)

### Rendering

#### Resolved Issues

-   Fixed an issue where zooming into an image with an overlay made its shadow appear darker. ([326422@main](https://commits.webkit.org/326422@main)) (189950750)
-   Fixed an issue where pagination did not scroll to the top and left the page stuck at the bottom on tripadvisor.com. ([326219@main](https://commits.webkit.org/326219@main)) (190672426)
-   Fixed synthetic bold text being drawn with double synthetic bold when rendered through a display list. ([326135@main](https://commits.webkit.org/326135@main)) (192038969)
-   Fixed minor image flickering and background content showing through during two-finger pinch zoom. ([326531@main](https://commits.webkit.org/326531@main)) (192310317)
-   Fixed an issue where selected list item bullets were painted with a darker selection highlight than the surrounding text. ([326663@main](https://commits.webkit.org/326663@main)) (192632908)

### SVG

#### Resolved Issues

-   Fixed SVG images in `<img>` losing sharp strokes when an `feDropShadow` filter is applied by enabling CoreGraphics rendering for SVG filters. ([326731@main](https://commits.webkit.org/326731@main)) (165057553)
-   Fixed SVG images to use the device scale factor of the document drawing them, correcting the scaling of filter effects on high-resolution displays. ([326790@main](https://commits.webkit.org/326790@main)) (166320988)
-   Fixed an issue where an SVG pattern fill was drawn with the stroke’s pattern transform after a repaint of an element using `vector-effect: non-scaling-stroke`. ([326450@main](https://commits.webkit.org/326450@main)) (192237083)

### Security

#### Resolved Issues

-   Fixed an issue where Enhanced Security disabled `SharedArrayBuffer`. ([326128@main](https://commits.webkit.org/326128@main)) (190710846)
-   Fixed cross-origin embedder policy checks to only consider the final response of a frame. ([326527@main](https://commits.webkit.org/326527@main)) (192553399)

### Storage

#### Resolved Issues

-   Fixed Cache Storage records written by earlier versions becoming unreadable after a change to the stored response format. ([326574@main](https://commits.webkit.org/326574@main)) (192487196)

### Web API

#### New Features

-   Added support for the `fetchLater()` API and `FetchLaterResult`. ([326776@main](https://commits.webkit.org/326776@main)) (188015546)
-   Added support for `targetRanges` in the `InputEvent` initializer dictionary. ([326561@main](https://commits.webkit.org/326561@main)) (192577409)

#### Resolved Issues

-   Fixed `pointerleave` and mouse boundary events not being dispatched to ancestors when the element under the pointer is removed during event processing. ([326109@main](https://commits.webkit.org/326109@main)) (179407237)
-   Fixed structured cloning of an X25519 `CryptoKey` failing to deserialize. ([326139@main](https://commits.webkit.org/326139@main)) (190955732)
-   Fixed an issue where cookies were not sent for requests from `file:` URL content in apps linked before the 27.2 SDK. ([326543@main](https://commits.webkit.org/326543@main)) (191198794)
-   Fixed `scrollend` firing twice in a scroll-snapped container. ([326155@main](https://commits.webkit.org/326155@main)) (191540318)
-   Fixed navigations that go cross-origin and then same-origin again to no longer expose redirect time. ([326141@main](https://commits.webkit.org/326141@main)) (191814145)
-   Fixed touch event handler counts propagating incorrectly to the parent document when touch event listeners are removed from a document in an iframe. ([326456@main](https://commits.webkit.org/326456@main)) (192434231)
-   Fixed `MessagePort.postMessage()` throwing a `DataCloneError` when transferring its own entangled port. ([326479@main](https://commits.webkit.org/326479@main)) (192439661)
-   Fixed disabled shadow roots to be looked up in the element’s custom element registry. ([326441@main](https://commits.webkit.org/326441@main)) (192459521)
-   Fixed a shadow root’s custom element registry to be null only where the DOM standard specifies. ([326448@main](https://commits.webkit.org/326448@main)) (192463479)
-   Fixed `window.customElements` so each document owns its global custom element registry, including when a window is reused for a new document. ([326482@main](https://commits.webkit.org/326482@main)) (192465026)
-   Fixed adoption of nodes to keep a null custom element registry unless the new parent’s registry is the global one. ([326615@main](https://commits.webkit.org/326615@main)) (192539738)
-   Fixed an issue where documents of the same agent, such as documents with an opaque origin, template contents, or documents created by `DOMParser`, could use a different event loop, delaying microtasks, mutation observers, and `slotchange` events. ([326627@main](https://commits.webkit.org/326627@main)) (192557982)
-   Fixed shadow roots to keep a consistent null custom element registry when they are serialized, cloned, and attached. ([326646@main](https://commits.webkit.org/326646@main)) (192674140)
-   Fixed elements adopted into another document keeping the previous window’s custom element registry instead of using the global registry of their new document. ([326788@main](https://commits.webkit.org/326788@main)) (192690357)
-   Fixed `MessagePort` and `BroadcastChannel` objects that only have a `messageerror` listener being garbage collected. ([326830@main](https://commits.webkit.org/326830@main)) (192695285)
-   Fixed custom element names to allow more characters, matching the current HTML definition. ([326781@main](https://commits.webkit.org/326781@main)) (192758409)
-   Fixed `document.implementation.createHTMLDocument()` to give its document an origin before inserting nodes, so mutation observers on a titled document are no longer notified a task late. ([326821@main](https://commits.webkit.org/326821@main)) (192762248)
-   Fixed `document.importNode()` to accept `DocumentType` nodes. ([326822@main](https://commits.webkit.org/326822@main)) (192807966)
-   Fixed elements adopted into a document without a global custom element registry to get a null registry. ([326851@main](https://commits.webkit.org/326851@main)) (192809216)
-   Fixed cloned and XML-parsed custom elements losing their namespace prefix. ([326823@main](https://commits.webkit.org/326823@main)) (192810064)

#### Deprecations

-   Removed support for the `unload` event. ([326144@main](https://commits.webkit.org/326144@main)) (191974522)

### Web Extensions

#### New Features

-   Added support for extensions to inject content scripts scoped to the page after an `activeTab` permission grant. ([326656@main](https://commits.webkit.org/326656@main)) (135441786)
-   Added support for the `extensionTypes` namespace in Web Extensions, including the types Safari supports such as `ImageFormat`, `RunAt`, and `CSSOrigin`. ([326168@main](https://commits.webkit.org/326168@main)) (192093972)

#### Resolved Issues

-   Fixed `declarativeNetRequest` rules not being applied when Safari is cold-launched. ([326553@main](https://commits.webkit.org/326553@main)) (159613083)
-   Fixed calling `tabs.toggleReaderMode()` on a tab that does not support Reader breaking Reader for that tab after navigating to a supported page. ([326753@main](https://commits.webkit.org/326753@main)) (178635697)
-   Fixed `windows.getAll()` not returning private windows after private browsing access is granted until Safari is restarted. ([326754@main](https://commits.webkit.org/326754@main)) (178656480)
-   Fixed an issue where messages sent with `SFSafariApplication.dispatchMessage` were not delivered to a Safari web extension when the message launched Safari. ([326552@main](https://commits.webkit.org/326552@main)) (187915775)
-   Fixed `browser.runtime.connect()` and `browser.runtime.sendMessage()` failing when called from an iframe in an offscreen document, and cleared tab parameters in `browser.runtime` APIs when there is no tab. ([326411@main](https://commits.webkit.org/326411@main)) (192406356)
-   Fixed `runtime.getPlatformInfo()` to report `arm64` as the architecture on 64-bit ARM, and added `runtime.PlatformArch.ARM64`. ([326752@main](https://commits.webkit.org/326752@main)) (192734251)

### Web Inspector

#### Resolved Issues

-   Fixed the debugger showing a paused page as running after a process-swapping navigation. ([326304@main](https://commits.webkit.org/326304@main)) (191118858)
-   Fixed an issue where resources were not displayed in the sidebar when switching to the Sources tab. ([326831@main](https://commits.webkit.org/326831@main)) (192529186)
-   Fixed the CPU timeline counting JavaScript running in workers as main-thread work. ([326730@main](https://commits.webkit.org/326730@main)) (192629505)
-   Fixed Memory timeline records shifting earlier after exporting and importing a recording. ([326732@main](https://commits.webkit.org/326732@main)) (192629574)
-   Fixed a typo in the maximum memory size tooltip in the Memory timeline. ([326676@main](https://commits.webkit.org/326676@main)) (192629772)
-   Fixed the Memory timeline legend and charts breaking when a memory category is 0 in a sample. ([326735@main](https://commits.webkit.org/326735@main)) (192629777)

### WebAssembly

#### Resolved Issues

-   Fixed `i32x4.relaxed_trunc_f32x4_u` returning `0x80000000` for in-range inputs of 2^31 or greater on x86\_64. ([326649@main](https://commits.webkit.org/326649@main)) (192699344)

### WebDriver

#### New Features

-   Added support for dedicated worker realm lifecycle events in WebDriver BiDi. ([326575@main](https://commits.webkit.org/326575@main)) (167107006)

#### Resolved Issues

-   Fixed Perform Actions to validate the properties of pointer actions and fail with an invalid argument error for invalid values. ([326705@main](https://commits.webkit.org/326705@main)) (192119278)
-   Fixed WebDriver BiDi `browsingContext.handleUserPrompt` to default `accept` to true, honor `userText` for `prompt()` dialogs, and resolve child browsing contexts to their top-level page. ([326285@main](https://commits.webkit.org/326285@main)) (192370938)
-   Fixed Get Element Tag Name to return the element’s qualified name without lowercasing it, such as `linearGradient` for SVG elements. ([326605@main](https://commits.webkit.org/326605@main)) (192648076)
-   Fixed WebDriver BiDi `script.evaluate` to serialize any `WindowProxy` as a window with its browsing context ID, to stop walking other platform objects, and to return an error for deeply nested results instead of failing or never responding. ([326723@main](https://commits.webkit.org/326723@main)) (192738820)

### WebGPU

#### Resolved Issues

-   Fixed `copyExternalImageToTexture()` importing video frames scaled and cropped. ([326563@main](https://commits.webkit.org/326563@main)) (168767001)
-   Fixed `min` and `max` fragment depth not being supported in the render bundle path on Tier 1 devices. ([326480@main](https://commits.webkit.org/326480@main)) (191761533)
-   Fixed `GPUDevice.destroy()` not canceling pending `GPUBuffer.mapAsync()` calls. ([326562@main](https://commits.webkit.org/326562@main)) (191861810)

### WebRTC

#### Resolved Issues

-   Fixed remote video staying at `HAVE_NOTHING` after an initial perfect-negotiation rollback. ([326505@main](https://commits.webkit.org/326505@main)) (191593659)
-   Fixed an issue where video frames could be converted without using the orientation provided by the web process. ([326384@main](https://commits.webkit.org/326384@main)) (192059797)