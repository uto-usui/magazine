---
title: "WebMCP is an exciting feature built for the wrong target"
source: "https://kilianvalkhof.com/2026/web/webmcp-is-an-exciting-feature-built-for-the-wrong-target/"
publishedDate: "2026-12-01"
category: "frontend"
feedName: "Kilian Valkhof"
author: "Kilian Valkhof"
---

## WebMCP is an exciting feature built for the wrong target

[Web](https://kilianvalkhof.com/category/web/), 1 December 2026, 3 minute read

I’ve been spending time in the past few months [building tooling to test and validate WebMCP](https://polypane.app/blog/getting-started-with-webmcp-building-and-testing-tools/). I really like it conceptually (an easy and explicit way to run website functionality) but the way it’s currently implemented (only AI agents get to use it) leaves a lot to be desired. It feels like yet another place where browser makers have given up on their role of being a user agent.

### WebMCP [#](#webmcp)

If you’re not yet familiar with WebMCP: it’s a set of JavaScript APIs that describe a callable function on your page, along with instructions (in the form of JSON Schema) on how to call that function. The idea behind them is that it’s much cheaper for AI agents to call these functions than parse through the shoddily written HTML forms most sites offer their functionality in.

Basically the people building a _user_ agent have decided that humans get to muddle through the infinite variations of forms and input validation while the bots get a neat little validation schema to make the same action trivial.

This in turn lets the humans instead muddle through writing it all out in natural language into a chat widget they pay the largest companies in the world 20 bucks a month for.

Sorry, what?

If browsers were actual **user agents** they would take this API and make their browser look like this:

![A mockup of Chrome showing the Polypane site. The browser UI has a 'Page features' bar, listing WebMCP tools 'search docs', 'buy polypane' and 'start trial'.](https://kilianvalkhof.com/wp-content/uploads/Selection_4250-1024x447.png)

If the idea is to make things easier for humans, why not expose these features in the interface they’re already looking at? If a site has WebMCP tools, list them!

### What a user agent would do [#](#what-a-user-agent-would-do)

Imagine going to a restaurant website and instead of needing to use whatever garbage reservation widget they use, your browser had a perfectly simple native form ready in its own UI.

The restaurant doesn’t care how you make a reservation, and letting a user do that through the native browser UI is easier and less error-prone. A native UI adheres to styling guidelines, with accessibility built in and, trivially, has much better autofill capabilities because it’s based on the input schema provided by the WebMCP tool. HTML forms have `autocomplete`, but nothing forces developers to add it to forms. The input schema, however, is needed to get a WebMCP tool to work for agents. Developers have a bigger incentive to get this right.

If the browser owned WebMCP calling, that “Buy Polypane” action in the screenshot above could be a single click. My browser already has my credit card details available for autofilling. The web would finally be as easy as the App Store. The Payment Request API tried this and never got widespread adoption because browsers and payment providers never finished it, and so sites had no reason to implement it. The difference this time is that sites will want to add WebMCP tools for agents whether or not the browser does anything useful with them.

### Give us forms [#](#give-us-forms)

Inside [Polypane’s WebMCP testing panel](https://polypane.app/docs/webmcp-panel/) I show each tool as a form. As you can see in the screenshot, it’s fully featured because JSON Schema is great, actually.

Labels, help text and required indicators are all encoded in the schema, so the form is really clear, and all forms are consistently styled. It also works for far more complex forms, with nested objects and arrays being easy to model.

![A form for check\_color\_contrast with labels, help text and required indicators](https://kilianvalkhof.com/wp-content/uploads/Selection_4252.png)

I want that ease for my day-to-day browsing. Other browsers, please steal this instead of copying Arc adding vertical tabs and thick padding everywhere.

WebMCP isn’t a given yet. It’s still being developed and not all browsers are on board. It can be something much better than it’s being sold as now. The web is for everyone, and everyone means **humans**. Let’s start there and make WebMCP easy for humans to use first.