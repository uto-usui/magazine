---
title: "Random Mosaic Grid"
source: "https://blog.master.dev/random-mosaic-grid/"
publishedDate: "2026-12-24"
category: "css"
feedName: "Frontend Masters Blog"
author: "Temani Afif"
---

> **Note:** Full content could not be retrieved. [Read the original article](https://blog.master.dev/random-mosaic-grid/)

We recently got `random()` in all browsers, and everyone is excited to generate random values or place elements randomly on the page.

**Baseline:** [random()](https://webstatus.dev/features/random-function) — Newly available since December 2026

But what about randomizing **a whole layout** to create a mosaic-style grid like the one below?

![A three-row grid of photos where every image is an irregular four-sided shape, fitting together like a mosaic with white gaps between them.](https://i0.wp.com/blog.master.dev/wp-content/uploads/2026/12/random-mosaic-grid-overview.png?resize=1300%2C442&quality=80&ssl=1)

Let’s ditch the boring, classic rectangular shapes! Before we create that complex-looking grid, let’s start with simpler examples.

Here’s a 3×3 grid:

CodePen Embed Fallback

And an even simpler 2×2 grid:

CodePen Embed Fallback

Actually, let’s start simplifying down to just two images:

CodePen Embed Fallback

Follow along to see how the above example will lead us to a responsive grid that works with any number of elements.

## The Main Technique

Let’s start by analyzing the shape of each element. We need to create an irregular rectangle for every image-as-grid-cell:

![Three photos, each clipped into a different irregular rectangle with slanted edges.](https://i0.wp.com/blog.master.dev/wp-content/uploads/2026/12/random-mosaic-irregular-rectangles.png?resize=793%2C262&quality=80&ssl=1)

To do this, we can reach for `clip-path` and a four-point `polygon()`. Notice the above images have a border, so we can use [`border-shape`](https://css-tip.com/border-shape/) instead of `clip-path` which will allow that. Then `clip-path` can serve as a fallback if `border-shape` is not supported.

`img {   --shape: polygon(x1 y1, x2 y2, x3 y3, x4 y4);   clip-path: var(--shape); }  @supports (border-shape: inset(0)) {   img {     clip-path: none;     border-shape: var(--shape);     border: 2px solid black;   } }`

After creating the shapes, we need to make sure they fit together like pieces of a puzzle.

![Four separate irregular image shapes on the left, and the same four shapes fitted together into a 2x2 grid on the right.](https://i0.wp.com/blog.master.dev/wp-content/uploads/2026/12/random-mosaic-puzzle-pieces.png?resize=893%2C405&quality=80&ssl=1)

If we consider a static configuration, we can hard-code all the `polygon()` values by hand until we get the perfect result, but we want all the shapes to be random, so “magic” numbers won’t work here.

## The 2×1 Grid

Let’s start with the simplest example: two elements side by side, each one having a slanted edge:

CodePen Embed Fallback

We first define a two-column grid, and we increase the width of the images to create an overlap:

`.container {   display: grid;   grid-template-columns: repeat(2,200px); } img {   width: calc(100% + 30px); }`

Each element is bigger than the column width by `30px`, meaning we have an overlap equal to `60px`.

![Two images side by side in a two-column grid, overlapping by 60px in the middle.](https://i0.wp.com/blog.master.dev/wp-content/uploads/2026/12/random-mosaic-2x1-overlap.png?resize=917%2C474&quality=80&ssl=1)

Then we add the `clip-path` (or `border-shape`) to get the slanted edges:

`.container > img:nth-child(1) {   clip-path: polygon(0 0,calc(100% - 40px) 0,calc(100% - 10px) 100%,0 100%); } .container > img:nth-child(2) {   clip-path: polygon(100% 0,20px 0,50px 100%,100% 100%); }`

Nothing random so far, but that configuration makes both shapes fit perfectly together.

![The two images meeting along a single slanted edge with no overlap.](https://i0.wp.com/blog.master.dev/wp-content/uploads/2026/12/random-mosaic-2x1-slanted-edge.png?resize=744%2C335&quality=80&ssl=1)

The logic is pretty simple. We had an overlap equal to `60px`, so if we crop `60px` from, let’s say, the second image, we no longer have any overlap:

`.container > img:nth-child(1) {   clip-path: polygon(0 0,100% 0,100% 100%,0 100%); } .container > img:nth-child(2) {   clip-path: polygon(100% 0,60px 0,60px 100%,100% 100%); }`

The first polygon does nothing; it simply joins the four corners of the image, while the second polygon crops `60px` from the left side.

Now, if we crop only `50px` from the second image, how much should we crop from the first one to keep the “no-overlap” configuration?

Exactly! We should crop `10px` from the right side of the first image.

`.container > img:nth-child(1) {   clip-path: polygon(0 0,calc(100% - 10px) 0,calc(100% - 10px) 100%,0 100%); } .container > img:nth-child(2) {   clip-path: polygon(100% 0,50px 0,50px 100%,100% 100%); }`

Now, let’s replace the first `50px` of the second image with `20px`. Which change should we make to the first one?

We should add `30px` to the first `10px` and use `40px`.

`.container > img:nth-child(1) {   clip-path: polygon(0 0,calc(100% - 40px) 0,calc(100% - 10px) 100%,0 100%); } .container > img:nth-child(2) {   clip-path: polygon(100% 0,20px 0,50px 100%,100% 100%); }`

We are back to the first code!

Did you get the trick? We start with an overlap, and the idea is to adjust both `polygon()` values in a way to get the no-overlap configuration. But we don’t want magic numbers, so let’s express all the values using variables and formulas:

`.container {   --d: 30px; /* control the overlap */    --x: -10px;   --y: 20px; } img {   width: calc(100% + var(--d)); } .container > img:nth-child(1) {   clip-path: polygon(     0 0,     calc(100% - var(--d) + var(--x)) 0,     calc(100% - var(--d) + var(--y)) 100%,     0 100%   ); } .container > img:nth-child(2) {   clip-path: polygon(     100% 0,     calc(var(--d) + var(--x)) 0,     calc(var(--d) + var(--y)) 100%,     100% 100%   ); }`

We start by defining a variable that controls the overlap (used to define the width). Then two more variables will control the slanted edge and the cropping. The variables are shared between both images, and we rely on precise formulas, so we can be sure the “no-overlap” configuration is always preserved.

I think you see what I am going to do next, right?

Enter `random()`!

`.container {   --d: 30px; /* control the overlap */    --x: random(-1*var(--d),var(--d));   --y: random(-1*var(--d),var(--d)); }`

By picking a random value for `--x` and `--y` within the range `[-d d]`, we get our first random mosaic grid:

CodePen Embed Fallback

Hmm, it’s not working. What could be wrong? The formulas should be correct!

We did nothing wrong. We are just running into a quirk related to how `random()` works with variables. You will likely run into this issue when working with `random()`, so it’s a good time to understand what’s going on.

Two elements using the same variable doesn’t mean they share the same value. Intuitively, we may think that the browser will first evaluate `random()` for `--x` and `--y`, then replace each occurrence of `var(--x)` and `var(--y)` with the calculated values, but no.

In reality, it happens the other way around. The browser first replaces each occurrence of the variable with `random()`, then does the evaluation. So each occurrence of the variable will get its own random value.

It may sound strange, but variables have always worked that way. We rarely notice this because we mainly work with static values, but the use of `random()` makes this behavior more evident.

To fix this, we either use `@property` to register the variables and force the evaluation before the substitution, or we consider the caching feature of `random()`.

`.container {   --d: 30px; /* control the overlap */    --x: random(--x, -1*var(--d),var(--d));   --y: random(--y, -1*var(--d),var(--d)); }`

By adding a name as the first argument, all occurrences of `random()` return the same value; hence `--x` and `--y` will keep the same value everywhere.

Now our demo works fine, and adding a gap makes it even better!

CodePen Embed Fallback

The caching feature is very important when working with `random()`. In this article, I’ll use only the “unique name” option, but there are other values such as `element-scoped`, `property-scoped`, etc.

Also note that I am using the same name as the variable, but the two are unrelated.

`--x: random(--x, -1*var(--d),var(--d));`

The first `--x` is the variable name, and the second one is the caching name. I find it easy to reuse the same notation, but it’s not mandatory. The below works fine as well:

`--x: random(--a, -1*var(--d),var(--d));`

We are done! Our first mosaic-style grid is ready, but that’s only the tutorial level; let’s add more images.

## The 2×2 Grid

It’s time for a real grid. I am still considering two random values, but this time they will be the coordinates of one point.

![On the left, the 2x1 grid with two points, (x, 0%) and (y, 100%), on the slanted edge. On the right, a 2x2 grid with a single central point at (x, y).](https://i0.wp.com/blog.master.dev/wp-content/uploads/2026/12/random-mosaic-2x2-central-point.png?resize=1065%2C399&quality=80&ssl=1)

In the previous example, we adjusted the horizontal position of two points; now we adjust the horizontal and vertical positions of one point: the central point.

Do you want to give it a try? Fork the previous demo, add two images, and try to adjust the `polygon()` values. Do it as a small exercise, then compare with my implementation.

We first increase the width/height to create the overlap:

`.container {   --d: 30px; /* control the overlap */   --s: 180px; /* image size */      --x: random(--x,-1*var(--d),var(--d));   --y: random(--y,-1*var(--d),var(--d));   display: grid;   grid-template-columns: repeat(2,var(--s));   grid-auto-rows: var(--s); } img {   width: calc(100% + var(--d));   aspect-ratio: 1; } .container > img:nth-child(1) { place-self: start start;} .container > img:nth-child(2) { place-self: start end;} .container > img:nth-child(3) { place-self: end   start;} .container > img:nth-child(4) { place-self: end   end;}`

You are wondering what’s going on with those `place-self` declarations, right?

By default, if we increase the width/height, an element will overflow from the right/bottom. In our case, we need the elements to overlap in the middle and stay within the grid boundary, so we adjust their alignment to make sure they overflow in the right direction.

![A 2x2 grid of oversized images shown twice. Without alignment, the images overflow the right and bottom of the grid. With alignment, they overlap in the middle and stay inside the grid.](https://i0.wp.com/blog.master.dev/wp-content/uploads/2026/12/random-mosaic-2x2-alignment.png?resize=1029%2C527&quality=80&ssl=1)

Next, we add the `clip-path`. The first image uses the following:

`.container > img:nth-child(1) {   clip-path: polygon(     0 0,     calc(100% - var(--d)) 0,     calc(100% - var(--d) + var(--x)) calc(100% - var(--d) + var(--y)),     0 calc(100% - var(--d))   ); }`

The bottom-right corner is linked to the central point of the grid, so it uses `--x` and `--y`. And as you can see, the formulas are the same as in the previous example.

The top-right and bottom-left corners don’t have a random configuration but share a position with another image; hence, we need to account for the overlap `--d` in the formula. The top-left corner is alone, so we do nothing special for it.

Now, we apply the same logic to the other images:

`.container > img:nth-child(2) {   clip-path: polygon(     100% 0,     var(--d) 0,     calc(var(--d) + var(--x)) calc(100% - var(--d) + var(--y)),     100% calc(100% - var(--d))   ); } .container > img:nth-child(3) {   clip-path: polygon(     0 100%,     calc(100% - var(--d)) 100%,     calc(100% - var(--d) + var(--x)) calc(var(--d) + var(--y)),     0 var(--d)   ); } .container > img:nth-child(4) {   clip-path: polygon(     100% 100%,     var(--d) 100%,     calc(var(--d) + var(--x)) calc(var(--d) + var(--y)),     100% var(--d)   ); }`

Our second grid is done!

CodePen Embed Fallback

## The 3×3 Grid

Let’s add more images and more random points.

![Collage of Christmas images with gifts, coffee, ornaments, lights, sparklers, cookies, a calendar, and a fireplace](https://i0.wp.com/blog.master.dev/wp-content/uploads/2026/12/image.png?resize=825%2C506&quality=80&ssl=1)

This time we have 4 random points, meaning we need 8 random values!

`.container {   --d: 30px; /* control the overlap */      --x1: random(--x1,-1*var(--d),var(--d));   --y1: random(--y1,-1*var(--d),var(--d));   --x2: random(--x2,-1*var(--d),var(--d));   --y2: random(--y2,-1*var(--d),var(--d));   --x3: random(--x3,-1*var(--d),var(--d));   --y3: random(--y3,-1*var(--d),var(--d));   --x4: random(--x4,-1*var(--d),var(--d));   --y4: random(--y4,-1*var(--d),var(--d)); }`

Then we follow the same steps:

1.  We increase the width/height to create the overlap
2.  We adjust the alignment of each image to control the direction of overflow
3.  We apply `clip-path`

For this one, I’ll let you explore the code alone, but if you are a true CSS lover, try to do it by yourself first, then compare with my implementation:

CodePen Embed Fallback

## Conclusion

Yes, it’s already the end, and I know what you are thinking: “Isn’t that too much code to write for a simple grid?!” That’s true: each image needs a `clip-path`, a specific alignment, and we have to generate as many random values as needed. Adding more images means more and more code…

For this reason, there will be a second part where we will explore a more generic way to create such grids. In this article, we covered the main technique and created simple grids, but in the next one, we’ll build a responsive grid that works with any number of images!

Until then, here is another grid for you to explore.

CodePen Embed Fallback

It uses the same configuration as the previous ones. Still, instead of going fully random, I calculate some variables in a way that ensures the vertical edges always align.

![Three variations of a two-column, three-row mosaic grid. Green lines show that the slanted edges between rows line up straight across both columns.](https://i0.wp.com/blog.master.dev/wp-content/uploads/2026/12/random-mosaic-aligned-edges.png?resize=1149%2C518&quality=80&ssl=1)

The post [Random Mosaic Grid](https://blog.master.dev/random-mosaic-grid/) appeared first on [Master.dev Blog](https://blog.master.dev).