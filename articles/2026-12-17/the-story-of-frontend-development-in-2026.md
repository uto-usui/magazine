---
title: "The story of frontend development in 2026"
source: "https://frontendfoc.us/issues/771"
publishedDate: "2026-12-16"
category: "frontend"
feedName: "Frontend Focus"
---

🎄 With 2026 coming to a close, this week's issue looks back at how the year shook out. We'll be back on January 6 with a roundup of the top links of 2026. See you then!  
\_\_  
_Chris Brandrick, your editor_

![](https://res.cloudinary.com/cpress/image/upload/w_1280,e_sharpen:60,q_auto/bf0m6mcjmsouq8mlhbmf.jpg)

🗓️ The Year in Frontend: _2026_

What were the big stories in frontend development this year? I've gone back through all of our issues from 2026 to get a feel for how the year shaped up.

There are two big takeaways: _the continued maturity of the web platform, and increased AI usage_. The web platform continued to deliver more and more, with CSS and HTML taking up many tasks that used to be the domain of JavaScript. This was all helped along thanks to browsers shipping features in unison (_or at least much closer than before_).

Meanwhile, AI began to change who reads our sites, who writes the code and, notably, how many of us _feel_ about the work. It also put the platform's deeper powers within anyone's reach, as you no longer need as much specialized knowledge to wield WebAssembly, Web Audio, WebGPU, etc.

Here are the links that best tell those tales, grouped by their broad categories. **Happy holidays, and thank you for reading this year!**

🧱 The platform grows up

A big theme defining this year was the web platform taking on more of the tasks commonly done by JavaScript, like positioning tooltips, triggering scroll animations, etc. Throughout the year, folks kept asking what can now be removed or simplified, and where JavaScript might still have a role to play.

[Bytes I Can Delete After All This Time](https://remysharp.com/2026/01/13/bytes-i-can-delete-after-all-this-time) — Remy started the year with a look at all the code you no longer need to ship thanks to native browser features.

Remy Sharp

[The Great CSS Expansion](https://blog.gitbutler.com/the-great-css-expansion) shares how much CSS has grown, and what that means for how we approach writing it.

Pavel Laptev

In [Why Don't More Developers 'Use the Platform'?](https://nolanlawson.com/2026/10/03/why-dont-more-developers-use-the-platform/) Nolan asks why we keep rebuilding things in JavaScript and CSS, despite the browser now being capable. Old habits die hard!

Nolan Lawson

Kevin delivered his [CSS is Eating JavaScript](https://www.youtube.com/watch?v=2JztBKcTULU) talk in front of a JavaScript conference crowd! He highlights how modern CSS is taking over tasks that once needed scripts.

Kevin Powell

...and if you want a full tour of what landed this year, [Chrome's CSS Wrapped 2026](https://developer.chrome.com/blog/css-wrapped-2026) is a good place to start — it covers over 30 of the new features now at our disposal, complete with demos.

🤝 Browsers moving together

Cross-browser inconsistency has long been a sore spot, but this year vendors continued to ship more of the same features around the same time, helped along by the Baseline and Interop efforts.

[Interop 2026 was announced](https://webkit.org/blog/17818/announcing-interop-2026/) in February, setting out which cross-browser gaps the engines would work on together throughout 2026. This included things like Anchor Positioning, the Navigation API, and scroll-driven animations. **Progress for the year, [at time of writing](https://wpt.fyi/interop-2026), sits at an impressive 98.8% completion** (across experimental builds, at least).

WebKit

In [The Future of CSS](https://www.joshwcomeau.com/css/interop-2027/), Josh took a look _ahead_ at the Interop 2027 proposals, sharing his top ten, complete with demos and browser support details.

Josh Comeau

▶️ In [A Pragmatic Guide to Browser Support](https://www.youtube.com/watch?v=uOtxiH3QiPg), Rachel Andrew talked about what's safe to ship and how to _"think about using Baseline to inform your browser strategy"_.

Rachel Andrew

[Who Shipped First? Chromium vs Gecko vs WebKit](https://patrickbrosset.com/lab/who-shipped-first) is a fun tool to keep tabs on how well browsers are moving in lockstep, by comparing which engine shipped each web feature first.

Patrick Brosset

✨ New on the platform

🤖 [WebMCP](https://developer.chrome.com/blog/webmcp-epp) is an emerging browser API to let sites expose features as tools that AI agents can call. It arrived as a preview in Chrome in February, and Edge has since added it too. The W3C has a pilot around a polyfill. We expect to see this take off more in 2027.

Chrome

[The Golden Rule of Customizable Select](https://webkit.org/blog/18117/the-golden-rule-of-customizable-select/). Some guidance on styling the long-awaited customizable `select`, a feature that popped up a few times over the year.

WebKit

[Embracing Playful Imperfection with CSS `random()`](https://www.smashingmagazine.com/2026/10/embracing-playful-imperfection-css-random-function/) explores ideas for using randomness in your designs. The function first showed up in Safari 26.2, then Chrome 156 and finally Firefox 161.

Brecht De Ruyte

JPEG XL support was a hot topic this year, going from a Chromium code review in January to shipping in Chrome 155 and being enabled by default in Firefox 158. In [JPEG XL vs AVIF for Web Use-Cases](https://jakearchibald.com/2026/jpeg-xl-vs-avif/) Jake benchmarks the image format against AVIF to see whether it was worth the wait.

Jake Archibald

[CSS Does Your Tooltip Positioning Now](https://allthingssmitty.com/2026/10/05/css-does-your-tooltip-positioning-now/) shows how anchor positioning lets you build tooltips that hold their position in plain CSS.

Matt Smith

[Creating Bevelled Corners with `corner-shape`](https://www.joshwcomeau.com/css/bevel-corners/) is a friendly explainer, with demos, for another of this year's new toys. Chromium only at the time, but now also in Safari!

Josh Comeau

🤖 AI changes the mood

The continued rise of agentic development has resulted in a lot of reflection on where our craft is heading this year, and it's not surprising to see some raise a few flags and urge caution. Plenty of folks are embracing the moment, but it's by no means being universally accepted with open arms.

Nolan's ['The Asteroid Currently Hitting Frontend Web Development'](https://nolanlawson.com/2026/08/23/the-asteroid-currently-hitting-frontend-web-development/) sums up the feeling many are sharing, noting the impact on development and education. "_I hope my peers find a way to navigate all these changes and to thrive in this weird new world_".

Nolan Lawson

[Top 10 Things AI Gets Wrong in Web Development](https://developer.chrome.com/blog/top-10-things-ai-gets-wrong-in-web-dev?hl=en) — The Chrome team shares its findings on what AI coding agents continue to fail at, with them often ignoring best-practice checks.

Philip Walton

Adam calls AI "_a sycophantic dev wannabe that skimmed a s\*\*tload of tutorials_" in [Why AI Sucks at Front End](https://nerdy.dev/why-ai-sucks-at-front-end). There are some pros and cons, but the takeaway is that human behavior is "_not a pattern that can be learned_".

Adam Argyle

🚧 The rough edges

For all the improvements, there were a few negative developments too, particularly around automated traffic and security. In addition, data on accessibility showed things are stalling on that front.

[99% of My Website Traffic is Bots](https://patronview.com/news/99-percent-of-my-website-traffic-is-bots/). 2026 has been a year of fighting bots and scrapers (_often with Cloudflare firewall rules as explained here_).

Nick Gray

In January, Lea diagnosed that '[Web Dependencies are Broken](https://lea.verou.me/blog/2026/web-deps/)' — thankfully, in November she followed it up with [Nudeps](https://lea.verou.me/blog/2026/nudeps/), a way to import npm packages by name in the browser with no bundler.

Lea Verou

[The WebAIM Million 2026](https://webaim.org/projects/million/) found accessibility on the top million sites is actually getting worse rather than better, and the [WebAIM Screen Reader User Survey #11](https://webaim.org/projects/screenreadersurvey11/) backs that up: 68% of respondents said accessibility had stagnated or worsened.

WebAIM

In '[The Web is Losing Its Personality](https://ishadeed.com/article/web-personality/)' Ahmad looks at how our sites are becoming more and more uniform, how AI is reinforcing that cookie-cutter loop, and how we can go about restoring some unique identity.

Ahmad Shadeed

👋 That's a wrap! If there's one thing I'm taking away from 2026, it's that the browser has never been more capable, and there's still plenty of opportunity for it to surprise us in 2027.

We'll be back on January 6 with a look at the top links clicked throughout this year, and we hope you have a great holiday season.