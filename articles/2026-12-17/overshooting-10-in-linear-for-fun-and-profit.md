---
title: "Overshooting 1.0 in linear() for Fun and Profit"
source: "https://blog.master.dev/overshooting-linear/"
publishedDate: "2026-12-16"
category: "css"
feedName: "Frontend Masters Blog"
author: "Chris Coyier"
---

I was watching a talk by [Jules Miocene](https://miocene.io/) in Amsterdam (a few years ago?!) where she was showing off how some of the extra fancy work she does can inform/enhance the more “practical” work she also does. One of those practical things was the [animated icons in GitLab’s design system](https://design.gitlab.com/product-foundations/iconography-animated/). Specifically, the “sidebar” icon. It’s a little icon you click that open/closes a sidebar and has a wee animation indicating what it’s doing. Here’s a video of it:

A little rounded rectangle with another line down the left side indicating a sidebar layout. Clicking it animates that line a smidge to the right (and back) indicating it opening up. Clicking it again animates it to the left in a similar fashion.

The little vertical line in that icon moves when you click it_… barely._ It flicks to one side and settles. Click again and it flicks to the other side and settles. It’s a very subtle effect. Maybe you don’t even consciously notice it. But it’s nice!

This is [straight from GitLab’s source](https://gitlab.com/gitlab-org/gitlab-services/design.gitlab.com/-/blob/main/packages/gitlab-ui/src/components/base/animated_icon/animated_icon.scss):

`/* on state */ .gl-animated-icon-on .gl-animated-sidebar-line {   translate: 1% 0;   transition-timing-function: linear(0 0%, 5 60%, 1 100%); }  /* off state */ .gl-animated-icon-off .gl-animated-sidebar-line {   translate: -1% 0;   transition-timing-function: linear(0 0%, 5 60%, 1 100%); }`Code language: CSS (css)

See that `5` in there, in the `linear()` “easing” function? Normally those numbers live politely between `0` and `1`. But they totally don’t have to. Let’s dig into that.

## A Quick Refresher on `linear()`

The naming, `linear()`, frankly isn’t my favorite. It still kinda trips me up, because what you’re doing with it usually is almost the _opposite_ of keyword usage. The `linear` _keyword_ is the boring easing where the animation moves at a constant speed from start to finish. The `linear()` _function_ is a way to draw any easing curve you want by plotting points on it. The browser connects those points with straight lines (that’s the “linear” part). Like a polygon, even though what you’re usually trying to do it more _curvy._ Whatever I’ll live.

Each “point” is an output value and, optionally, includes a percentage saying when in the duration that value should be hit. Here’s one that gets most of the way there quickly, then dawdles:

`.thing {   transition: translate 0.5s linear(0, 0.8 30%, 1); }`Code language: CSS (css)

Think of `0` as “where the animation starts” and `1` as “where the animation ends”. So that’s saying: start at the start, be 80% of the way there when 30% of the time has passed, then use the remaining 70% of the time to finish the job. If you leave the percentages off, the points get spaced out evenly.

The usual pitch for `linear()` is that with enough points you can fake curves that `cubic-bezier()` can’t do, like a real bounce or a spring. Tools like [Easing Wizard](https://blog.master.dev/easing-wizard/) and the [Linear Easing Generator](https://linear-easing-generator.netlify.app/) will spit out a `linear()` with 40 points in it that looks like a ball dropping on a table or whatever. Fake physics! It works in all the major browsers and has since late 2023.

## Nobody Said You Have to Stay Between 0 and 1

This is the fun that I elude to in the title.

If `1` means “the end value”, then `1.2` means “20% _past_ the end value”. And `-0.2` means “20% back behind where we started”. The browser is cool with that. It just keeps going in the same direction (or the opposite one) and extrapolates.

Say you’re moving something from `0px` to `100px` with this easing:

`.thing {   transition: translate 0.5s linear(0, 1.2 60%, 1); }`Code language: CSS (css)

At 60% of the way through the duration, the element is sitting at `120px`. Then it comes back and lands on `100px`. That’s an overshoot. It’s what makes things feel like they have a little weight and momentum, like they couldn’t quite stop in time.

Add more points that alternate above and below `1`, getting closer each time, and you’ve got a spring animation. Dip under `0` at the beginning and you’ve got a wind-up, like a cartoon character rearing back before running off. Do they make cartoons anymore? I digress. You could go buck wild with this:

`.bonkers {   transition-timing-function: linear(     0, 2.6 12%, -0.9 26%, 2 40%, -0.2 54%, 1.5 68%, 0.75 82%, 1   ); }`Code language: CSS (css)

Here’s a demo with a handful of these on button hovers, with the curve graphed out so you can see what’s happening. The dashed lines are `0` and `1`.

To be fair to `cubic-bezier()`, it can overshoot too. Something like `cubic-bezier(0.34, 1.56, 0.64, 1)` goes past the end and comes back. But you only get the **_one_** overshoot, and you’re kinda dragging handles around hoping for the best. With `linear()` you say exactly how far past and exactly when, as many times as you like.

The problem with this demo is that it’s dumb (lol). You don’t need bouncy bouncy buttons (probably).

Now we can read the GitLab code properly. Here’s that timing function again:

`transition-timing-function: linear(0 0%, 5 60%, 1 100%);`Code language: CSS (css)

Three points to look at. Start at the start, be _five times_ past the end at 60%, then come back to the end. That’s a big ol’ overshoot. The transition is applied to that little line inside the icon. The styling of that line specifies the exact final states: `translate: -1% 0` when off and `translate: 1% 0` when on. The whole trip is 2% of a 16px icon, about a third of a pixel that you’d never see if that’s all the movement that it did.

Multiply that tiny trip by five, though, and the line kicks over about a pixel and a half (about… I think?) before settling back to basically where it started. **The overshoot _is_ the animation.** The start and end values are just there to say which direction to flick. So clever, right?!

Here’s that exact icon (pretty much) with GitLab’s SVG and CSS, doing its job in a “real” layout. I doubled the size of the icon so the flick is a bit easier to see.

The line flicks in the direction the sidebar is going, just by virtue of it’s starting and ending positions with an overshoot. Closing nudges it left, opening nudges it right. And there are only three points in that `linear()`. You don’t need a 40-point physically accurate spring for something that’s over in like a few milliseconds.

## Use Cases That Aren’t Button Hovers

My demo up there uses button hovers because they’re easy to poke at, but honestly, a button that wobbles around when you hover it is not something I see in a lot of real products. The icon got me thinking about where overshooting actually earns its keep. I think the answer is: anywhere something _arrives_, _snaps into place_, or _gets thrown from one state to another_.

### Toggle Switches

An even more practical version of the sidebar icon of Julia’s is a toggle. The “knob” slides a touch too far and settles back. Kind of a classic.

`.knob {   transition: translate 350ms linear(0, 1.15 50%, 0.97 78%, 1); } .switch input:checked + .track .knob {   translate: 1.5rem 0; }`Code language: CSS (css)

If we used like `1.25` instead of `1.15`, it goes too far and the knob pokes out the side of the track. I’ll remind you about that at the end: your overshot element might need a little extra room.

### Menus, Popovers, and Dialogs

Things that appear out of nowhere are a great fit. Scaling a menu up from `0.85` to `1` is nice. Scaling it up slightly past `1` and then settling back to `1` is even nicer, if your app’s tone supports a bit of whimsey. The trick is to give each property its own easing, so the scale gets the overshoot while the opacity doesn’t.

`.menu {   opacity: 0;   scale: 0.85;   transition:     scale 150ms ease-in,     opacity 150ms ease-in,     display 150ms allow-discrete,     overlay 150ms allow-discrete; } .menu:popover-open {   opacity: 1;   scale: 1;   transition:     scale 400ms linear(0, 1.3 40%, 0.94 70%, 1),     opacity 150ms ease-out,     display 400ms allow-discrete,     overlay 400ms allow-discrete;    @starting-style {     opacity: 0;     scale: 0.85;   } }`Code language: CSS (css)

Notice the “leaving” state is a different, more boring transition. No need for the whimsey on the way out, methinks. The transition that runs is the one declared on the state you’re going _to_, so you can have a bouncy entrance and a no-nonsense exit.

### Badges and Counts

We’ve been doing all `transition` stuff, because I think it’s extra useful there, but all of this works in `@keyframes` animations too, since `animation-timing-function` takes the same values. A notification count that pops when it changes is a little fun.

`.badge {   animation: pop 500ms linear(0, 1.5 30%, 0.85 55%, 1.08 78%, 1); } @keyframes pop {   from { scale: 0; } }`Code language: CSS (css)

That keyframe animation is one line long. Up to you if you think that’s easier to look at and manage than a big list of % keyframes in the animation declaration itself with hand-picked scale values. Up to you really.

### Toasts (and a Reason to Go Under 0)

A toast sliding in with a little overshoot is the same deal as the menu. The exit is where the other end of the scale gets interesting. Here are both directions:

`.toast {   translate: 0 250%;   transition: translate 400ms linear(0, -0.12 35%, 1); } .toast.show {   translate: 0 0;   transition: translate 450ms linear(0, 1.18 45%, 0.96 72%, 1); }`Code language: CSS (css)

On the way out, that `-0.12` means the toast first moves a bit in the “_wrong”_ direction. It hops up slightly, then drops away. _Anticipation_, you’d call it if you were some animation intellectual. The wind-up before the pitch.

### More Ideas

-   The underline or pill that slides between tabs when you change them.
-   A dragged item snapping into its new spot when you drop it.
-   A “like” heart that pops when you tap it.
-   The chevron on an accordion rotating a little past 180° and back.
-   Checkmarks, radio dots, and other bits of form controls that appear when selected.
-   Icons with a moving part, like the sidebar GitLab icon we looked at at the start.

## Things to Watch Out For

**Overshoot needs room.** If the thing you’re animating is right up against an edge, going past the end means poking outside of the container getting maybe getting clipped by `overflow`. Maybe that’s fine. Maybe it causes a flash of a scrollbar and horribly sucks.

**Some properties have nowhere to go.** Opacity can’t be more than `1` or less than `0`, so an overshooting fade just hits the wall and sits there. Same with a `width` or `padding` heading toward zero, as there is no negative width. It’s doesn’t break but you won’t see anything bouncy. Transforms like `translate`, `scale`, and `rotate` are the overshooting GOATs.

**Careful with scale and zero.** Scale _can_ go negative, and a negative scale is a mirror image. If you’re shrinking something to `scale: 0` with a springy easing, it’ll flip inside out for a moment on the way. Could be funny, but probably not.

**The size of the trip matters.** The numbers are multipliers of the distance traveled, not fixed amounts. A `1.2` on a 20px move is a cute 4px overshoot. A `1.2` on a full-screen drawer is a 200px blaster. Like in a `prefers-reduced-motion` situation, a few pixels of movement is probably fine, and 200px is definitely not fine. Speaking of which…

**Respect reduced motion.** Springy stuff is precisely the kind of motion some people have asked their operating system to turn off. If you just wanna nuke it, you can do:

`@media (prefers-reduced-motion: reduce) {   .knob, .menu, .toast {     transition-duration: 0s;   } }`Code language: CSS (css)

High five to Julia, for sending me down this little path. I’ve had her talk stuck in my head, and written down as post idea, _for a super long time_ and I’m really glad to fully get it out of my head.