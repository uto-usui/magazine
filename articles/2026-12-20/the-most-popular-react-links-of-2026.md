---
title: "The most popular React links of 2026"
source: "https://react.statuscode.com/issues/502"
publishedDate: "2026-12-18"
category: "frontend"
feedName: "React Status"
---

![](https://res.cloudinary.com/cpress/image/upload/w_1280,e_sharpen:60,q_auto/v1797589838/q948ttxycxarnqpkurnr.jpg)

This is the final issue of the year before our holiday season break. We have a few quick news items, but will then look back at the most popular links of the year. Not every reader reads _every_ issue, so there are sure to be a few things you missed that are worth catching up on!

First, some noteworthy updates:

-   ⚠️ If you're running Node 26, [update to Node.js 26.15.1](https://nodejs.org/en/blog/vulnerability/december-2026-json-parse-vulnerability). There's a critical `JSON.parse` memory corruption bug that has DoS and remote code execution potential. Node 24 and 22 _aren't_ affected.
    
-   Next.js has a (scheduled) security release too. Update to [16.5.2 or 15.5.31](https://nextjs.org/blog/december-2026-security-release), as appropriate.
    
-   [Next.js is deprecating webpack support](https://nextjs.org/blog/deprecating-webpack-support-as-nextjs-moves-to-turbopack) and plans to drop it entirely in Next.js 17, leaving Turbopack as the only bundler. Next.js 16 will be getting fixes till late 2028 if you need extra time though.
    
-   The React team is [experimenting with a `createStore` API](https://github.com/react/react/pull/38728) for keeping state outside of components, with updates running as transitions by default.
    

[![](https://res.cloudinary.com/cpress/image/upload/c_limit,w_480,h_480,q_auto/copm/69ab165e.png)](https://fandf.co/4AAaueu)

[Human-In-The-Loop AI Agents in TypeScript](https://fandf.co/4AAaueu "fandf.co") — TypeScript agents that pause for approvals or user input and pick right back up where you left off, whether it takes minutes or days. [Trigger.dev](https://fandf.co/4AAaueu) is open-source, developer-first, and built for real production workflows.

Trigger.dev

🗓️ React's Top Links of 2026

A quick look back at the most popular things we covered in 2026, based on unique reader clicks in descending order:

01. [React Best Practices](https://vercel.com/blog/introducing-react-best-practices "vercel.com") — The Vercel team began the year by boiling down _"10+ years of React and Next.js optimization knowledge"_ into [a set of Markdown rules for agents](https://github.com/vercel-labs/agent-skills/tree/main/skills/react-best-practices/rules). This was our most popular link of the year, and the rules continue to be helpful for agents to write better React code.

Ding and Qu (Vercel)

03. [React Libraries for 2026](https://www.robinwieruch.de/react-libraries/ "www.robinwieruch.de") — Each year, Robin posts an update of his opinionated list of essential React ecosystem libraries. As always, it remains a popular (and useful!) round-up to review.

Robin Wieruch

05. [Building Bulletproof React Components](https://shud.in/thoughts/build-bulletproof-react-components "shud.in") — A perennially popular guide from the co-creator of [SWR](https://swr.vercel.app/) that brings together well-tested patterns to ensure your components survive the gauntlet of portals, transitions, hydration, and other modern React features.

Shu Ding

06. [The Absolute State of Management](https://infrequently.org/2026/07/state-management/ "infrequently.org") — Back in July Alex made the argument that Redux, MobX, Zustand, and React itself don't actually 'manage state', they just propagate it, while 'real' state management means handling time and conflicts, the way CRDTs and sync engines do.

Alex Russell

08. [A Guide to React Compiler Rendering](https://blog.isquaredsoftware.com/presentations/2026-04-react-compiler-rendering/?slideIndex=0&stepIndex=0 "blog.isquaredsoftware.com") — Redux maintainer Mark Erikson's information-dense slide deck that starts with the fundamentals of React's rendering process and moves on to optimization techniques, and what [React Compiler](https://react.dev/learn/react-compiler/introduction) is and does.

Mark Erikson

📺 Mark gave this talk in person at numerous events this year, so if you'd rather watch it, [▶️ you can do so here](https://www.youtube.com/watch?v=WsAmM-sx9kA).

09. [Test IDs Are an Accessibility Smell](https://tkdodo.eu/blog/test-ids-are-an-a11y-smell "tkdodo.eu") — In March, Dominik argued that `data-testid` is a smell, and not a best practice, and that switching to role-based selectors gives us accessibility checking _"almost for free."_

Dominik Dorfmeister

And for just a little bit of the longer tail:

11.  [React Server Components in TanStack](https://blog.master.dev/react-server-components-in-tanstack/) — Adam Rackis with a take on why TanStack's approach to RSCs is arguably better than Next.js's.
12.  [Debugging with AI: Can It Replace an Experienced Developer?](https://www.developerway.com/posts/debugging-with-ai) — Nadia got Claude to work on a buggy app and found it handy on routine bugs but unreliable at finding root causes, though it was very early in the year!
13.  [Styling Linear for the future with StyleX](https://linear.app/now/styling-linear-for-the-future-stylex) — How Linear moved its React apps from styled-components to StyleX.
14.  [The Vertical Codebase](https://tkdodo.eu/blog/the-vertical-codebase) — Dominik's case for organizing code by domain, rather than `components/` and `hooks/` folders.
15.  [The Uphill Climb of Making Diff Lines Performant](https://github.blog/engineering/architecture-optimization/the-uphill-climb-of-making-diff-lines-performant/) — How GitHub cut memory use and latency in its React-powered PR diff view.

...and that's been our 2026 in React! Thank you for reading _React Status_ this year, we'll see you again after our festive break on January 15, 2027.

We hope you have a happy holiday season. ⚛️✌️