---
title: "Microinteraction examples in CSS & JS"
source: "https://sidebar.io/out/50266"
publishedDate: "2026-12-22"
category: "design"
feedName: "Sidebar"
---

### Overview

A rail of short ticks, one per section. The ticks grow around the pointer, and a card previews the section under it.

### Install

Copy the markup, styles, and script, or install the React port with the shadcn CLI.

### Usage

Give every section an id and the rail one link per section. The links work as plain anchors before the script runs.

### Theming

Set the colors of the ticks, the lit tick, and the current section on the component or any ancestor.

### Keyboard

Tab reaches each tick. Up and Down move between them, Home and End jump, and Escape hides the card.

### Touch

A finger can't hover, so the first tap shows the card and a second tap on the same tick follows the link.

### Reduced motion

The ticks change length at once, and the card appears, moves, and changes its text without animating.

### Browser support

Current Chrome, Edge, Firefox, and Safari. Without JavaScript, the ticks are ordinary links.