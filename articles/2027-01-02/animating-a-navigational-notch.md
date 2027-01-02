---
title: "Animating a Navigational “Notch”"
source: "https://blog.master.dev/animating-a-navigational-notch/"
publishedDate: "2027-01-01"
category: "css"
feedName: "Frontend Masters Blog"
author: "Chris Coyier"
---

I see a good bit of “UI Instagram” (and on other social networks, to be fair). It’s a lot of slick little interaction videos, which are often pretty impressive visually and have that smell of _yeah that would never work on a real product_. It’s like how Dribbble used to always be accused of being a showcase of pure aesthetics over true design.

But anyway, it still can be fun. I keep seeing ones where a navigation bar has a rounded out “notch” cut out of it with some other UI element sitting within the notch. Like a navigation “bar” where the notch has a current page indicator in it. When you switch to a different nav item, the whole notch _slides_ over to the newly come current page.

My first thoughts were: _this is kinda awesome looking actually_ lol, and **CSS `border-shape` would be good for this.**

So I popped open Adobe Illustrator and drew a variation of it that I had in mind.

![A tall rounded rectangle outline selected in Adobe Illustrator, with a curved notch cut into the upper right edge and a teal circle sitting in the notch.](https://i0.wp.com/blog.master.dev/wp-content/uploads/2026/12/notch-adobe-illustrator.webp?resize=603%2C1024&quality=80&ssl=1)

When I had my little vector mockup done, some occurred to me that I really liked. We’d only need **one** value: how far down from the top the notch is. All the other points that make up the notch can be calculated from that one position. And if the position is just one value, then animating the notch is also just animating one value, which is the kind of deliciously simple thing I’m attracted to.

## Drawing the Shape

The `border-shape` property in CSS takes the same `shape()` function you might know from `clip-path`, which I’ve [used to carve out tabs](https://blog.master.dev/modern-css-round-out-tabs/) before. The big difference is that `border-shape` [doesn’t clip the stuff _outside_ the shape](https://blog.master.dev/an-angled-tag-five-ways/). That often means borders or shadows, but in our case, our “circle”, the current nav indicator, is going to be tucked into the part we cut away (the “notch”).

[Writing a `shape()`](https://blog.master.dev/shape-a-new-powerful-drawing-syntax-in-css/) is like basically the `d` drawing syntax from SVG ported over to CSS in a very satisfying way. Meaning it takes real units and `calc()` and stuff in a way SVG paths never did. The metaphor “it’s like draving a car” basically works: start here, go straight, take a right. We’ll start at the top left and drive around clockwise:

`.bar {   border: 3px solid black;    border-shape: shape(     from 30px 0,     hline to calc(100% - 30px),     arc to 100% 30px of 30px cw,      /* down to the notch */     vline to 60px,      /* ... the notch ... */      /* ... the rest of the owl 😂 ... */   ); }`Code language: CSS (css)

An `hline` goes sideways, a `vline` goes up or down, and an `arc` is how we’re getting rounded corners. Here’s the whole thing with all the numbers hard-coded in there:

That’s basically what we’re after. The notch has those nice curve-in corners which is the thing that gives it that extra nice UI polish, especially for fellow web designers, and it’s sorta known it’s a hard thing to pull off. Focusing on just the notch here…

`vline to 60px,  curve to calc(100% - 26px) 77px   with 100% 71px / calc(100% - 12px) 74px, curve to calc(100% - 73px) 125.5px   with calc(100% - 52px) 83px / calc(100% - 73px) 91.5px, curve to calc(100% - 26px) 174px   with calc(100% - 73px) 159.5px / calc(100% - 52px) 168px, curve to 100% 191px   with calc(100% - 12px) 177px / 100% 180px,`Code language: CSS (css)

There are _13_ vertical positions in there. If we wanted to move the notch down 10px, we’d have to update all 13 of them, which is silly. Let’s do better.

## The Trick is `by`

The commands in `shape()` come in two flavors: `to` and `by`.

-   `vline to 60px` means “draw to the spot that is 60px from the top.”
-   `vline by 60px` means “draw 60px further than wherever you are right now.”

So if we get _to_ the start of the notch, then draw the entire notch with `by`, the notch has no idea where it is on the bar. Purposefully. It doesn’t need to know.

`/* The only line that knows where the notch goes */ vline to var(--notch-y),  curve by -26px 17px with 0px 11px / -12px 14px, curve by -47px 48.5px with -26px 6px / -47px 14.5px, curve by 47px 48.5px with 0px 34px / 21px 42.5px, curve by 26px 17px with 14px 3px / 26px 6px,  /* Back to absolute positions */ vline to calc(100% - var(--radius)),`Code language: CSS (css)

One value moves the entire notch, and it’s always exactly the same size. After the notch, we go back to a `to` command keep “driving” (to continue the metaphor) to finish the shape.

We do need a little protection, because a notch that slides up into a rounded corner is gonna look busted. That’s a job for `clamp()`:

`.bar {   /* The one value! */   --notch-start: 25%;    --radius: 30px;   --notch-height: 131px;    --notch-y: clamp(     var(--radius),     var(--notch-start),     100% - var(--radius) - var(--notch-height)   ); }`Code language: CSS (css)

That’s some pretty fancy dancing, which is maybe skippable, but I think it’s kinda cool.

Now set `--notch-start` to whatever you want. The circle uses `--notch-y` too, so it comes along for the ride. Drag it around:

There’s one little gotcha in that demo. Give `border-shape` a single shape and it draws the border centered on that path, which I think is rather nice. By default the path is measured against the `half-border-box`. But an absolutely positioned circle is measured against the _padding_ box. Those are a few pixels different, so 25% for one isn’t _quite_ 25% for the other. You can tell `border-shape` which box to use, and then they agree:

`border-shape: shape(...) padding-box;`Code language: CSS (css)

Again, some pretty fancy dancing stuff that isn’t strictly necessary, but ultimately a nice improvement that might avoid some magic numbers down the road.

## Notch Hugging the Circle

Those curves are basically traced from my Illustrator drawing, which is to say: eyeballed. 😬. They look OK, but the gap around the circle isn’t even, and if I change the size of the circle, I’m back to fiddling with curves.

What shape perfectly hugs a circle? _A slightly bigger circle._ Same center, bigger radius. The difference between them is the gap.

Then there’s the bit where the notch flares out to meet the straight edge. I seem to have a thing for [round-outs](https://css-tricks.com/tabs-with-round-out-borders/). Those are just circles too! Here’s the same bar with the circles showing. Pink is the notch, and purple are the round-outs:

Turn off the “Show the circles” above to see how nice the notch ends up looking.

Now the notch is four arcs. Round out, hug, hug, round out, still using the `by` setup for those benefits.

`arc by calc(-1 * var(--out-x)) var(--out-y) of var(--round-out) cw, arc by calc(-1 * var(--in-x)) var(--in-y) of var(--notch-r) ccw, arc by var(--in-x) var(--in-y) of var(--notch-r) ccw, arc by var(--out-x) var(--out-y) of var(--round-out) cw,`Code language: CSS (css)

The round-outs turn clockwise (`cw`) and the hugs turn counter-clockwise (`ccw`). Could the hug be one arc instead of two? Yeah, but then you have to tell it whether to take the `large` or `small` way around, and which one is right depends on your numbers. Two halves always work.

### The Math

We need to know the exact spot where outer (round out) circles and the inner circle touches.

When two circles are touching, the distance between their centers is one radius plus the other radius. Draw a line between those centers and you’ve got the long side of a right triangle. We also know the horizontal side, because we know how far each center is from the edge of the bar. The horizontal side divided by long side is the cosine, and then ol’ Pythagoras gets us the sine.

`.bar {   --circle: 64px;   --gap: 10px;   --round-out: 24px;    --circle-r: calc(var(--circle) / 2);   --notch-r: calc(var(--circle-r) + var(--gap));    /* How far the circle's center is from the edge */   --depth: var(--circle-r);    --cos: calc(     (var(--round-out) - var(--depth)) / (var(--round-out) + var(--notch-r))   );   --sin: sqrt(1 - var(--cos) * var(--cos)); }`Code language: CSS (css)

That stuff is rather complicated (for me) and I definitely used Claude to do it up right. Would Pythagoras and Claude have gotten along? Hard to say honestly. I digress.

Notice we’re dividing a length by a length there and getting a plain number. CSS didn’t used to let you do that! It’s called [typed arithmetic,](https://developer.mozilla.org/en-US/docs/Web/CSS/Guides/Values_and_units/Using_typed_arithmetic) and it’s quite a nice recent improvement to CSS.

With those two numbers, we know how far every arc travels, and how tall the notch ends up being:

`.bar {   --out-x: calc(var(--round-out) * (1 - var(--cos)));   --out-y: calc(var(--round-out) * var(--sin));   --in-x: calc(var(--notch-r) * (1 - var(--cos)));   --in-y: calc(var(--notch-r) * var(--sin));    --notch-height: calc(2 * (var(--out-y) + var(--in-y))); }`Code language: CSS (css)

Because the arcs meet exactly where the circles touch, there’s no kink between them. And now `--circle`, `--gap`, and `--round-out` are real design controls. Make the circle bigger and the notch deals with it.

I dropped the border in that demo, too. With no border, `border-shape` still clips the `background` to the shape, so a solid bar works great, and is closer to what I had in mind originally anyway.

## Animating It

Here’s the payoff. If all our links are the same height, the position of the notch comes down to _which link is active_. So let’s make that the one value:

`.nav {   --notch-start: calc(     var(--links-top) + (var(--active) + 0.5) * var(--link-height) -       var(--notch-height) / 2   ); }`Code language: CSS (css)

If `--active` is `0`, that’s the first link. If it’s `3`, that’s the fourth link. If it’s `2.6`… that’s somewhere between the third and fourth link, which is exactly what we need to be possible for animation.

The browser won’t do those in-between values unless it knows `--active` is a number, so this is one of those times where [you really do need `@property`](https://blog.master.dev/is-declaring-types-for-css-custom-properties-with-property-a-best-practice/):

`@property --active {   syntax: "<number>";   inherits: true;   initial-value: 0; }  .nav {   --active: 0;   transition: --active 0.5s cubic-bezier(0.3, 1.25, 0.5, 1);    &:has(li:nth-child(2) [aria-current]) { --active: 1; }   &:has(li:nth-child(3) [aria-current]) { --active: 2; }   &:has(li:nth-child(4) [aria-current]) { --active: 3; }   /* etc */ }`Code language: CSS (css)

We’re transitioning _the custom property_, not `border-shape` and not the position of the circle. Both of those are calculated from `--active`, so they can’t get out of sync. That `1.25` in the easing makes it overshoot a smidge and settle back, which feels nice on a thing that looks like it’s rolling. We did a bunch of work to get here and I like that it’s all paying off.

I’m using `aria-current` as the state here because the active link should have that anyway. The only JavaScript in this demo moves that attribute when you click. On a real site, it would probably just be in the HTML when the page loads.

Don’t forget the people who don’t want things sliding around. My mom gets vertigo pretty easily and falls into this camp:

`@media (prefers-reduced-motion: reduce) {   .nav {     transition: none;   } }`Code language: CSS (css)

## Let’s Go Horizontal

Turn this thing on its side, and it’s a mobile tab bar, like so many app have for the easy thumb access. The math is _exactly_ the same. We’re just driving across the top edge instead of down the right edge, so the two numbers in each arc trade places:

`/* across to the notch */ hline to var(--notch-x),  /* round out, hug, hug, round out */ arc by var(--out-along) var(--out-into) of var(--round-out) cw, arc by var(--in-along) var(--in-into) of var(--notch-r) ccw, arc by var(--in-along) calc(-1 * var(--in-into)) of var(--notch-r) ccw, arc by var(--out-along) calc(-1 * var(--out-into)) of var(--round-out) cw,`Code language: CSS (css)

I renamed the variables to “along” the edge and “into” the bar, since x and y were starting to hurt my brain.

Two other things are different here:

-   The tabs split up whatever width is available, so the position is based on a percentage. The bar can be any width and the notch still lands in the middle of the tab.
-   I set `--depth` to `6px`, so the center of the circle is just barely inside the bar and it pops out the top. The notch adjusts itself, because `--depth` was part of the math all along.

`.tab-bar {   --depth: 6px;    --tab-width: calc((100% - 2 * var(--tabs-inset)) / var(--tabs));   --notch-start: calc(     var(--tabs-inset) + (var(--active) + 0.5) * var(--tab-width) -       var(--notch-width) / 2   ); }`Code language: CSS (css)

That’s starting to look like fancy UI Instagram to me haha.

## What About Other Browsers?

As I write, `border-shape` is still pretty Chromy.

But there’s an easy fallback. When `border-shape` is supported, `border-radius` is ignored, so you can just leave one sitting there:

`.bar {   /* Fallback. Ignored when border-shape is supported. */   border-radius: var(--radius);    border-shape: shape(...); }`Code language: CSS (css)

Without the notch, it’s a circle sliding along a rounded bar. Totally fine if you ask me.

The more typical fallback for `border-shape` is to use `clip-path`, but we’re not going there here as we put our “circle” in there and don’t want it clipped away.

## The Part Where I Got Carried Away

Part of my original idea was to have the “circle” be a wicked glowing orb thing. Like old school [“aqua”](https://en.wikipedia.org/wiki/Aqua_\(user_interface\)) buttons in Mac OS X. So then I turned the thing into a defacto hamburger. Click on it to open the entire menu and have it navigate to where the notch currently is. Plus it blurs the background of the page when it opens, among other weird little details, like the notch kinda “opening up” as the bar slides in (because of how `--depth` works).

I love how stupidly ridiculous this is. It’s all style over substance, to the point of near absurdity. There is no affordance to the menu. The speed of it opening would be frustrating after the 2nd time. It’s not designed with any sort of real-world situation involved. It’s essentially a joke. But it looks fun and we can learn from it!