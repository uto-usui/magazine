---
title: "Designing a navigation in the browser"
source: "https://ishadeed.com/article/navigation-in-the-browser/"
publishedDate: "2026-12-21"
category: "css"
feedName: "Ahmad Shadeed"
---

We treat navigation as a solved UI component by using `<header>`, `<ul>` and `<a>`, when in reality, it’s a chain of decisions that affect each other. Most of us design navigation on autopilot, meaning that we might miss the fundamentals that make it work, and the moments when we should break out of the default visual style.

In this article, I will go through how I design a navigation in the browser, from the initial steps to the final design.

## How to think about navigation

If I need to explain this concept to my 6-year-old daughter, here is how I would approach it.

Navigation is a way to:

1.  **Know where we are**
2.  **Move between two different points**
3.  **Know how to get back**
4.  **Know where and how we can go**

Try clicking a few points to move around.

1

2

3

4

5

6

7

8

9

You are here

📍

In the following variation, look at how I moved between 5 points. It’s still manageable to follow.

1

2

3

4

5

6

7

8

9

You are here

📍

However, when I moved between 15+ points, things started to look complex. The human mind can’t recall all of that. To accommodate that, we need to offer the user:

-   a way to go back
-   a way to go home

1

2

3

4

5

6

7

8

9

You are here

📍

How we display navigation can differ so much based on:

-   Where it will be used: web, mobile, smart devices, etc.
-   Who will use it?
-   How critical is it?
-   The nature of the product: an app that I might use once a month, or a website that I use 3-4 times a week?

Navigation is all about the mental model, not about styling the header with pills, hard edges, or whatever.

## An example of a navigation

Here is a navigation for a kids’ website. What should we think about first: designing it, or where it should live?

A navigation can’t be designed in isolation, so we need to think about where it will live before deciding how to design it. In the following demo, explore the different places a navigation might live.

At the end

Under logo

Centered

Aside

I want to design a navigation for a kids’ website that shows the fun things that my daughter creates.

