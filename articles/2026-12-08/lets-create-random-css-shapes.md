---
title: "Let’s Create random() CSS Shapes"
source: "https://css-tricks.com/random-css-shapes/"
publishedDate: "2026-12-07"
category: "css"
feedName: "css-tricks"
author: "Temani Afif"
---

It’s me again to talk about [CSS Shapes](https://css-shape.com/)! This time, we are going to add a touch of randomness. In case you missed it, we got a new `[random()](https://css-tricks.com/almanac/functions/r/random/)` function and making shapes is the perfect exercise to learn about it. Follow along to master this new CSS feature while creating cool shapes!

## Triangle

Let’s start with the simplest shape. A [`polygon()`](https://css-tricks.com/almanac/functions/p/polygon/) with three points gets us a triangle:

```
clip-path: polygon(x1 y1, x2 y2, x3 y3);
```

If we consider that all the values are percentages, we can generate them using `random(0%, 100%)`.

```
clip-path: polygon(
  random(0%, 100%) random(0%, 100%),
  random(0%, 100%) random(0%, 100%),
  random(0%, 100%) random(0%, 100%)
);
```

We are generating 6 different values uniformly picked from the range `[0% 100%]`.

Our first random shape is done!

Hmm, not that good, right? It’s either too small, too stretched, or locked in one corner. Well, an ugly triangle!

![3 Triangles generated randomly](https://css-tricks.com/wp-content/uploads/2026/12/triangles-in-boxes.png)

We did nothing wrong, but since we went full random, the points can be placed anywhere, so we can expect any kind of triangles, even the ugly ones.

To improve this, we need to control the randomness by limiting the area of each point. In other words, we should not consider the full range `[0% 100%]` but a smaller and prettier one for each value.

Let’s try the following:

```
clip-path: polygon(
  random(30%, 70%) random(0%, 20%),
  random(0%, 20%) random(75%, 100%),
  random(80%, 100%) random(75%, 100%)
);
```

A lot better! We have a triangle that fills a bigger area and looks centered.

The code should be self-explanatory, but here is another demo to illustrate the different areas where each point can be generated.

The first rule when working with random is to avoid going full random. Controlling or limiting the range of the values is an important strategy to get a good visual result. It’s even better if you introduce CSS variables to have more control. We will see more elaborate examples a bit later.

Speaking about variables, let’s try the following:

```
.triangle {
  --r: random(75%, 100%);
    clip-path: polygon(
      random(30%, 70%) random(0%, 20% ),
      random(0% , 20%) var(--r),
      random(80%,100%) var(--r)
    );
}
```

Two points share the same `random()` configuration, so let’s use a variable for it. What do you think about this? Will they now have the same value?

The answer is No!

It may sound surprising, but the above code is the same as the previous one. The computation of `random()` is done after the variable substitution, so both get a different value. This is not something new or related to `random()`. CSS variables have always worked that way, but since we generally deal with static values, we don’t really care about when the computation is done.

This behavior can be changed if we register the value using `@property`:

```
@property --r {
  syntax: "<percentage>";
  inherits: true;
  initial-value: 0%;
}

.triangle {
  --r: random(75%, 100%);
  clip-path: polygon(
    random(30%, 70%) random(0%, 20% ),
    random(0% , 20%) var(--r),
    random(80%,100%) var(--r)
  );
}
```

Now, `--r` is computed before the substitution.

> Before, after?! How to know?

Yes, it can be tricky (even [the Spec is hard to decipher](https://www.w3.org/TR/css-values-5/#arbitrary-substitution)), but keep it simple in your mind. If the variable is not registered (the default behavior): substitute then compute. If the variable is registered: compute then substitute.

You will probably face more complex situations but in most of the cases, that simple thinking is enough to understand what’s going on.

Using the last code, the bottom side of the triangle is straight because both points share the same Y value

We can also achieve the same result (without registering the variable) as below:

```
.triangle {
  --r: random(--y, 75%, 100%);
  clip-path: polygon(
    random(30%, 70%) random(0%, 20% ),
    random(0% , 20%) var(--r),
    random(80%,100%) var(--r)
  );
}
```

`random()` accepts a first optional argument called random key defined as below:

> The optional [](https://drafts.csswg.org/css-values-5/#typedef-random-key)controls which random functions in the document will share a random base value and which will get distinct values.

By defining an explicit name `--y`, both `random()` get the same value. We are still computing after the substitution, but the computation will be the same.

> Every random function using the same random cache name will get the same random value; every one using a different random cache name will get unrelated random values.

Did you notice something compared to the previous demo? Look closer.

Now both triangles share the same values! The naming is not scoped to the element, so **all** the values within the page are equal. We can scope it per element using `element-scoped`

```
.triangle {
  --r: random(--y element-scoped, 75%, 100%);
  clip-path: polygon(
    random(30%, 70%) random(0%, 20% ),
    random(0% , 20%) var(--r),
    random(80%,100%) var(--r)
  );
}
```

Now **all** the values inside the **same** element are equal.

The random key is an important feature of `random()` and another way to have more control over your randomness. For now, keep in mind the “name + element-scoped” combo. You can dig into the other values later.

We are done with our first shape, and we know how to use `random()`. Let’s move to fancier shapes. Triangles are for beginners; we are here for the real fun and the complex shapes!

## Irregular Rectangle

Let’s add a fourth point and consider a rectangle with slightly inclined edges. I let you dissect the code alone as a small exercise.

```
.rect {
  --r: random(5px, 30px);
  clip-path: polygon(
    var(--r)              var(--r),
    calc(100% - var(--r)) var(--r),
    calc(100% - var(--r)) calc(100% - var(--r)),
    var(--r)              calc(100% - var(--r))
  );
}
```

Another implementation to make sure we never get a straight edge (they are always inclined):

```
.rect {
  --s: 20px;
  --r1: random(0px,  var(--s), 4px);
  --r2: random(2px, var(--s) + 2px, 4px);
  clip-path: polygon(
    var(--r1)              var(--r1),
    calc(100% - var(--r1)) var(--r2),
    calc(100% - var(--r2)) calc(100% - var(--r2)),
    var(--r2)              calc(100% - var(--r1))
  );
}
```

> What is that `4px` value?

It’s the step (optional) argument. By default, a random value can be any value in the specified range (ex: `6.2514px`). By providing a step, we define, well, the step!

-   `random(0px, var(--s), 4px)` can give us the following values: `0px`, `4px`, `8px`, etc. until `var(--s)`.
-   `random(2px, var(--s) + 2px, 4px)` can give us the following values: `2px`, `6px`, `10px`, etc. until `var(--s) + 2px`.

See that? `--r1` and `--r2` never get the same value; hence, two consecutive points never get the same X or Y value.

With the step argument, we now have the full syntax of `random()`

```
random(random_key, start, end, step)
```

## Jagged Edge

What about a jagged edge like the below?

![Full-width section with a jagged edge at the top](https://css-tricks.com/wp-content/uploads/2026/12/teal-jagged-edge.png)

For this, we consider N points evenly spaced, each one with a different Y value.

```
.jagged {
  --d: 40px;

  clip-path: polygon(100% 100%,0 100%,
    0%    random(0px, var(--d)),
    12.5% random(0px, var(--d)),
    25%   random(0px, var(--d)),
    37.5% random(0px, var(--d)),
    50%   random(0px, var(--d)),
    62.5% random(0px, var(--d)),
    75%   random(0px, var(--d)),
    87.5% random(0px, var(--d)),
    100%  random(0px, var(--d))
  )
}
```

Easy, right? I am starting from `0%`, and each time I increase the value by `12.5%`. 9 points, each one with a random Y value.

We can rewrite the code differently to make it more generic and easy to adjust:

```
.jagged {
  --n: 8; /* for 0 to 8 = 9 points */
  --d: 40px; /* control the depth, can be percentage */

  --r: random(0px, var(--d));
  clip-path: polygon(100% 100%,0 100%,
    calc(000% / var(--n))  var(--r),
    calc(100% / var(--n))  var(--r),
    calc(200% / var(--n))  var(--r),
    calc(300% / var(--n))  var(--r),
    calc(400% / var(--n))  var(--r),
    calc(500% / var(--n))  var(--r),
    calc(600% / var(--n))  var(--r),
    calc(700% / var(--n))  var(--r),
    calc(800% / var(--n))  var(--r)
  )
}
```

With the above, we can better see the indexes of each point going from `0` to `8`. All you have to do is update `--n` and add/remove as many points as you want.

And once we get loops in CSS (yes, it’s [on the way](https://github.com/w3c/csswg-drafts/issues/13862)!), we can make a more flexible code where you only need to update the `--n` variable.

```
/* NON-OFFICIAL PSEUDO CODE */
.jagged {
  --n: 8;
  --d: 40px;
  --r: random(0px, var(--d));
  clip-path: polygon(100% 100%,0 100%,
    loop(--i to var(--n), {calc(var(--i)*100% / var(--n))  var(--r),})
  )
}
```

And, of course, we can adjust the code to have the jagged edge at the bottom.

Or both the top and the bottom

What about the right and the left side? Well, another homework assignment for you! And while we are at it, see if you can do the all-sides configuration (I have an [online generator](https://css-generators.com/jagged-frame/) for it).

## Zig-Zag Divider

What about some random zig-zag:

![Full-width section with a zig-zag edge at the top](https://css-tricks.com/wp-content/uploads/2026/12/green-zigzag-edge.png)

It’s nothing but a special variation of the jagged edge. Can you think about how it could be done?

The main trick is to divide the points into two groups. Each group will have an Y value within a specific range.

```
.zig-zag {
  --n: 8;
  --d: 80px; /* control the depth, can be percentage */

  --_r1: random(0px, var(--d)/2);
  --_r2: random(var(--d)/2,var(--d));

  clip-path: polygon(100% 100%, 0 100%,
    calc(000% / var(--n))  var(--_r2),
    calc(100% / var(--n))  var(--_r1),
    calc(200% / var(--n))  var(--_r2),
    calc(300% / var(--n))  var(--_r1),
    calc(400% / var(--n))  var(--_r2),
    calc(500% / var(--n))  var(--_r1),
    calc(600% / var(--n))  var(--_r2),
    calc(700% / var(--n))  var(--_r1),
    calc(800% / var(--n))  var(--_r2)
  );
}
```

Each point will either get a value within the range `[0 d/2]` or `[d/2 d]`. So the first point will have a bigger value than the second one, the second one a smaller value than the third one, the third one a bigger value than the fourth one, and so on. It’s a Zig-Zag!

As I stated earlier, playing with the ranges and controlling them is the key to creating a lot of fancy and complex-looking shapes. It’s not about “placing all the points randomly” but more about “placing the points in specific positions with a small touch of randomness”.

Same as the jagged edge, we can easily create the bottom version or the top & bottom version. Yes, more homework for you, but you can find their code here as well: [https://css-tip.com/zig-zag-divider/](https://css-tip.com/zig-zag-divider/)

## Wavy Divider

If you are not in the zig-zag team, then you are for sure in the wavy team!

![Full-width section with a wavy edge at the top](https://css-tricks.com/wp-content/uploads/2026/12/blue-gradient-wavy-edge.png)

Another cool shape we can create with `random()`, but this one is a bit tricky because we need to rely on `shape()` and a few calculations.

In [a previous article](https://css-tricks.com/complex-css-shapes-with-shape-function/), I explained how we can create complex shapes using `shape()` and the curve command. One of the shapes was that wavy divider. If you want to understand the creation process, do yourself a favor and go read that article.

I will simply translate the pseudo-code I explained there into CSS using `random()`.

I know, I know. The code is a bit complex and hard to read, but that’s the price to pay if we want such cool shapes. And to be honest, I already shared more complex code, so I suppose it’s not a big surprise for anyone.

The good news is that the code contains some kind of patterns where you can easily adjust it if you want to add/remove points. I also have [an online generator](https://css-generators.com/wavy-divider/) for the static version if you think the `random()` version is too much.

And for other variations (bottom and top-bottom), check this: [https://css-tip.com/random-wavy-shapes/](https://css-tip.com/random-wavy-shapes/)

## Blob Shape

We cannot end this article without creating the coolest shape: The blob!

![Two images with blob shapes randomly generated](https://css-tricks.com/wp-content/uploads/2026/12/blob-shaped-image-clips.png)

I also have a detailed article about the creation process of this shape: “[Creating Blob Shapes using clip-path: shape()](https://blog.master.dev/creating-blob-shapes-using-clip-path-shape/)“. I made an implementation using Sass where I was able to use loops and random.

And now, I can rely on `random()` to transform that code into native CSS. There is a cool hover effect as well.

Still complex code, but it follows the same logic as the wavy divider. A logic that we can simplify in the future once we get loops in CSS. And yes, I also have a [blob generator](https://css-generators.com/blob/) for the static version.

## Conclusion

It was cool, right? We started with ugly random triangles, then we improved things until we reached fancy shapes such as blobs, zig-zag dividers, wavy dividers, etc. It was the perfect exercise to learn about the new `random()` function.

Do you remember when we had to rely on hacky workarounds (border, transform, gradients, etc.) to create simple shapes? Now, we can easily have random complex-looking shapes! Even SVG is probably out of this game. And if you think we are done, then let me tell you we are just at the beginning. This is just an overview of what can be done with modern CSS.