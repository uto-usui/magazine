---
title: "A primer on the @starting-style rule?"
source: "https://piccalil.li/blog/a-primer-on-the-starting-style-rule/"
publishedDate: "2026-12-10"
category: "css"
feedName: "Piccalilli"
author: "Felix Graßl"
---

The [`@keyframes` rule](https://developer.mozilla.org/en-US/docs/Web/CSS/Reference/At-rules/@keyframes) has enabled multi-step animations for years. For simple state changes however, it’s better to use the `transition` property, because transitions can be interrupted at any time and revert cleanly. The downside though, is that for elements that are newly added to the DOM or become visible via `display: none`, there’s no initial value, so no transition occurs. This is exactly where [`@starting-style`](https://developer.mozilla.org/en-US/docs/Web/CSS/Reference/At-rules/@starting-style) comes in to help.

It has been a baseline feature since August 2024 and is now available to about [93% of users](https://caniuse.com/mdn-css_at-rules_starting-style). It allows you to design transitions for elements that are initially invisible, because they are added to the DOM via a JavaScript process or had their visibility toggled from `display: none`, for example.

This is possible by defining the styles in a `@starting-style` block, from which the transition then begins.

`@starting-style {   /* your starting styles */ }`

[Advert![Save 35% on all the courses using the code WINTER35](https://piccalil.b-cdn.net/images/ads/winter35-2026-graphical-landscape.png?format=webp)](https://piccalil.li/courses/)

## [How to use](#how-to-use)

There are two different ways to apply the rule in your CSS. Firstly, as its own block that contains the selectors that you’d want to target, much like a media query, or container query:

`@starting-style {   .myselector {     /* your starting styles */   }   /* other selectors */ }`

Or as a block, nested inside your targeted selector:

`.myselector {   /* other styles */   @starting-style {     /* your starting styles */   } }`

It’s important to note that `@starting-style` does not have higher or special specificity calculation. Therefore, it has the same specificity as normal rules. Consequently, the starting styles must either be applied after the final styles or marked with `!important`. Otherwise, the normal styles will take precedence and the transition will not work.

Since the `!important` keyword can lead to unpleasant surprises or hours of debugging as the project progresses, it’s worth [relying on source order](https://piccalil.li/blog/a-primer-on-the-cascade-and-specificity/#the-c-in-css-stands-for-cascade) right from the start. Keep it simple!

`.myselector {   /* CSS Styling */   opacity: 1;   transition: opacity 0.5s;    @starting-style {     opacity: 0; /* wins via source order */   } }`

If you’re already using [Cascade Layers](https://css-tricks.com/css-cascade-layers/) in your project or are slightly familiar with those, you can also solve this cascading issue by putting the starting styles in a layer declared later, provided that the remaining styles are also in a layer.

Here’s the pattern in action:

The list items don’t exist until you click “Add item”, and JavaScript creates them on the fly. Thanks to `@starting-style` , they still fade and slide into place instead of just popping up.

[Advert![Save 35% on all of our courses using the code WINTER35](https://piccalil.b-cdn.net/images/ads/winter35-2026-graphical-landscape.png?format=webp)](https://piccalil.li/courses/)

## [What about fading out?](#what-about-fading-out)

As mentioned above, even elements that are revealed from `display: none` can be animated using `@starting-style`, even though they have no initial value to transition _from_ when they appear.

Things get interesting when they fade out, as `display` cannot be animated smoothly and therefore jumps immediately to `none`. The element disappears before the transition can even begin. The `allow-discrete` keyword helps here: it ensures that `display` changes only at the end of the transition.

`.myselector {   display: none;   opacity: 0;   transition: opacity 0.3s, display 0.3s allow-discrete; }  .myselector.open {   display: block;   opacity: 1;    @starting-style {     opacity: 0;   } }`

`@starting-style` ensures a clean fade-in, while `allow-discrete` ensures a smooth fade-out. Only together do they create a seamless transition in both directions.

## [Why not just use `@keyframes`?](#why-not-just-use-keyframes)

A major advantage of this solution becomes apparent when a transition is interrupted by the user, such as when an interactive element is opened and immediately closed again. In this case, a keyframe animation stops abruptly, the element jumps back to its normal style or to the starting value of the fade-out animation, resulting in a visible jerk.

A transition, on the other hand, reverts from the current point where it was interrupted. If the element was only halfway through fading in, it will fade out again starting exactly from that halfway point. The transition remains smooth in every situation, without any additional JavaScript for the animation itself.

Click the buttons to see the difference. Notice how when you cancel the `@keyframes` animation, regardless of where it is in the timeline, it’ll jump to full opacity, whereas the `transition` version cancels from where it was.

## [Progressive enhancement](#progressive-enhancement)

What happens with browsers that don’t recognize `@starting-style`? Well, it’s actually not that complicated because browsers running on an outdated version or that don’t support this rule just ignore `@starting-style`, thanks to CSS’ declarative nature. The element appears and disappears without animation.

Of course, the [WCAG Accessibility Guidelines](https://www.w3.org/WAI/WCAG22/quickref/) must also be taken into account here. This includes considering users who have enabled reduce motion in their operating system settings, for example, because animations trigger dizziness or nausea for them. The browser does not automatically disable transitions in this case; you have to handle that yourself. However, with the `prefers-reduced-motion` media query, a few lines of code are all it takes:

`@media (prefers-reduced-motion: reduce) {   .myselector {     transition: none;    } }`

This is more relevant for movement-based transitions, rather than fade-in, fade-out transitions though.

## [Wrapping up](#wrapping-up)

With `@starting-style` and `allow-discrete`, CSS fills a gap that previously could only be addressed with `@keyframes` or JavaScript tricks. Just a few lines are all it takes for elements to appear and disappear just as smoothly as they do during any other state transition.

Thanks to progressive enhancement, you can already use this rule without hesitation. In the worst-case scenario, there just won’t be any animation, which is a perfectly good [minimum viable experience](https://piccalil.li/blog/its-about-time-i-tried-to-explain-what-progressive-enhancement-actually-is/#what-is-a-minimum-viable-experience).

**Enjoyed this article?** _You can support us by [leaving a tip](https://opencollective.com/piccalilli/contribute/leave-a-tip-90508/checkout?interval=oneTime&amount=3) via Open Collective_