Here is the initial branding, nothing too fancy or complex.

 ![](https://ishadeed.com/_astro/kids-website-01.IHCGYHzC_Z1swH2w.jpg)

Taking that into consideration, I will assume that the navigation lives at the end of the header (or on the right side in LTR). **I picked that direction because I have fewer navigation items and want the logo to look prominent**.

Okay, so here is the navigation we need to design.

Let’s start navigating!

### How many links do we have?

Okay, I want to know how many links we have now and how many there will be in the future, if we can predict that. Different factors can change the number of links in a navigation:

-   Seasonal changes, e.g. sales
-   Adding a new category
-   External factors like adding a CTA button or search, or maybe a bigger logo! (e.g. “Make it bigger”)

In the following demo, play with the slider and try to increase or decrease the number of navigation items.

Links5

Let’s assume that we decided on the navigation items. Then, you decide to add search or a CTA button. Things look okay at first, but the moment you reduce the container size, the CTA will wrap.

Now the navigation links that take us somewhere are living next to a button that triggers an action. They should look different, or be far from each other.

Try reducing the container size below.

Links7

It’s not only about reducing the size. Increasing the number of links will also break the layout.

Links10

What can we do in that case? Well, there are multiple options:

-   Limit the width of the navigation items and make additional ones wrap
-   Count the number of navigation items and change the layout accordingly. We’ll get into this using `:has()`.

First, let’s revise the layout. I’m using flexbox with `space-between`. That might not be the best choice for the navigation, so I want to add `flex: 1` to it.

```
.navWrapper {
  flex: 1;
}
```

Now the navigation will always fill the space. Try resizing the container again.

Links10

However, do we need that in **all cases**? It will not wrap on its own. The short answer is no. We can fix that, but let’s keep it in mind for now.

I don’t like the spacing between the rows. It should be smaller.

```
.navWrapper ul {
  gap: 0.25rem 1rem;
}
```

Links10

Next, I need to center the navigation items.

Links10

Expand to see how I added a background.

### Adding a background for the navigation wrapper

I want to add a background for the navigation.

```
.navWrapper ul {
  background-color: hsl(from var(--brand-1) h s 95);
}
```

In the previous variation, I added `flex: 1` to the nav to make it take the full available space. How can we make the navigation width equal to the content and expand only when there are more nav items?

Links6

To do that, we can use `fit-content` on the navigation list.

```
.navWrapper ul {
  background-color: hsl(from var(--brand-1) h s 95);
  width: fit-content;
  margin-inline: auto;
}
```

Take a look at the result below.

Links6

I added padding and rounded the corners.

```
.navWrapper {
  ul {
    padding: 1rem 1.5rem;
    border-radius: 100px;
  }
}
```

Links6

But is that the correct way to do so?

### Where to add padding

In the previous variation, I added the padding to the main list. However, this is not the correct way. Padding must be added to the links to make their clickable area larger.

Currently, the clickable area is **highlighted with dashed outlines**:

Links6

What we need to do instead is to remove the padding from the wrapper and add it to each navigation item. I added padding to each link.

```
.navWrapper {
  ul {
    padding: 0;
  }

  a {
    padding: 1rem 1.5rem;
  }
}
```

Links6

But there is a problem! By default, a link is an inline element, so adding vertical padding won’t increase the element’s height.

We need to change the `display` value of the link to something like `flex`, `block`, `inline-block`, or `inline-flex`. I will go with the latter.

```
.navWrapper a {
  display: inline-flex;
  padding: 1rem 1.5rem;
}
```

However, there is another issue. The spacing between the navigation items looks big. Toggle the outline to see what I mean.

Links6

Outline

We need to fine-tune the horizontal padding until it feels right.

Inline padding8px

Outline

It’s better now, but we have a new issue. When I decreased the padding on the sides of each navigation item, the first and last items became too close to the edges.

Links6

Outline

We need to compensate for that with additional horizontal padding on the list.

```
.navWrapper ul {
  padding-inline: 0.5rem;
}
```

Links6

Outline

### Make it more childish

I got this feedback from my client (my daughter!): the navigation is ugly. Why are there no colors? She is right.

I changed them to circles as below.

```
.navWrapper {
  a {
    --size: 5rem;
    display: grid;
    place-items: center;
    width: var(--size);
    height: var(--size);
  }
}
```

This helps make the target area bigger for both mouse and touch devices.

Links6

But this is just the start. We need to add more fun, or even more randomness! **Kids love random things, no?**

First, I used CSS `random()` to get different background colors.

```
.navWrapper {
  li {
    --hue: calc(sibling-index() * 137.5 + random(-15, 15));
  }

  a {
    background-color: oklch(from #d77e57 l c var(--hue));
  }
}
```

This works, but not as I expected. The issue is that the `--hue` CSS variable is inherited as raw text. We need to let the browser know that it’s a number.

Links6

```
@property --hue {
  syntax: "<number>";
  inherits: true;
  initial-value: 43.92;
}

.navWrapper {
  li {
    --hue: calc(sibling-index() * 137.5 + random(-15, 15));
  }

  a {
    background-color: oklch(from #d77e57 l c var(--hue));
  }
}
```

I used `oklch()` because it acts as a defensive CSS approach. It helps us keep the perceptual brightness the same.

Here is an example of using `hsl()` for pill colors. Notice how the contrast ratio is broken for some of the pills.

HSL colors

Meat❌ N/A

Fish❌ N/A

Rice❌ N/A

Eggs❌ N/A

Milk❌ N/A

Cake❌ N/A

Tea❌ N/A

Nuts❌ N/A

Contrast ratio for AA

When using `oklch()`, we can get a more predictable contrast ratio.

OKLCH colors

Meat❌ N/A

Fish❌ N/A

Rice❌ N/A

Eggs❌ N/A

Milk❌ N/A

Cake❌ N/A

Tea❌ N/A

Nuts❌ N/A

Contrast ratio for AA

For more about CSS colors, I [wrote an article](https://ishadeed.com/article/css-relative-colors/) about them.

Links6

Next, I want to play with a random border radius on the four corners.

```
.navWrapper {
  --radius-min: 30%;
  --radius-max: 50%;

  a {
    border-radius: random(var(--radius-min), var(--radius-max))
      random(var(--radius-min), var(--radius-max))
      random(var(--radius-min), var(--radius-max))
      random(var(--radius-min), var(--radius-max));
  }
}
```

Links6

We can also add a random radial gradient to make it more funky.

```
.navWrapper {
  a {
    background-image: radial-gradient(
      circle at random(0%, 100%) random(0%, 100%),
      oklch(
        from #d77e57 calc(l + 0.15) c calc(var(--hue) + random(-40, 40)) / 0.8
      ),
      transparent random(40%, 80%)
    );
  }
}
```

Links6

As we move into this childish style, we will need to apply it to other interactive elements in the header. In our case, it’s the “Sign up” button.

Links6

## Handling responsive design

What’s the point of building this navigation without making it responsive? You might think this is fairly easy with AI today: just tell it “Make it responsive, make no mistakes.”

However, it’s much more than that. We humans can get creative and think of ways to solve the problem at hand on our own, not just by following a generic solution.

Let’s assume we have this header.

Here is what an AI model might do for you. When there is not enough space, it will show a toggle button.

The same happens even when we have only two items. Try to **resize up** and see how it behaves.

We can do much better than that with modern CSS today.

### Style changes based on nav items with :has()

We can change the whole style of the header by using CSS `:has()` to listen to the number of navigation items we have.

For example, if we have **two nav items only**, the design can completely change. **Try increasing the number of links between 2-10** and see what happens.

Links2

All of the above was done by using CSS `:has()` to listen to the number of items and apply the appropriate CSS.

```
/* Two nav items */
.headerWrapper:has(li:last-child:nth-child(2)) {
  /* Big, centered */
}

/* Ten or more */
.headerWrapper:has(li:nth-child(10)) {
  /* Centered logo + nav in a new row */
}
```

At this point, we can decide to write the CSS **inside the `:has()` condition**, or to toggle a CSS variable.

We can use a CSS variable via a **style container query**, which is now supported in all browsers. The end result will be cleaner, and reusing conditions will be much easier than nesting custom CSS within `:has()`.

In the following snippet, we check for the number of items in the list, and then change the value of the CSS variable.

```
/* Two nav items */
.headerWrapper:has(li:last-child:nth-child(2)) {
  /* Big, centered */
  --design: big-centered;
}

/* Ten or more */
.headerWrapper:has(li:nth-child(10)) {
  /* Logo in the center, nav on its own row */
  --design: nav-on-its-own;
}
```

And then, we can query the above like this:

```
@container style(--design: big-centered) {
  .header {
    /* Big, centered */
  }
}

@container style(--design: nav-on-its-own) {
  .logo {
  }

  .navWrapper {
  }
}
```

The above is cleaner, as we can reuse it for other conditions within the page. I covered style queries before in these [two](https://ishadeed.com/article/css-container-style-queries/) [articles](https://ishadeed.com/article/css-container-query-guide/) on my blog.

### Using fluid sizing

We should use fluid sizing for anything that might change at different viewport or container sizes. In the header example, this includes:

-   The logo size
-   Nav item: size and font-size
-   Button
-   Padding

To help with that, we can use the `clamp()` function along with container query units.

```
.headerWrapper {
  container-name: header;
  container-type: inline-size;
}

.header {
  --logo-size: clamp(5.625rem, 1.8015rem + 19.1176cqw, 13.75rem);
}
```

I use this [clamp calculator](https://min-max-calculator.9elements.com/) by 9elements. It’s worth a bookmark!

### Flex wrap balance

When we have an odd number of navigation items, the last one might appear alone in its row. To solve that, we can use the newly supported `balance` value for `flex-wrap`.

As it’s only supported in Chrome for now, **this can be used as an enhancement**.

```
ul {
  display: flex;
  flex-wrap: balance;
}
```

Links8

Balance

### RTL styling

By using logical properties, we can ensure that the header will work when the website is switched to an RTL language (e.g. Arabic).

Links8

RTL

## Is it future-proof?

What if the header needed to live in an aside, not spanning the full width of the page?

This is where **the use of container queries shines**. Building the header to be responsive **to the container** will guarantee that the design will work regardless of where it’s placed.

Links8

RTL

## Connecting the dots

With CSS `:has()` and style queries, we can connect one section to another. In our case, we can change the hero design when the header has only two navigation items.

Try to **increase the number of nav items**. Did you notice how the hero layout changed?

Links2

This is because I listened to the number of navigation items on the shared parent of the header and hero, so I can change the hero based on that.

```
.page {
  container-name: page;
  container-type: inline-size;
}

.page:has(li:last-child:nth-child(2)) {
  --custom: true;
}

.hero {
  @container page (width >= 500px) and style(--custom: true) {
    text-align: start;
    display: grid;
    grid-template-columns: max-content 1fr;
    align-items: center;
    gap: 2rem;
  }
}
```

This can’t be done in a regular design tool, even in the no-code tools that use AI. **You need knowledge to instruct the browser to do this**.

## Fine-tune the design in the browser

What if we want to fine-tune the details more? Such a design can’t be edited in a design tool, and the browser is the best place for such work.

I want to use AI to build a custom playground for this header, where I can control:

-   The layout
-   Number of nav items
-   Background colors
-   Random value ranges
-   And more!

No variations

We can now import this design into Figma via their Chrome extension and do more tweaks if needed.

For me, this is how I like to explore designs, even before AI. Seeing something in the browser can influence a lot of my final decisions about a design.

Pre-AI, this way of working was rare and required you to be a master of frontend development. Nowadays, with AI, I won’t say it’s easy, but the barrier to entry is way lower than before.

## Outro

I’ve always been a fan of exploring in the browser, and nowadays, it has become more important than ever, as CSS has become so much better lately, and most of the new features are not supported in design tools.

In this article, you saw how exploring and trying out different ideas can lead to interesting results that are almost impossible to do in design tools. And I’m not done yet! For example, when we have two items, I could also set the `font-size` based on the large navigation item container size, but I’ll leave that as homework for you.

Learn about the new CSS stuff, use it, and try to explore a design in the browser next time, instead of just asking an agent to make the changes for you!

## Do you want to learn how to design in the browser?

I’m researching a new course about how to do exactly that, especially now with the AI tools we have. If you are a designer who uses AI to build frontends but wants to control the finest details, you might like this.

Subscribe to hear more about it: