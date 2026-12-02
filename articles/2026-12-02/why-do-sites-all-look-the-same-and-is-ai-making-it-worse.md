---
title: "Why do sites all look the same, and is AI making it worse?"
source: "https://frontendfoc.us/issues/769"
publishedDate: "2026-12-02"
category: "frontend"
feedName: "Frontend Focus"
---

[![](https://res.cloudinary.com/cpress/image/upload/w_1280,e_sharpen:60,q_auto/v1796204510/arzsqbcnlwrmcl9tpodk.png)](https://www.joshwcomeau.com/css/bevel-corners/)

[Creating Bevelled Corners with `corner-shape`](https://www.joshwcomeau.com/css/bevel-corners/ "www.joshwcomeau.com") — An informative look at the `[corner-shape](https://caniuse.com/wf-corner-shape)` property, already supported in Chromium browsers (and in Firefox 162 Nightly and Safari 27.3 beta), which can unlock some novel UI treatments. An excellent explainer, as always from Josh, complete with demos and snippets.

Josh W. Comeau

[![](https://res.cloudinary.com/cpress/image/upload/c_limit,w_480,h_480,q_auto/copm/2043e905.png)](https://www.meticulous.ai/?utm_source=frontend_focus&utm_medium=newsletter&utm_campaign=26q4_3&utm_content=primary)

[Agents Didn't Clear Your Plate. They Dumped Reviews on It](https://www.meticulous.ai/?utm_source=frontend_focus&utm_medium=newsletter&utm_campaign=26q4_3&utm_content=primary "www.meticulous.ai") — Your agents write PRs in minutes, then eat your afternoon in review. When did ‘saving time’ start to mean babysitting agents' work? Meticulous verifies every UI change, with no developer effort. Devs at Dropbox & ElevenLabs have their afternoons back. You can too.

Meticulous

[The Web is Losing Its Personality](https://ishadeed.com/article/web-personality/ "ishadeed.com") — A look at the history of how sites started to look the same and how AI is reinforcing some of that uniformity, but also how we can bring some lost personality back.

Ahmad Shadeed

[The Beauty of CSS Mixins](https://patrickbrosset.com/articles/2026-11-25-the-beauty-of-css-mixins/ "patrickbrosset.com") — Patrick's team at Microsoft is implementing CSS mixins in Chromium, so he's well placed to show what `@mixin` and `@apply` bring: reusable blocks of declarations and nested rules, with (optionally) typed parameters. You can try them now behind an experimental features flag.

Patrick Brosset

⚡️ IN BRIEF

-   🎄 The [_HTMHell_ Advent Calendar is back for 2026](https://www.htmhell.dev/adventcalendar/), sharing a web development article a day as we approach Christmas.
    
-   🖼️ There's an interesting proposal for [_Persistent Widgets_ (<`persistentwidget`\>) that survive same-origin page navigations](https://github.com/WICG/persistent-iframes) and can keep media playing or chat running. (Spotted [via Patrick Brosset](https://bsky.app/profile/patrickbrosset.com/post/3n3oft3tiic2j).)
    
-   📑 <`style`\> in <`body`\> is [now 'technically valid' HTML](https://olliewilliams.xyz/blog/style-in-body-now-valid/) _if_ it's the first child of its parent and rules are wrapped in `@scope`.
    
-   🧢 [Blue Beanie Day](https://en.wikipedia.org/wiki/Blue_Beanie_Day), the day to show your support for web standards and accessibility, has been [with us for 20 years](https://zeldman.com/2026/11/30/happy-20th-blue-beanie-day/)!
    

📙 Articles, Opinions & Tutorials

[![](https://res.cloudinary.com/cpress/image/upload/w_1280,e_sharpen:60,q_auto/v1796207513/ai62wjvjgckkutuj4qlp.png)](https://css-tricks.com/css-timeline-scope-multiple-carousels/)

[CSS `timeline-scope`: One Scroll, Multiple Carousels](https://css-tricks.com/css-timeline-scope-multiple-carousels/ "css-tricks.com") — Preethi shares another informative look at a CSS property, this time `timeline-scope` and how it can be used to share a single scroll timeline across multiple carousels, so scrolling one drives an animation on the other, all with vanilla CSS.

Preethi Sam

[Fast is a Design Decision](https://shannadige.com/blog/performance-is-design/ "shannadige.com") — Building a site might be easy with agents but performance costs aren't always taken into account, and many of those costs are design choices. Shan poses six questions to ask agents, illustrated with real fixes from their own site.

Shan Hannadige

[A Month Browsing with JavaScript Turned Off](https://dbushell.com/2026/11/30/no-javascript-november-challenge/ "dbushell.com") — As an experiment, David blocked JavaScript by default in his browser for a month. This was more common many years ago, but is the Web usable like that now? Not really, but there were some high profile exceptions like the BBC and Wikipedia.

David Bushell

[Using `light-dark()` Without Getting Caught Out](https://css-tricks.com/using-light-dark-without-getting-caught-out/ "css-tricks.com") — Before leaning on `light-dark()`, a reminder to add fallback declarations for your chosen colors, otherwise browsers that don't support it may use their own defaults.

Geoff Graham

🧰 Tools, Code & Resources

[![](https://res.cloudinary.com/cpress/image/upload/w_1280,e_sharpen:60,q_auto/skjtymlczmo6a6rkv30b.jpg)](https://michidk.github.io/sidebyside/)

[Side by Side: Compare Pages in Multiple Browsers at Once](https://michidk.github.io/sidebyside/ "michidk.github.io") — A page that uses WebAssembly-powered Linux VMs each with a different browser (Firefox, Chromium, and Epiphany/WebKit by default) so you can see the same page in multiple browsers at once. Experimental and it takes a while to get going, but a really neat idea.

Michael Lohr

💡 One problem with hosted browser environments like the above is the need to use relay servers, but [it's open source](https://github.com/michidk/sidebyside) so you can spin up your own instance and relay.

😡 ...and finally

[![](https://res.cloudinary.com/cpress/image/upload/w_1280,e_sharpen:60,q_auto/v1796215337/cslpgibgbkoozlpcnwk6.png)](https://page-rage.com/)

[Page Rage: Take Out Your Stress on a Web Page](https://page-rage.com/ "page-rage.com") — We first shared this a few months back, but it's been updated for the festive season, complete with Christmas elves and wrapping paper. Relieve some stress by 'destroying' a pre-made page, or install an extension to smash up _any_ page to your heart's content. Super, smashing, great!

Alex Reardon