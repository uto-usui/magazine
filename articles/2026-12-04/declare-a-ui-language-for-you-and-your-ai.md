---
title: "Declare: a UI language for you and your AI"
source: "https://davidtemkin.github.io/declarelang/"
publishedDate: "2026-12-03"
category: "design"
feedName: "Sidebar"
fetchedBy: "playwright"
---

Declare

is a UI language for you and your AI.

Just as SQL is a domain-specific language for database queries, Declare is a DSL for user interfaces — built to take that custom, fluid UX you have in mind past the prototype stage, into a real app, in verifiable code that stays true to your design.

This page is written in Declare.

Declare in 10 minutes →

The language, in one file[](https://davidtemkin.github.io/declarelang/#language)

Expressive, and verifiable

A calendar that zooms through time, a desktop with real windows: complete programs, each readable end to end and checked by the compiler. Open one, or edit it live in the browser you’re using.

Declare Calendar

Day, week, month and year views are one surface, zooming continuously; a view doesn’t so much switch as become the next view, and every motion can be interrupted. It runs on real data: drag an event to another day, and it’s moved.

570

lines of code, plus 237 of comments — four views, zoom, drag and edit

179

kb

over the wire as deployed, gzipped — app (structure, logic, styling) and runtime

0

lines typed by hand — human-designed and directed, built with AI

Run Declare Calendar →

View & edit source[](https://davidtemkin.github.io/declarelang/apps/calendar/calendar.declare?viewer)

Declare Desktop

![](https://davidtemkin.github.io/declarelang/apps/homepage/shots/desktop-dark.webp)

Windows that drag, resize and minimize into live thumbnails, a magnifying dock, and apps running inside its windows, all in one program.

3549 lines — 2028 code, 941 comment · 271 kb over the wire as deployed · every pixel drawn from shapes, no image assets

View & edit source[](https://davidtemkin.github.io/declarelang/apps/desktop/desktop.declare?viewer)

Declare Tracker

![](https://davidtemkin.github.io/declarelang/apps/homepage/shots/tracker-dark.webp)

1,000,000 issues · search as you type · edit in place, with undo · virtualization built in

1543 lines — 1002 code, 259 comment · 197 kb over the wire as deployed, before its data · no dependencies

View & edit source[](https://davidtemkin.github.io/declarelang/apps/tracker/tracker.declare?viewer)

And more:

Weather[](https://davidtemkin.github.io/declarelang/apps/weather/weather.declare)

Market Map[](https://davidtemkin.github.io/declarelang/apps/marketmap/marketmap.declare)

Birds[](https://davidtemkin.github.io/declarelang/apps/birds/birds.declare)

To-do[](https://davidtemkin.github.io/declarelang/apps/todo/todo.declare)

Asteroids[](https://davidtemkin.github.io/declarelang/apps/games/asteroids/asteroids.declare)

Concise and readable

Declare is designed for people who make interfaces. Layout, motion, states, theming and drawing are part of the language itself, not libraries bolted on, so the experience you’re building can be expressed directly, in code that captures your intent.

Rules

Data

Motion

Three things follow one value: the number, the bar’s length and its color. Click to change v and all three update together, because each is a relationship that stays true and runs every time.

Live, editable

Revert

40

click anywhere to change v