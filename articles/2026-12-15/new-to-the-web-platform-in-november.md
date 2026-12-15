---
title: "New to the web platform in November"
source: "https://web.dev/blog/web-platform-11-2026?hl=en"
publishedDate: "2026-12-14"
category: "web-standards"
feedName: "web.dev"
---

Discover some of the interesting features that have landed in stable and beta web browsers during November 2026.

![Jeremy Wagner](https://web.dev/images/authors/jlwagner-v7.jpg)

Published: December 14, 2026

## Stable browser releases

[Chrome 157](https://chromestatus.com/release-notes/157), [Chrome 158](https://chromestatus.com/release-notes/158), [Firefox 160](https://developer.mozilla.org/docs/Mozilla/Firefox/Releases/160), and [Firefox 161](https://developer.mozilla.org/docs/Mozilla/Firefox/Releases/161) released to stable during November 2026. There was no new Safari stable release this month. This post looks at the new features landing across browsers, including media element pseudo-classes and the CSS Typed Object Model API reaching Baseline Newly available.

### Media element pseudo-classes become Baseline

Chrome 158 adds support for the media element state pseudo-classes: [`:playing`](https://developer.mozilla.org/docs/Web/CSS/Reference/Selectors/:playing), [`:paused`](https://developer.mozilla.org/docs/Web/CSS/Reference/Selectors/:paused), [`:seeking`](https://developer.mozilla.org/docs/Web/CSS/Reference/Selectors/:seeking), [`:buffering`](https://developer.mozilla.org/docs/Web/CSS/Reference/Selectors/:buffering), [`:stalled`](https://developer.mozilla.org/docs/Web/CSS/Reference/Selectors/:stalled), [`:muted`](https://developer.mozilla.org/docs/Web/CSS/Reference/Selectors/:muted), and [`:volume-locked`](https://developer.mozilla.org/docs/Web/CSS/Reference/Selectors/:volume-locked).

These pseudo-classes match `<audio>` and `<video>` elements based on their current playback and volume state, so you can style custom media indicators directly in CSS without wiring up JavaScript event listeners just to toggle classes:

```
video:buffering {
  opacity: 0.7;
}

video:muted {
  outline: 2px solid var(--muted-accent);
}
```

Media element pseudo-classes are a focus area in Interop 2026. With Chrome 158 joining Firefox and Safari, they are now Baseline Newly available.

### The CSS Typed Object Model API becomes Baseline

Firefox 161 adds support for the [CSS Typed Object Model API](https://developer.mozilla.org/docs/Web/API/CSS_Typed_OM_API), along with [CSS numeric factory functions](https://developer.mozilla.org/docs/Web/API/CSS/factory_functions_static) such as `CSS.px()` and `CSS.em()`.

Instead of reading and writing CSS values as strings, the CSS Typed Object Model exposes them as typed JavaScript objects through [`Element.computedStyleMap()`](https://developer.mozilla.org/docs/Web/API/Element/computedStyleMap) and [`HTMLElement.attributeStyleMap`](https://developer.mozilla.org/docs/Web/API/HTMLElement/attributeStyleMap):

```
const card = document.querySelector('.card');
card.attributeStyleMap.set('margin-top', CSS.px(24));

const margin = card.computedStyleMap().get('margin-top');
console.log(margin.value, margin.unit); // 24, "px"
```

Note that the color value interfaces, such as `CSSColorValue` and `CSSRGB`, are not yet supported in any browser. With Firefox 161 joining Chrome and Safari, the CSS Typed Object Model API and CSS numeric factory functions are now Baseline Newly available.

### The `random()` CSS function in Firefox

Firefox 161 ships the [`random()`](https://developer.mozilla.org/docs/Web/CSS/Reference/Values/random) CSS function, bringing core support across all three major browser engines alongside Chrome and Safari.

The `random()` function generates a random numeric value within a minimum and maximum range, with an optional step increment. You can also pass an optional `<random-key>` parameter to share a generated base value across properties or elements.

### The `text-decoration-inset` CSS property in Chrome

Chrome 157 adds support for the [`text-decoration-inset`](https://developer.mozilla.org/docs/Web/CSS/Reference/Properties/text-decoration-inset) CSS property, joining Firefox.

This property controls how far underlines, overlines, and line-through decorations are inset from or extended beyond text run edges. It accepts `auto`, `<length>`, and `<percentage>` values in one-value or two-value syntax to set start and end offsets independently, helping you adjust decoration spacing or create reveal effects using native text decorations.

### Custom strings for the `text-overflow` property in Chrome

Chrome 157 adds support for a `<string>` value in the [`text-overflow`](https://developer.mozilla.org/docs/Web/CSS/Reference/Properties/text-overflow) CSS property, joining Firefox.

Instead of being limited to `clip` or `ellipsis`, you can provide a custom string—for example, `"(more)"`—to indicate when inline text is clipped.

### Updates to `position-visibility` in Chrome

Chrome 157 ships the `anchor-valid` and `anchor-visible` values for the [`position-visibility`](https://developer.mozilla.org/docs/Web/CSS/Reference/Properties/position-visibility) CSS property, following the CSS Working Group rename from the plural `anchors-valid` and `anchors-visible` keywords.

The `anchor-valid` value hides an anchor-positioned element when its default anchor doesn't resolve, while `anchor-visible` hides the element when its anchor is scrolled out of view or clipped. Chrome 157 keeps the plural keywords as deprecated aliases for now.

### More CSS updates in Chrome and Firefox

Chrome 158 and Firefox 161 introduce several additional CSS capabilities:

-   Chrome 158 adds the `::highlight(*)` universal selector for the [`::highlight()`](https://developer.mozilla.org/docs/Web/CSS/Reference/Selectors/::highlight) pseudo-element, matching all custom highlights regardless of name. Because `*` contributes zero specificity, declarations inside `::highlight(*)` act as base styles that rules targeting specific named highlights can override.
-   Chrome 158 adds the `flow-start` and `flow-end` alignment keywords as value aliases for `flex-start` and `flex-end`, supporting logical alignment in layout modes such as CSS Grid Lanes when placement is reversed.
-   Firefox 161 updates the [`var()`](https://developer.mozilla.org/docs/Web/CSS/Reference/Values/var), [`attr()`](https://developer.mozilla.org/docs/Web/CSS/Reference/Values/attr), and [`env()`](https://developer.mozilla.org/docs/Web/CSS/Reference/Values/env) CSS functions to accept nested arbitrary substitution functions in their first parameter—for example, `var(attr(data-theme-prop type(<custom-ident>)))` and `env(var(--safe-area-block-start))`.

**`flow-start` alignment keyword**

### Compression Dictionary Transport in Firefox

Firefox 161 adds support for [Compression Dictionary Transport](https://developer.mozilla.org/docs/Web/HTTP/Guides/Compression_dictionary_transport), joining Chrome.

A server can mark a response as a shared compression dictionary using the [`Use-As-Dictionary`](https://developer.mozilla.org/docs/Web/HTTP/Reference/Headers/Use-As-Dictionary) HTTP header. On matching future requests, the browser advertises stored dictionaries with the [`Available-Dictionary`](https://developer.mozilla.org/docs/Web/HTTP/Reference/Headers/Available-Dictionary) request header, allowing the server to compress responses against that dictionary using the `dcb` (Brotli) or `dcz` (Zstandard) [`Content-Encoding`](https://developer.mozilla.org/docs/Web/HTTP/Reference/Headers/Content-Encoding) values. This can substantially reduce transfer sizes for versioned resources that change little between releases, such as JavaScript bundles.

### HTML `<install>` element and the Web Install API

Chrome 158 ships both the declarative [`<install>`](https://developer.mozilla.org/docs/Web/HTML/Reference/Elements/install) HTML element and the imperative [`navigator.install()`](https://developer.mozilla.org/docs/Web/API/Navigator/install) method from the Web Install API.

Both let a website trigger a browser-managed installation prompt for a web app—either for the current site or for another origin—using a manifest URL and an optional manifest ID. This replaces custom `beforeinstallprompt` handling with a consistent, built-in installation flow.

**`<install>` element**

**`navigator.install()` method**

### HTML-in-canvas in Chrome

Chrome 157 introduces HTML-in-canvas, providing new primitives for customizing how HTML content is rendered inside a `<canvas>` element. It adds layout management, drawing capabilities, rendering events for DOM-to-canvas synchronization, and geometry update primitives for canvas-to-DOM synchronization.

### Positional HTML insertion and streaming methods in Chrome

Chrome 157 adds a new set of dynamic HTML insertion methods on `Element` that sanitize markup by default and replace `insertAdjacentHTML()`: [`beforeHTML()`](https://developer.mozilla.org/docs/Web/API/Element/beforeHTML), [`afterHTML()`](https://developer.mozilla.org/docs/Web/API/Element/afterHTML), [`appendHTML()`](https://developer.mozilla.org/docs/Web/API/Element/appendHTML), [`prependHTML()`](https://developer.mozilla.org/docs/Web/API/Element/prependHTML), and [`replaceWithHTML()`](https://developer.mozilla.org/docs/Web/API/Element/replaceWithHTML).

Chrome 157 also adds streaming HTML parsing methods (`streamHTML()`, `streamAppendHTML()`, and their unsafe counterparts) that return a `WritableStream`, adds the `runScripts` option to [`Element.setHTMLUnsafe()`](https://developer.mozilla.org/docs/Web/API/Element/setHTMLUnsafe), and adds `createParserOptions` support for Trusted Types.

**Positional HTML insertion**

**Streaming HTML insertion**

### WebTransport updates across Chrome and Firefox

November brings a broad set of [`WebTransport`](https://developer.mozilla.org/docs/Web/API/WebTransport) updates across Chrome 158, Firefox 160, and Firefox 161:

-   **Graceful draining and reliability attributes**: Chrome 158 adds [`WebTransport.draining`](https://developer.mozilla.org/docs/Web/API/WebTransport/draining) (a promise that resolves when a server signals that a session is retiring), [`WebTransport.reliability`](https://developer.mozilla.org/docs/Web/API/WebTransport/reliability), and [`WebTransport.supportsReliableOnly`](https://developer.mozilla.org/docs/Web/API/WebTransport/supportsReliableOnly_static). Joining Firefox and Safari, these properties are now supported across all major browsers.
-   **Anticipated concurrent incoming streams**: Both Chrome 158 and Firefox 161 add [`anticipatedConcurrentIncomingUnidirectionalStreams`](https://developer.mozilla.org/docs/Web/API/WebTransport/anticipatedConcurrentIncomingUnidirectionalStreams) and [`anticipatedConcurrentIncomingBidirectionalStreams`](https://developer.mozilla.org/docs/Web/API/WebTransport/anticipatedConcurrentIncomingBidirectionalStreams) along with their constructor options, letting applications hint at expected server stream concurrency. Together with Safari, these options are now supported across all major browsers.
-   **Handshake headers and datagram stream updates**: Firefox 160 adds the [`headers`](https://developer.mozilla.org/docs/Web/API/WebTransport/WebTransport#headers) constructor option and [`WebTransport.responseHeaders`](https://developer.mozilla.org/docs/Web/API/WebTransport/responseHeaders) (joining Chrome), replaces the removed non-standard `incomingHighWaterMark` and `outgoingHighWaterMark` properties with [`incomingMaxBufferedDatagrams`](https://developer.mozilla.org/docs/Web/API/WebTransportDatagramDuplexStream/incomingMaxBufferedDatagrams) and [`outgoingMaxBufferedDatagrams`](https://developer.mozilla.org/docs/Web/API/WebTransportDatagramDuplexStream/outgoingMaxBufferedDatagrams), adds the [`datagramsReadableType`](https://developer.mozilla.org/docs/Web/API/WebTransport/WebTransport#datagramsreadabletype) option for `ReadableStreamBYOBReader` byte-stream reading, and updates [`WebTransport.exportKeyingMaterial()`](https://developer.mozilla.org/docs/Web/API/WebTransport/exportKeyingMaterial) to require `context` and accept an `outputLength` argument.

**`WebTransport.draining`**

**Anticipated concurrent incoming streams**

### Local speech recognition in Firefox

Firefox 160 introduces support for the [`SpeechRecognition`](https://developer.mozilla.org/docs/Web/API/SpeechRecognition) interface of the [Web Speech API](https://developer.mozilla.org/docs/Web/API/Web_Speech_API) on desktop platforms.

Firefox processes speech-to-text conversion locally on the user's device in 40 languages without sending audio to a remote server. Cloud recognition and Firefox for Android are not supported.

### Custom clipboard formats in Firefox

Firefox 161 adds support for [custom clipboard formats](https://developer.mozilla.org/docs/Web/API/Clipboard_API#custom_clipboard_formats) in the Async Clipboard API ([`Clipboard.write()`](https://developer.mozilla.org/docs/Web/API/Clipboard/write) and [`Clipboard.read()`](https://developer.mozilla.org/docs/Web/API/Clipboard/read)), joining Chrome.

Custom formats use a MIME type prefixed with `"web "`—for example, `"web text/x-my-format"`—and can only be read by pages that share the same origin as the page that wrote them.

### The `NavigationTransition.to` property in Firefox

Firefox 161 adds the [`NavigationTransition.to`](https://developer.mozilla.org/docs/Web/API/NavigationTransition/to) property in the [Navigation API](https://developer.mozilla.org/docs/Web/API/Navigation_API), joining Chrome.

This property returns the [`NavigationDestination`](https://developer.mozilla.org/docs/Web/API/NavigationDestination) for an ongoing navigation, allowing code outside a `navigate` event handler—such as a `navigateerror` listener—to inspect where the navigation is headed.

### Global Privacy Control in Chrome

Chrome 157 adds support for Global Privacy Control for eligible users. When a user enables the privacy setting, Chrome appends the [`Sec-GPC: 1`](https://developer.mozilla.org/docs/Web/HTTP/Reference/Headers/Sec-GPC) HTTP request header to outgoing requests and sets [`navigator.globalPrivacyControl`](https://developer.mozilla.org/docs/Web/API/Navigator/globalPrivacyControl) to `true`, joining Firefox so websites can detect opt-out requests programmatically.

### SVG updates in Chrome and Firefox

Both Chrome 158 and Firefox 161 expand SVG capabilities:

-   Chrome 158 adds support for the [`side`](https://developer.mozilla.org/docs/Web/SVG/Reference/Attribute/side) attribute on SVG `<textPath>` elements (joining Firefox), letting you set `side="right"` to reverse the direction text follows along a path without reversing the path data. This release also applies [`object-fit`](https://developer.mozilla.org/docs/Web/CSS/Reference/Properties/object-fit) and [`object-position`](https://developer.mozilla.org/docs/Web/CSS/Reference/Properties/object-position) to SVG documents embedded in `<object>` and `<embed>` elements.
-   Firefox 161 adds support for the [`referrerpolicy`](https://developer.mozilla.org/docs/Web/SVG/Reference/Attribute/referrerpolicy) attribute on SVG `<image>`, `<script>`, and `<feImage>` elements (along with `SVGImageElement.referrerPolicy`, `SVGScriptElement.referrerPolicy`, and `SVGFEImageElement.referrerPolicy`), joining Chrome for attribute support on `<image>` to control referrer information on resource fetches.

**SVG `<textPath>` `side` attribute**

**SVG `<image>` `referrerpolicy` attribute**

### The `focus-without-user-activation` Permissions Policy directive in Chrome

Chrome 158 adds the `focus-without-user-activation` directive for the [`Permissions-Policy`](https://developer.mozilla.org/docs/Web/HTTP/Reference/Headers/Permissions-Policy) HTTP response header and `<iframe>` `allow` attribute.

When denied for an embedded frame, programmatic focus changes—including `element.focus()`, `autofocus`, `window.focus()`, and the focusing steps for dialogs and popovers—are blocked unless that frame has transient user activation or already holds focus within its subtree. User-initiated focus such as clicking or tabbing is unaffected.

### Long Animation Frames style and layout duration in Chrome

Chrome 157 extends the [`PerformanceLongAnimationFrameTiming`](https://developer.mozilla.org/docs/Web/API/PerformanceLongAnimationFrameTiming) interface with `styleDuration` and `forcedStyleDuration` measurements, helping you distinguish style and layout work when diagnosing long animation frames.

### `OfflineAudioContext` incremental rendering in Chrome

Chrome 158 adds incremental rendering to [`OfflineAudioContext`](https://developer.mozilla.org/docs/Web/API/OfflineAudioContext), allowing audio graphs to be processed in chunks rather than allocating the entire output buffer up front. This lowers memory requirements when processing large amounts of audio data.

### Language Detector API and WebHID on Chrome for Android

Chrome brings two existing desktop APIs to Chrome for Android:

-   Chrome 157 exposes the [`LanguageDetector`](https://developer.mozilla.org/docs/Web/API/LanguageDetector) built-in AI API on Android, allowing web apps to detect text languages locally without calling cloud endpoints.
-   Chrome 158 brings the [WebHID API](https://developer.mozilla.org/docs/Web/API/WebHID_API) to Android 17 (API level 37) and later, enabling web apps to communicate with Human Interface Devices over USB and Bluetooth.

**`LanguageDetector` API**

**WebHID API**

### More API and platform updates

Several other API and compatibility updates landed across Chrome 157, Firefox 160, and Firefox 161:

-   **`ProgressEvent` in service workers**: Chrome 157 exposes [`ProgressEvent`](https://developer.mozilla.org/docs/Web/API/ProgressEvent) in service workers, joining Firefox and Safari for full worker support.
-   **CORS enforcement for Background Fetch**: Chrome 157 enforces Cross-Origin Resource Sharing (CORS) on [Background Fetch API](https://developer.mozilla.org/docs/Web/API/Background_Fetch_API) requests so they follow the same security policies as standard `fetch()` requests.
-   **WebRTC key frame requests**: Firefox 161 adds the optional [`setParameterOptions`](https://developer.mozilla.org/docs/Web/API/RTCRtpSender/setParameters#setparameteroptions) parameter to [`RTCRtpSender.setParameters()`](https://developer.mozilla.org/docs/Web/API/RTCRtpSender/setParameters), joining Chrome so senders can request an encoder key frame while updating encoding parameters.
-   **Web Bluetooth and WebGPU in Chrome 157**: Chrome 157 makes [`BluetoothRemoteGATTServer`](https://developer.mozilla.org/docs/Web/API/BluetoothRemoteGATTServer) inherit from `EventTarget` for dispatching connection-level events, and adds 64-bit atomic minimum and maximum operations on `atomic<vec2u>` in WebGPU shading language (`atomic-vec2u-min-max`).
-   **Compatibility and media updates in Firefox 160**: Firefox 160 supports the legacy `::-webkit-input-placeholder` pseudo-element as an alias of [`::placeholder`](https://developer.mozilla.org/docs/Web/CSS/Reference/Selectors/::placeholder), removes the non-standard `MozScrolledAreaChanged` event from web content, and adds Matroska playback support for FLAC, MP3, and PCM audio.

**`ProgressEvent` worker support**

**`RTCRtpSender.setParameters()` encoding options**

## Beta browser releases

Beta browser versions give you a preview of things that will be in the next stable version of the browser. It's a great time to test new features, or removals, that could impact your site before the world gets that release. New betas are [Chrome 159](https://chromestatus.com/release-notes/159), [Chrome 160](https://chromestatus.com/release-notes/160), [Firefox 163](https://developer.mozilla.org/docs/Mozilla/Firefox/Releases/163), and [Safari 27.3](https://developer.apple.com/documentation/safari-release-notes/safari-27_3-release-notes).

Chrome 159 beta adds `AccentColor` and `AccentColorText` alignment with `accent-color`, scroll snap propagation for single-axis scroll containers, `CSSImportRule.styleSheet` returning `null` when no stylesheet is attached, and background layer count independence for `background-*` longhands. It also includes the `javascriptURLs` option in the HTML Sanitizer API, cross-origin iframe prerendering using `Supports-Loading-Mode`, `SpeechRecognitionResult` timestamps (`speechStartTime` and `speechEndTime`), promise-returning `MediaSession.setMicrophoneActive()` and `setCameraActive()`, and WebTransport additions covering `datagramsReadableType`, writable datagram streams with prioritization, `congestionControl`, `exportKeyingMaterial()`, and `WebTransportReceiveStream`.

Chrome 160 beta introduces the CSS `corner` shorthand and per-corner and edge sub-shorthands, `CSSPseudoElement.selectorText`, and regular expression buffer boundary escapes (`\A`, `\z`, and `\Z`). It also adds Canvas 2D high dynamic range `toneMapping` and enhanced `TextMetrics`, an icon-only `displayhint` attribute for `<camera>`, `<microphone>`, and `<geolocation>` capability elements, `samplingMode` presets for the Prompt API, a shared `MessagePort` for `AudioWorklet`, `WebTransport.getStats()`, `WebTransportError` serialization, and `BluetoothRemoteGATTServer.maxWriteWithoutResponseSize`. Chrome 160 beta also removes the non-standard `RTCPeerConnection.createDTMFSender()` method.

Firefox 163 beta adds the CSS `ident()` arbitrary substitution function, OpenType `avar2` variable font rendering (`tech(variations-avarv2)`), `IntersectionObserver.delay`, actual pointer coordinates on `drag` events, `AudioWorkletGlobalScope.performance`, WebGPU `texture-component-swizzle`, restored user activation after `getDisplayMedia()` starts screen sharing, and `crossorigin` support for stylesheets loaded with the HTTP `Link` header.

Safari 27.3 beta is a substantial update. CSS additions include `@function` custom functions, `if()`, `ident()`, `inherit()`, `random-item()`, `calc-mix()`, `attr()`, `corner-shape`, `text-decoration-inset`, `text-overflow: <string>`, `hyphenate-limit-chars`, unprefixed `user-select` and `hyphenate-limit-lines`, `object-view-box`, `@supports at-rule(...)` and `named-feature()`, `HighlightRegistry.highlightsFromPoint()`, and `sibling-index()` and `sibling-count()` in container queries. HTML and JavaScript additions include `headingoffset` and `headingreset`, `popover="hint"`, `interactive-widget` in the viewport `<meta>` element, `Origin-Agent-Cluster`, `Temporal`, Explicit Resource Management (`Symbol.dispose`), `import defer`, text module imports, and new `Iterator` helpers (`zip()`, `zipKeyed()`, `chunks()`, `windows()`, `join()`, and `includes()`). Web API and media additions include streaming request bodies in `fetch()`, `NavigationTransition.to` and navigation precommit handlers, `QuotaExceededError`, close watchers and `closedby` on `<dialog>`, IndexedDB `getAllRecords()`, the WebCodecs `ImageDecoder` API, WebGPU subgroups, and WebAssembly Memory64 and relaxed SIMD. Safari 27.3 beta also introduces Adaptive Dark Mode (with opt-out using `color-scheme: only light`) and network throttling in Web Inspector.