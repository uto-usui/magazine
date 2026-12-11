---
title: "::highlight()"
source: "https://css-tricks.com/almanac/pseudo-selectors/h/highlight/"
publishedDate: "2026-12-10"
category: "css"
feedName: "css-tricks"
author: "Sunkanmi Fafowora"
---

The `::highlight()` pseudo-element applies styles to text or fragments on the page. This is different from `::target-text` and other highlight pseudo-selectors in the sense that, the `::highlight()` pseudo-element looks for specific text that is specified in its arguments rather than, say, a browser’s find-in-page feature.

In this demo, we’re selecting specific words on the page that contain a “highlight” name that is registered in JavaScript, e.g. `h1-special`, and then passed into the pseudo-element’s arguments, e.g. `::highlight(h1-special`), and applying styles to them.

The CSS `::highlight()` pseudo-element is defined in the [CSS Pseudo-Elements Module Level 4 specification](https://drafts.csswg.org/css-pseudo-4/#selectordef-highlight-custom-ident).

## Syntax

```
::highlight(custom-highlight-name);
```

where…

-   **`custom-highlight-name`:** The `custom-highlight-name` is a valid `<custom-ident>` assigned to a custom highlight during its registration and addition using JavaScript. It is not defined in CSS, but it is any valid case-sensitive CSS identifier

It’s like we’re saying, _“Hey, JavaScript, look for this specific text on the page and give it this certain name. And then CSS, I’d like you to style that text like this.”_

## Supported properties

Only certain CSS properties can be used with `::highlight()`:

-   [`color`](https://css-tricks.com/almanac/properties/c/color/)
-   [`background-color`](https://css-tricks.com/almanac/properties/b/background/background-color/)
-   The [`text-decoration`](https://css-tricks.com/almanac/properties/t/text-decoration/) shorthand and its associated properties (including `text-underline-position` and [`text-underline-offset`](https://css-tricks.com/almanac/properties/t/text-underline-offset/))
-   [`text-shadow`](https://css-tricks.com/almanac/properties/t/text-shadow/)
-   [custom properties](https://drafts.csswg.org/css-variables-2/#custom-property) (i.e., CSS custom variables)
-   `-webkit-text-stroke-color`, `-webkit-text-fill-color` and `-webkit-text-stroke-width`

## What is a custom highlight?

According to Google, a highlight (in a sentence context) refers to:

> \[…\] either the most exciting/important part of an event (noun) or the act of drawing attention to specific information (verb).

In CSS, a highlight means the same thing, but it is achieved in a different way than you might think. And as you have rightly guessed, **you need JavaScript to make this work.** That’s because the `::highlight()` pseudo-element is part of the [CSS Custom Highlight API](https://developer.mozilla.org/en-US/docs/Web/API/CSS_Custom_Highlight_API), which involves both languages interacting together.

So what is a custom highlight in CSS?

Without going crazy, a custom highlight in CSS is a named `Highlight` instance that has been registered in JavaScript’s `CSS.highlights` and has a matching `::highlight()` CSS rule.

That might still sound a little complicated, so let’s look at an example that pulls this all together.

## Basic use

Let’s create two highlights and apply them to different texts on our web page. For this to work, we will use this HTML code:

```
<main>
  <h1>Two Highlight objects</h1>
  <p id="sentence">CSS is awesome and highlights are cool</p>
</main>
```

The first step is hop into JavaScript and get the `#sentence` text node and its text content:

```
const node = document.querySelector("#sentence").firstChild;
const text = node.textContent;
```

We use `firstChild` property on the query targeting `#sentence` to get the node containing our text and then we get the text content using `textContent` on the node.

We use `firstChild` instead of `firstElementChild` because there is only text in `#sentence`. If, let’s say, our HTML had element nodes like this:

```
<div id="sentence">
  <p>a text</p>
  <p>another text</p>
  <p>yet another text</p>
</div>
```

…then it would be possible to use `firstElementChild` to get the first text (“a text”) from the first node using `firstElementChild`.

Since we’re only styling two highlights, we initialize two new `Highlight()`s. Let’s make those call those `blueHL` and `amberHL`:

```
// Two separate Highlight objects
const blueHL = new Highlight();
const amberHL = new Highlight();
```

Now we have to formally register those highlights, still in JavaScript. In other words, we’re assigning a specific “custom highlight name” to each new highlight:

```
//  Register each under its own name
CSS.highlights.set('hl-blue', blueHL);
CSS.highlights.set('hl-amber', amberHL);
```

Now we can take another step by telling JavaScript where the text “starts” and “ends”:

-   `**setStart()**` takes in the node and the start index of the text to highlight.
-   `**setEnd()**` takes in the node we’re targeting and the last index of the text we want to highlight.

Used together, what we’re doing is setting a “range” of text to look for that starts with a certain word and ends with a certain word.

So, perhaps our first range (we’ll call it `r1`) looks for the word “CSS” and selects the first node (“C”) and the third node (the second “S”) inside that text. I’m going to define four ranges in all:

```
/*  "CSS" → blueHL */
const r1 = new Range();
r1.setStart(node, text.indexOf("CSS"));
r1.setEnd(node, text.indexOf("CSS") + 3);
blueHL.add(r1); /* h1-blue */
```

We could make this more concise using a `for` loop, but I think it’s easier to explain it bare-bones like this rather than creating objects and complex loops.

Now we style those range! For example, JavaScript looks for the text defined in the `r1` range (starting with “C” and ending with the second “S” in “CSS”) and gives it the `blueHL` custom highlight name. And that’s exactly what we pass into the `::highlight()` pseudo in CSS to style it:

```
::highlight(hl-blue) {
  color: oklch(92% 0.18 240);
  background-color: oklch(30% 0.1 240);
}
```

We rinse, wash, and repeat for each range. Let’s say we have four total ranges:

## Demo: Cutting and inserting a highlight

In the next demo, we’re aiming for an editor-like feel for our page, so we create two highlight objects — `cutHL` and `insertHL` — on the JavaScript `Highlight()` class and set the custom highlight names to `h1-cut` and `h1-insert`, respectively:

```
const cutHL = new Highlight();
const insertHL = new Highlight();

CSS.highlights.set("hl-cut", cutHL);
CSS.highlights.set("hl-insert", insertHL);
```

Then, we create five different range objects using JavaScript `Range()`, targeting the specific text nodes we want to highlight, adding the range objects to any of the two highlight objects we see fit:

```
/* Cut: "brown" */
const r1 = new Range();
r1.setStart(node, text.indexOf("brown"));
r1.setEnd(node, text.indexOf("brown") + 5);
cutHL.add(r1);

/* Cut: "lazy" */
const r2 = new Range();
r2.setStart(node, text.indexOf("lazy"));
r2.setEnd(node, text.indexOf("lazy") + 4);
cutHL.add(r2);

/* Cut: "near the riverbank" */
const r3 = new Range();
r3.setStart(node, text.indexOf("near the riverbank"));
r3.setEnd(node, text.indexOf("near the riverbank") + 18);
cutHL.add(r3);

/* Insert: "quick" (keep, but flag for reconsideration) */
const r4 = new Range();
r4.setStart(node, text.indexOf("quick"));
r4.setEnd(node, text.indexOf("quick") + 5);
insertHL.add(r4);

/* Insert: "sleeping" (new addition) */
const r5 = new Range();
r5.setStart(node, text.indexOf("sleeping"));
r5.setEnd(node, text.indexOf("sleeping") + 8);
insertHL.add(r5);
```

And then we style each custom highlight name using the CSS `::highlight()` pseudo-element:

```
::highlight(hl-cut) {
  color: oklch(42% 0.2 25);
  background-color: oklch(93% 0.06 25);
  text-decoration: line-through oklch(55% 0.22 25);
}

::highlight(hl-insert) {
  color: oklch(32% 0.16 155);
  background-color: oklch(92% 0.07 155);
  text-decoration: underline oklch(45% 0.18 155);
}
```

## Specification

The CSS `::highlight()` pseudo-element is defined in the [CSS Pseudo-Elements Module Level 4 specification](https://drafts.csswg.org/css-pseudo-4/#selectordef-highlight-custom-ident). This is still being tested and improved upon.

## Browser support

## Further reading