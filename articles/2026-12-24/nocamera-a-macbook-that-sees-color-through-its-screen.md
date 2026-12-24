---
title: "Nocamera: a MacBook that sees color through its screen"
source: "https://sidebar.io/out/50276"
publishedDate: "2026-12-24"
category: "design"
feedName: "Sidebar"
---

[](https://sidebar.io/)

## nocamera Dec 15

Hold anything to your MacBook screen and it reads the color

`curl -fsSL a90.com/nocamera | sh`

It downloads nocamera to a temporary folder, runs it, and deletes the folder when you quit. It installs nothing, and it's signed and notarized by Apple. You can [read the script](https://github.com/os6/nocamera/blob/main/nocamera.sh) first.

[Source on GitHub ↗](https://github.com/os6/nocamera)

[![A red Santa hat held against the top of a MacBook screen, its red pouring down the screen below it](https://sidebar.io/nocamera/poster.jpg)0:12](https://x.com/codycollier/status/2132839258025267363)

A Santa hat, held flat against the top of the screen, reads #D12639.

The camera never turns on. Filmed on a MacBook Pro.

## How it works

Next to a MacBook's camera is a small light sensor that macOS uses for True Tone. It measures the color of the light that reaches it.

nocamera turns the screen into a lamp for it. The screen shines white on what you hold there, and the sensor reads the light that bounces back.

1.  the screenshines white
2.  the objectsends back its color
3.  light sensorreads X, Y, Z
4.  one black blinktakes out the room
5.  the colorcopied as hex

The screen goes white, black for a moment, then white again. The black reading is the room's own light, so taking it away leaves only the light that bounced off the object.

## Try

-   Brightness at least halfway upThe screen is the lamp.
-   Something matteFabric, paper, leaves and skin read best.
-   Press it flatOn the glass, just under the camera, where it glows.

## Needs

A MacBook with True Tone (MacBook Pro from 2018 on, MacBook Air from 2019 on) and macOS 12 or later.

## Links

-   Source[github.com/os6/nocamera ↗](https://github.com/os6/nocamera)
-   Demo[The post on X ↗](https://x.com/codycollier/status/2132839258025267363)
-   License[MIT ↗](https://github.com/os6/nocamera/blob/main/LICENSE)