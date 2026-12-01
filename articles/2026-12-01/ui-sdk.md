---
title: "UI SDK"
source: "https://ui-sdk.dev/"
publishedDate: "2026-12-01"
category: "design"
feedName: "Sidebar"
---

## A library of behaviors for agents to build and drive the next generation of user interfaces.

/wait-what

Say we give an agent a Select component. It can build a Select. Makes sense, right?

But what if, instead, we gave it the pieces that make up a Select? The popup (`createPopup`), choosing from the list (`createSelection`), and finding an option by typing (`createTypeahead`).

Now not only can it build a Select, but it can build an autocomplete, a combobox or even a new component we haven’t thought of yet.

That’s.

We abstracted the complex interactions of user interfaces into reusable behaviors. And we taught agents how to build and how to use them.

## Behaviors? What are those?

They are the pieces that make a component work: keyboard navigation, focus, selection, popups, drag and drop, and screen reader support.

-   `createRovingFocus`Arrow keys move through a list, with one Tab stop.
-   `createTypeahead`Type a few letters to jump to an item.
-   `createPopup`Opens next to its button and stays on screen.
-   `createSelection`Pick one or many, with Shift and Ctrl like a file manager.
-   `createReorder`Sort a list with a pointer or the keyboard.
-   `createResize`Resize boxes from their handles.
-   `createViewport`Pan and zoom a canvas.
-   `createVirtualizer`Renders only the rows you can see.

## We built 50+ behaviors for your agents.

## How do I use behaviors  
to build components?

You don’t. Ask your agent. We made them really good at it. The agent picks the behaviors it needs and puts them together in your framework.

## We built a component library  
to get you started.

Every component is made from the same behaviors and works in React, Vue, Svelte, Solid, Web Components and Angular.

## We taught agents to generate  
any interface from behaviors.

Add the UI SDK skill to your agent. It learns all the behaviors and how they fit together. It writes less code and gets more of it right.

## And we made them really good  
at using what they build.

They read the page and work the controls directly, without screenshots. That makes them more than twice as fast, at less than half the cost.