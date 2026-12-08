---
title: "Design systems as infrastructure"
source: "https://writing.mariusz.cc/design-systems-as-infrastructure/"
publishedDate: "2026-12-08"
category: "design"
feedName: "Sidebar"
---

As output increases, design systems become the infrastructure that controls the quality and flow.

-   [![Mariusz Cieśla](https://writing.mariusz.cc/content/images/size/w100/2026/01/_av-2013-03.jpg)](https://writing.mariusz.cc/author/mariusz/)

![Design systems as infrastructure](https://images.unsplash.com/photo-1606340670695-ec5b4f47f521?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3wxMTc3M3wwfDF8c2VhcmNofDM3fHxwbHVtYmluZ3xlbnwwfHx8fDE3OTY1NzczOTN8MA&ixlib=rb-4.1.0&q=80&w=2000)

Photo by [Compagnons](https://unsplash.com/@sigmund?utm_source=ghost&utm_medium=referral&utm_campaign=api-credit) / [Unsplash](https://unsplash.com/?utm_source=ghost&utm_medium=referral&utm_campaign=api-credit)

If you've been following me for a while, you know that [I've been a big proponent of treating design systems like products used to build products](https://writing.mariusz.cc/design-systems-as-a-shared-product-language/) - with their own product teams, roadmaps, goals, and KPIs. The advent of the AI coding agents and software factories brings a couple of interesting twist to this line of thinking, turning the design system into an even more complex solution - **your design system is now infrastructure responsible for your interface quality and the time to market**.

A couple of years ago, it was already visible - you could almost approximate the design system maturity by how well the interface was designed and structured, since having one moved most of the foundational work upstream. Define and fix things like tokens, layout and components once in the system, and every team shipping on top of it gets the fix for free. Skip it, and every team solves it again, each a little differently.

Right now, when thousands of lines of code can be generated in seconds this will only accelerate, so your design system has to have one more responsibility: providing not only guidance but also validation and guardrails for agentic coding tools which will replace anything that's underdefined with whatever lives in the training data, leading to experience drift for the users.

## A new reader

Design systems of yore were made for people. Those people skimmed them, clarified things they weren't quite sure about on Slack, and absorbed the rest in design crit or code review. A lot of decisions and practices were implicit because over many months of feedback loops people internalized the experience and could intuit many of the decisions based on previous feedback.

Meanwhile, a coding agent does none of that. It half-blindly reaches for the most plausible approach from the guidelines or falls back on its own training data and moves on (confidently wrong, usually). As designers and system owners we need to be able to create virtuous feedback loops we have created with our teams for the agents that those teams now might be using.

In my experience so far, this leads to the role that focuses much more on iteration based on uncovered issues, expanding and pruning the system and seeing what happens to the quality of the outputs. This can mean building skills, evals, CLI or MCP tools that allow an agent to search by use case to get the right set of components, accompanying decision trees, and approximate templates for the thing they need to build. It can also mean that we return some things as data instead of prose and prune things to keep the agents in the [Smart Zone](https://www.aihero.dev/ai-coding-dictionary/smart-zone?ref=writing.mariusz.cc) and avoid context rot, or that some of our systems become headless: a neutral data layer that generates both code and design, an approach I have been experimenting with for a long time now, and that you can see in flesh in tools like [Nathan Curtis's Spectacular](https://spectacular.systems/?ref=writing.mariusz.cc).

No matter which tools we decide on, the output of the agent with the system – whether it's design or code or both – will need to pass through some kind of scoring and validation loop with both deterministic (linters, static checkers) and non-deterministic (verification skills) validators that flag and correct off-system design and code before it even reaches a human reviewer.

Making sure that the implicit decisions are made explicit, searchable and available as machine context, as well as building both generation and validation loops is now design system work if your goal is to get from “this looks kinda right but still wrong” to something your team can actually use.

For design system teams, the place to be right now is building this infrastructure and figuring out how to forge the speed that the teams can be able to reach into quality to avoid waste. I strongly suspect design system metrics and KPIs to lean heavily towards quality because of that until we figure it out.