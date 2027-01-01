---
title: "Creating Realistic Shadows When Elements Overlap"
source: "https://blog.master.dev/creating-realistic-shadows-when-elements-overlap/"
publishedDate: "2026-12-30"
category: "css"
feedName: "Frontend Masters Blog"
author: "Koen van Haalen"
---

There are plenty of great resources on using shadows effectively in a UI and making them look elegant. Good examples are Google’s [Material Design 2 documentation](https://m2.material.io/design/environment/light-shadows.html) and Josh Comeau’s [article on designing beautiful shadows](https://www.joshwcomeau.com/css/designing-shadows/).

But what if the shadow of an elevated element partially falls onto _another_ elevated element? The way we typically implement shadows doesn’t quite look right in those cases.

The two mock websites below show the difference. You can click the “Realistic shadows” toggle on and off in either one to compare the look. That’s what we’ll be covering in this article.

In the first one, look at the shadows of the page header and the open cart panel, and note how they fall onto the elements below them:

The second mock website has a cascading menu where each submenu partially overlaps its parent. Notice how the shadows of the open submenus change when you toggle the “Realistic shadows” switch:

The shadows in these mocks are quite pronounced to highlight the difference. Keep in mind that it might not be that noticeable on websites with very subtle shadows.

In the rest of the article, we’ll explore why the typical approach can fall short, and we’ll build shadows that adapt to the surface they fall on.

## How Shadows are Typically Implemented

Many design systems define a fixed set of elevations with matching shadow styles. Higher elevation levels get a `box-shadow` with larger offsets and more blur.

This matches our experience with shadows in the real world, which become larger and softer as an object moves further away from a surface.

We can use this effect to make some elements appear closer to us than others. That sense of depth can help make a UI feel more tangible and intuitive.

Note that in the example, we derive each `box-shadow` from a single `--elevation` value using CSS `calc()` functions. This will come in handy later. We also keep things simple throughout the article by sticking with a straightforward shadow style:

`:root {   --light-offset: 0.6;   --light-blur: 0.5;   --shadow-color: rgb(18 22 46 / 0.4); }  .card {   box-shadow:     0 calc(var(--elevation) * var(--light-offset))     calc(var(--elevation) * var(--light-blur))     var(--shadow-color); }`Code language: CSS (css)

In practice, people use all kinds of tricks to make shadows look more polished. You can stack multiple shadows in one \`box-shadow\` declaration for a smoother result, or match shadow colors to the background for a more integrated feel. If you want to play around with this, Josh Comeau made a nice [shadow generator](https://www.joshwcomeau.com/shadow-palette/). Some design systems, like Microsoft’s [Fluent 2](https://fluent2.microsoft.design/elevation#shadow-system), also simulate multiple sources of light, for instance with a main “key” light for directional shadows and a diffuse “ambient” light that casts very soft shadows all around an element.

Both mock websites at the start of this article use a similar pair of light sources. The DOM Depot also matches its shadow colors to the surfaces they fall on: a warm brown on the beige background, and a more neutral color on the white cards.

One shadow style per elevation level works perfectly fine in the majority of cases, when elements are nicely laid out side by side on the page and their shadows don’t interact much.

## The Problem

We start running into issues when elements at different elevations share the same area on the screen.

This is what happens in the two mock websites at the start of this article. The header and open cart panel lie over the product cards, and each submenu partially overlaps the menu it opens from. You can probably think of a couple of other scenarios where this could happen. Perhaps when you drag an item from one elevated panel to another, or in an immersive experience you’re building where shadows take center stage.

Here’s a simplified example with two cards. The “lower card” is raised 24px above the page, and the “higher card” has an elevation of 32px:

The higher card is further from the page’s background surface, so the shadow it casts there is larger and softer. But that shadow is drawn the same way everywhere, even where it falls on the lower card. Because the two cards are much closer together, you’d expect that part of the shadow to be smaller and crisper.

It’s a subtle issue, but I think it breaks the illusion of depth that we’re creating with these shadows. Suddenly, the UI appears flat and the shadows look off.

## Draw Each Shadow on the Surface It Falls On

Clearly, a shadow shouldn’t depend solely on the elevation of an element above the page. It should follow from the difference in elevation between two surfaces: the surface that casts the shadow, and the surface it falls on.

How can we go about building this? A `box-shadow` on the casting element gives us a single shadow shape, while we want the shadow to look different depending on the surface it’s on. So we invert it: instead of a `box-shadow` on elements that cast a shadow, each surface draws the shadows that fall on it.

An advantage of drawing shadows on the receiving surface is that we don’t have to worry about a shadow shape spilling onto the wrong surface. We clip each shadow at the edge of the element it’s drawn on. And as long as an elevated element is opaque, it covers any shadows drawn on surfaces underneath it.

Let’s build this out step by step for our two-card example.

### Start with the Lower Card

We give the lower card a `.shadow-layer` to hold any shadows that can fall onto it. In this example, that’s only the shadow from the higher card. (As the higher card is the topmost element in this scene, we don’t need to draw any shadows on it.)

The shape of the shadow on the lower card depends on the elevation difference between the two cards. That’s 8px here, which we pass to the `.shadow` element in the layer as the custom property `--delta-z`. The `data-for` attribute records that it’s the higher card that casts this shadow:

`<div class="card" id="low">   <h2>Lower card</h2>   <p>Elevation: 24px</p>   <div class="shadow-layer">     <div class="shadow" data-for="high" style="--delta-z: 8px"></div>   </div> </div>`Code language: HTML, XML (xml)

We want the `.shadow-layer` to lie on top of everything that’s part of the card’s surface, including its text. We give it the same shape as the card and use `pointer-events: none;` so it doesn’t block clicks on the card’s content:

`.shadow-layer {   position: absolute;   inset: 0;   border-radius: inherit;   overflow: clip;   pointer-events: none; }`Code language: CSS (css)

The `overflow: clip;` declaration keeps the shadows from spilling onto other surfaces such as the background.

The `.shadow` element stands in for the higher card that casts the shadow, and it will later get the same size and position. Only its `box-shadow` is visible, calculated the same way as before but using `--delta-z` instead of `--elevation`:

`.shadow {   position: absolute;   border-radius: var(--radius);   box-shadow:     0 calc(var(--delta-z) * var(--light-offset))     calc(var(--delta-z) * var(--light-blur))     var(--shadow-color); }`Code language: CSS (css)

### Shadows on the Page Background

The background of the page gets a similar treatment. Both cards can cast a shadow on that surface, so its `.shadow-layer` gets a `.shadow` for each. The `--delta-z` values here are just the card elevations:

`<main class="page">   <div class="shadow-layer">     <div class="shadow" data-for="low" style="--delta-z: 24px"></div>     <div class="shadow" data-for="high" style="--delta-z: 32px"></div>   </div>   <div class="card" id="low">…</div>   <div class="card" id="high">…</div> </main>`Code language: HTML, XML (xml)

We need to make sure that every surface with shadows on it is positioned, so its `.shadow-layer` can completely cover it using `position: absolute;` with `inset: 0;`. In the example, the cards are already absolutely positioned, so let’s handle this for the page background as well:

`.page { position: relative; }`Code language: CSS (css)

### Positioning the Shadows

What’s left is lining up each shadow with the element that casts it. In the markup, we already reference the `id` of the casting element with the `data-for` attribute. We can then use a JavaScript function to calculate the size and position of each shadow inside its parent `.shadow-layer`:

``function placeShadows() {   const shadows = [...document.querySelectorAll(".shadow")];    const shadowMeasurements = shadows.map((shadow) => ({     casterBox: document       .getElementById(shadow.dataset.for)       .getBoundingClientRect(),     layerBox: shadow.parentElement.getBoundingClientRect(),   }));    shadows.forEach((shadow, i) => {     const { casterBox, layerBox } = shadowMeasurements[i];     shadow.style.left = `${casterBox.left - layerBox.left}px`;     shadow.style.top = `${casterBox.top - layerBox.top}px`;     shadow.style.width = `${casterBox.width}px`;     shadow.style.height = `${casterBox.height}px`;   }); }``Code language: JavaScript (javascript)

`placeShadows()` needs to run whenever an element moves or changes size. The higher card in our example has an infinite animation, so for demo purposes we simply call the function on every frame using `requestAnimationFrame()`.

Putting this all together, the higher card now casts a small and crisp shadow on the lower card, and a large and soft one on the background of the page:

The two mock websites at the start of this article use the same approach. They just have more surfaces, each with its own `.shadow-layer`.

## In Closing

We’ve seen where typical shadow implementations fall short. By drawing shadows on the receiving surface based on elevation differences, we can achieve a more realistic look when elements overlap.

This does come at the cost of more complexity: additional markup for the shadow layers and JavaScript to position the shadows. The example code in this article also assumes that elements are not rotated or scaled and don’t have borders. With subtle shadows, the visual difference can be modest, so whether this approach is worth it depends on the role shadows and depth play in your design.

If you want to take this further, you could explore how to combine overlapping shadows more realistically and how to make the approach more scalable. Perhaps we’ll do that together in the future!