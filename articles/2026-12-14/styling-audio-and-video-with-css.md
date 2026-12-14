---
title: "Styling <audio> and <video> with CSS"
source: "https://css-tricks.com/styling-audio-video-css/"
publishedDate: "2026-12-11"
category: "css"
feedName: "css-tricks"
author: "Declan Chidlow"
---

We style our pages with CSS, obviously. And we also style our images with CSS. Obvious, once again. But what about styling videos? Or audio? They’re part of our pages just as much as anything else, but styling them becomes not-so-obvious anymore.

When I speak of styling audio and video, I refer to the `<audio>` and `<video>` elements. The options they provide aren’t fantastic, but they do offer some control. They have a `controlslist` attribute that sets what native UI elements are shown, but unfortunately these elements have minimal CSS styling capabilities of their own.

Properties including `border`, `padding`, `margin`, `filter`, `opacity`, and similar can be applied the same as you would with any element. And `object-fit`, `object-position`, and `aspect-ratio` in particular can be really useful for sizing and framing videos. Most properties don’t offer much value, however. For example, it’s possible to invert a video with a CSS filter:

```
video {
  filter: invert(1);
}
```

But now our entire video is inverted. That isn’t great, and we can only get away with it for `<audio>` using the [dark-mode filter trick](https://vale.rocks/micros/20231215-1013):

```
@media (prefers-color-scheme: dark) {
  audio {
    filter: invert(100%) hue-rotate(180deg);
  }
}
```

Filters obviously aren’t optimal any way we cut it. We don’t want the content itself inverted, as this only gives us general control over the whole element and not fine-grained control over the parts that make it up. What if we want to style the components _in_ the element? What if we want the audio or video controls themselves to be themed along our site while leaving the video unharmed? That is, using the native elements. The good news is that it is somewhat possible. However, doing so requires us to descend into the Browser Shadow DOM.

## The Browser Shadow DOM

You’re moving into a land of both shadow and substance, of things and ideas. You’ve just crossed over into… _the Browser Shadow DOM_. Or, was that the Twilight Zone? I can’t recall.

Regardless, the ‘Browser Shadow DOM’, also known as the ‘User-agent Shadow DOM’, contains the structure for elements presented by the browser itself. The Browser Shadow DOM isn’t particularly designed for us to reach into and fiddle with or style. Safari and Firefox once allowed styling the Browser Shadow DOM itself, but those days are over. Now support for fiddling with these elements only remains in Chrome.

I’m afraid we’ll be diving deep into hackiness here, for styling audio and video elements is not what one might call an ‘easy’ or ‘straightforward’ task. To access the Browser Shadow DOM in Chrome, you must tick a checkbox buried within DevTools. To find it, open DevTools, press the settings cog icon in the top right of the panel, then tick ‘User agent shadow DOM’ under the ‘Elements’ header.

![Browser DevTools inspecting an audio player's play button, highlighting input.pause, #shadow-root (user-agent), and WebKit media control styles.](https://css-tricks.com/wp-content/uploads/2026/11/togglin-shadow-dom-setting.png)

With that option enabled, you can now expand the `audio` and `video` elements in your dev tools inspector much like you’d expand any other element with children. Here, you’ll find the hidden DOM nodes that make up the elements themselves. These elements can be targeted and styled much like any other, though we should be under no illusion that they are typical. These are the browser’s elements and we’re merely begrudgingly allowed to style them.

![Browser DevTools Settings under Preferences highlighting the enabled "User agent shadow DOM" checkbox beside a paused audio player.](https://css-tricks.com/wp-content/uploads/2026/11/toggling-shadow-dom-setting.png)

It is important to be aware that the Browser Shadow DOM isn’t really intended for us to style and thus comes with many gotchas. Firstly, as the styles aren’t intended to be overwritten, the specificities of some of the existing styles are high, so making your styles override them can be difficult.

Secondly, it’s a challenge itself to figure out what existing styles are being applied. You can use the styles panel of the inspector, of course, but you can also go straight to the source: the user agent stylesheet, which defines the styles applied by the browser itself.

In Chrome and other Chromium-based browsers, the relevant file is [mediaControls.css](https://source.chromium.org/chromium/chromium/src/+/main:third_party/blink/renderer/modules/media_controls/resources/mediaControls.css). Chrome on Android specifically also has some minimal additional styles in [mediaControls\_Android.css](https://source.chromium.org/chromium/chromium/src/+/main:third_party/blink/renderer/modules/media_controls/resources/mediaControls_Android.css) that are worth keeping in mind.

You’ll notice lots of vendor-prefixed pseudo-elements such as `::-webkit-media-controls-play-button`, which obviously represents the play button. We can target and style its base state directly like this without too much hassle due to the relatively simple user-agent styles:

```
::-webkit-media-controls-play-button {
  background-color: rebeccapurple;
}
```

Just like the play button, other components have their corresponding pseudo-elements, which let us fully style the `<audio>` element:

## Non-Hacky Approaches

To impress again, directly styling the audio and video elements is a brittle approach. There is no guarantee that these elements are not spontaneously altered in an update tomorrow, entirely breaking any styles previously applied to them. It is unlikely that a breaking change comes along, but it is always a risk.

There is a reason that you see such a great number of JavaScript re-implementations of these elements for styling. You can [build your own custom audio player from the ground up](https://css-tricks.com/lets-create-a-custom-audio-player/) using the HTMLMediaElement API, or you can use one of many libraries fit for purpose. The obvious downside to such approaches is the requirement of JavaScript, which [might not always be available](https://piccalil.li/blog/a-handful-of-reasons-javascript-wont-be-available/), and the complexities of managing third-party dependencies. Thankfully, we do have _some_ other control.

### Media Element Pseudo Classes

`:playing`, `:paused`, `:seeking`, `:buffering`, `:stalled`, `:muted`, and `:volume-locked` are recent pseudo classes that allow styling `<audio>` and `<video>` based on state without need for JavaScript. Browser support isn’t 100% just yet, but it is getting there and the degradation is graceful.

We’re still limited in the styling of the actual `<audio>` and `<video>` elements themselves (except in Chrome, where we have the aforementioned Browser Shadow DOM control), but that doesn’t mean there are no uses for these pseudo-classes. For example, we could apply an animated border while the content is loading using `:buffering`. It is a bit hard to simulate buffering, so here is a demo of what that might look like using `:playing`, where a border is applied when the audio is playing:

There are so many possibilities with these pseudo-classes. You could simulate the lights dimming in a theatre by darkening your page when a video is playing, show animated soundwaves when media is playing, create your own custom play button that sits atop a video when paused, or any one of a number of other clever possibilities

### Captions and Subtitles

Captions and subtitles are part of media as much as videos themselves. To show subtitles and captions for videos, we can use the `<track>` element to provide Web Video Text Tracks (WebVTT) files in a `.vtt` file. The web platform has a wonderful native method by which we can style these subtitles and captions, and it comes in the form of the `::cue` pseudo-element. It is the only individual part of a video element that we can target directly.

It is just some basic text, and it obviously must remain legible and accessible. To keep us in check on this, we’re limited to [only a slim pickings of CSS properties](https://developer.mozilla.org/en-US/docs/Web/CSS/Reference/Selectors/::cue#permitted_properties). It is ripe for use in applying different styles based on different speakers or things of that nature.

Check out [Improving Video Accessibility with WebVTT](https://css-tricks.com/improving-video-accessibility-with-webvtt/) for a full guide to WebVTT and how to use `::cue` for styling.

## Wrapping Up

You can style the `<audio>` and `<video>` elements directly in Chrome by descending into the Browser Shadow DOM. This approach functions without JavaScript but requires you to write separate styles for each browser and is subject to being broken by future browser updates. Otherwise you have the new media element pseudo-classes and, alternatively, you can use JavaScript-based methods, either by rolling your own implementation or using an existing library.

None of these methods are perfect, so which you should choose depends on any given project’s needs. A lot of them can be used in a progressive enhancement sense, with experiences being enhanced based on what is available.