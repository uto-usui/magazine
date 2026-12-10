---
title: "33 CSS and UI features Chrome shipped in 2026"
source: "https://frontendfoc.us/issues/770"
publishedDate: "2026-12-09"
category: "frontend"
feedName: "Frontend Focus"
---

[![](https://res.cloudinary.com/cpress/image/upload/w_1280,e_sharpen:60,q_auto/v1796810589/f4rwyrt2eenvmhewwtcy.png)](https://chrome.dev/css-wrapped-2026/)

🗓️ CSS Wrapped _2026_

[Chrome's annual look back at the year in CSS has landed](https://developer.chrome.com/blog/css-wrapped-2026), and it's a big one! Over 30 features have arrived and they're explained here across five categories. It's a great recap of new things gaining support, or already at our disposal, and includes code, demos, and a write-up of everything new, like:

-   **Scroll-Triggered Animations** — Time-based animations that trigger when crossing a specific scroll offset.
    
-   **Anchor Positioning with transforms** — Anchor Positioning is now transform-aware, meaning we can keep tooltips and popovers visually connected to their anchors, even if things hover, rotate or move.
    
-   **CSS `random()`** — A way to generate a random value between a minimum and maximum within CSS. Handy for adding playful variation to layouts.
    
-   **`focusgroup`** — An HTML attribute that brings native roving tabindex to composite widgets.
    

You can [explore all of the highlighted features here, complete with demos](https://chrome.dev/css-wrapped-2026).

Chrome DevRel

[![](https://res.cloudinary.com/cpress/image/upload/c_limit,w_480,h_480,q_auto/copm/ddd9759b.png)](https://master.dev/courses/getting-a-job-v4/?utm_source=email&utm_medium=frontendfocus&utm_content=gettingajobcooper)

[Free Course: Land a Dev Job in the Age of AI](https://master.dev/courses/getting-a-job-v4/?utm_source=email&utm_medium=frontendfocus&utm_content=gettingajobcooper "master.dev") — AI has changed how developers get hired. In this course, Jerome Hardaway of Vets Who Code shows you how to score your resume and portfolio against real job data, get past ATS filters, and prep for AI-run interviews.

master.dev

[The History of WAI-ARIA](https://vale.rocks/posts/aria-history "vale.rocks") — A detailed look at the history of the 'Accessible Rich Internet Applications' initiative, from its DHTML roots, and early screen reader support, through to W3C standardization. Declan also touches on worries over ARIA being misused for AI agents.

Declan Chidlow

[Contemporary Web Architecture Guidance](https://infrequently.org/2026/12/contemporary-web-architecture-guidance/ "infrequently.org") — What should a team starting work on a new site today actually do? Alex has eleven recommendations, delivered in his usual direct style, plus a checklist for managers. Enjoy some strong opinions on SPAs and React and Angular along the way!

Alex Russell

⚡️ IN BRIEF

-   🦊 [Firefox 162 has shipped](https://developer.mozilla.org/en-US/docs/Mozilla/Firefox/Releases/162), adding support for cross-document view transitions for same-origin pages (making them Baseline) and the [CSS Typed Object Model API](https://developer.mozilla.org/en-US/docs/Web/API/CSS_Typed_OM_API) enabled by default.
    
-   📱 Is `initial-scale=1` in your meta viewport tag? [Peter-Paul Koch has retested mobile browsers](https://www.htmhell.dev/adventcalendar/2026/8/) and says `width=device-width` is now all that's needed.
    
-   💼 After 5 years at Google, working on the Chrome DevRel team and helping bring Baseline to life, [Rachel Andrew has left the company](https://rachelandrew.co.uk/archives/2026/12/03/leaving-google/).
    
-   🔵 When it comes to _new_ sites, recent data suggests only [22% of them are reaching for WordPress](https://joost.blog/share-of-new/).
    
-   🔒 From March next year, [Chrome plans to stop trusting certificates](https://blog.google/security/keeping-https-connections-safe-in-chrome/) that chain to a CA using an ECDSA P-256 key, as part of a move to post-quantum cryptography.
    

📙 Articles, Opinions & Tutorials

[![](https://res.cloudinary.com/cpress/image/upload/w_1280,e_sharpen:60,q_auto/v1796821836/femorxyplkx5k1jo9ecw.png)](https://css-tricks.com/random-css-shapes/)

[Let’s Create `random()` CSS Shapes](https://css-tricks.com/random-css-shapes/ "css-tricks.com") — A practical look at CSS's `random()` function. Temani uses it to generate everything from triangles to blobs, zig-zag, and wavy dividers, all with tips on constraining randomness so the output stays pretty instead of chaotic.

Temani Afif

▶  [CSS Is Eating JavaScript](https://www.youtube.com/watch?v=2JztBKcTULU "www.youtube.com") — A half-hour talk in which Kevin shares a look at the ways in which modern CSS is reshaping frontend development and taking over responsibilities that once demanded you use JavaScript.

Kevin Powell

[What Happens to INP when a WebMCP Tool Ties up the Main Thread?](https://calendar.perfplanet.com/2026/event-timing-208-ms-click-webmcp/ "calendar.perfplanet.com") — In a flag-enabled Chrome 158, a click queued behind a 260ms [WebMCP](https://webmachinelearning.github.io/webmcp/) (a new API to let AI agents call tools registered on a page) tool call went from 24ms to 248ms INP. Aditya shares the traces and shows how Chrome's attribution loses the tool once its work moves to a later task.

Aditya Reddy

🧰 Tools, Code & Resources

[![](https://res.cloudinary.com/cpress/image/upload/w_1280,e_sharpen:60,q_auto/v1796739918/titgl2eagdgsxpp4gzfe.png)](https://github.com/antfu/img-auto-parallax)

[![](https://res.cloudinary.com/cpress/image/upload/w_1280,e_sharpen:60,q_auto/v1796810435/gbf2bp6vv0cklzl1wq8f.png)](https://smallbits.design/)

🤔 Closing thoughts