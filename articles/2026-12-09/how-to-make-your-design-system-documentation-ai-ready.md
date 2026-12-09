---
title: "How To Make Your Design System Documentation AI-Ready"
source: "https://smashingmagazine.com/2026/12/how-make-design-system-documentation-ai-ready/"
publishedDate: "2026-12-08"
category: "design"
feedName: "Smashing Magazine"
author: "hello@smashingmagazine.com (Luke Murphy)"
---

-   11 min read
-   [Design Systems](https://smashingmagazine.com/category/design-systems), [AI](https://smashingmagazine.com/category/ai), [Tools](https://smashingmagazine.com/category/tools)

What happens when AI agents read your design system documentation? Drawing on around 1,000 agent runs, Luke Murphy shows what agents do with your docs, where they fall over, and what you can change on the page.

For most of the last decade, the design system has been the thing everyone agreed was important and nobody wanted to fund. Our small design system teams have been constantly battling to make people care about what we’re doing, and trying to justify our existence. Then, everyone started building with AI.

Folks who had never opened a code editor are now making stupid amounts of prototypes, and a fair chunk of it is ending up as real product code. In zeroheight’s [State of AI in Design Systems report](https://zeroheight.com/resources/state-of-ai-in-design-systems/?utm_source=Smashing_Mag&utm_medium=referral&utm_campaign=smashing-article-2026-12-08&utm_content=state-of-ai-report) this year, 82% of the 123 practitioners we surveyed said their team uses AI in some form, and 61% said that use had gone up significantly in the last year.

The trouble is what comes out the other end. 59% told us UI is being built outside the design system, and half said other teams’ AI use is causing real problems. The top worry people had about AI was the **quality** of what it produces, which even surpassed their worries about their own job security.

So who do you call when everything being built needs to be consistent and good, all at once? All of a sudden, our unloved design system has become the saviour. It’s the one place that already says what “right” looks like, and the quickest way to get an agent to build the right thing is to tell it what the right thing is.

Cue a frantic scramble to get that context in front of the tools. Nearly half the teams in the survey (48%) already run an MCP server. However, only **17%** rate their documentation as “very AI-ready”, so a lot of us have laid the pipe before checking whether it’s liquid gold or poop flowing through it.

Surely there was a way to build something that would check how agent-ready your documentation is? In October of this year, I released [DS ARC](https://zeroheight.com/arc/?utm_source=Smashing_Mag&utm_medium=referral&utm_campaign=smashing-article-2026-12-08&utm_content=ds-arc), a **free tool** that points an AI agent at your design system documentation and asks it the things a developer would ask. Which component do I use for this? What props does it take? Which token is the border colour? It gives you **an audit of machine-readability** using a rubric based on the Design System Documentation Spec, and provides you with the transcripts of how the agents ran against your documentation.

[![DS ARC](https://res.cloudinary.com/indysigner/image/fetch/f_auto,q_80/w_400/https://files.smashing.media/articles/how-make-design-system-documentation-ai-ready/ds-arc.png)](https://zeroheight.com/arc/)

[DS ARC](https://zeroheight.com/arc/). ([Large preview](https://files.smashing.media/articles/how-make-design-system-documentation-ai-ready/ds-arc.png))

I expected the failures to be about plumbing. Most of the advice on making a design system “AI-ready” is about plumbing (MCP servers, llms.txt files, token pipelines, component contracts), and it’s largely good advice. However, after around **1,000 runs** against hundreds of design systems, the thing that kept tripping the agent up was the **writing**. The docs had been written for a reader who already knew most of the answers.

That reader is us, of course. We skim the page, then message the person who built the thing. An agent does none of that. It reads what’s on the page, takes it literally, and then either says it doesn’t know or (worse) has a go anyway.

So this is a piece about writing, not plumbing. What does an agent do with your docs, where does it fall over, and what should you change on the page?

## What Does An Agent Actually Do With Your Docs?

The test is pretty boring. DS ARC reads up to 40 pages of a documentation site the way an agent fetches them, with plain HTTP and no browser to try and replicate how an agent would read those pages. It then gives the agent eight jobs:

1.  Choose a component for a described need,
2.  Choose between two similar components,
3.  Tell apart components with look-alike names,
4.  List a component’s props, with types and defaults,
5.  Give the allowed values for a prop,
6.  Find an exact token,
7.  Name the keyboard interactions,
8.  Say what to do about a component that doesn’t exist.

Each job gets up to eight tool calls, and any question with a single right answer is asked up to five times, because LLMs love to deliver completely different answers if there’s any ambiguity.

[![The eight jobs as they ran against Carbon's public documentation on 4 November 2026.](https://res.cloudinary.com/indysigner/image/fetch/f_auto,q_80/w_400/https://files.smashing.media/articles/how-make-design-system-documentation-ai-ready/2-smashing-zh-dsarc-carbon.png)](https://files.smashing.media/articles/how-make-design-system-documentation-ai-ready/2-smashing-zh-dsarc-carbon.png)

The eight jobs as they ran against Carbon's public documentation on 4 November 2026. ([Large preview](https://files.smashing.media/articles/how-make-design-system-documentation-ai-ready/2-smashing-zh-dsarc-carbon.png))

## Where Does It Go Wrong?

The failures sort into three piles. A gap is where the answer isn’t in the docs. Ambiguity is where the same question gets different answers on different runs. Hallucination risk is where the agent answers but can’t point to a real page that backs it up.

Gaps were the most common, and the biggest one was **props**. In my pilot runs, three of the four systems couldn’t answer a props question at all. These are mature, well-loved systems, so the information exists somewhere, but it wasn’t on the page as text the agent could read. A person clicks through and finds the answers they’re looking for. The agent reports that the props aren’t documented, which, from where it’s sitting, is the truth.

Ambiguity turned up wherever the answer was prose. Short answers (a token name, a yes or no) came back the same every time, but longer ones didn’t. When I asked the same question of the same docs over and over, the answers shared between 28 and 61% of their words. In one case, an identical prompt against identical docs returned a full answer on one run and “not documented” on the next. If a developer on your team asks twice and gets two answers, which one ships?

Then there’s **accessibility**. One system described its components as “keyboard accessible” on page after page and never said which keys did what. It reads fine to a person, because we fill the gap with what we already know about how a menu or a dialog behaves. It’s like having a recipe that says “season to taste”, which is fine if you’ve eaten the dish and know what it’s supposed to taste like, and useless if you haven’t. Unfortunately, LLMs don’t have taste buds.

## How Do You Write For A Reader That Takes You Literally?

The most useful structure I’ve found for this is the [Design System Documentation Spec](https://designsystemdocspec.org/) (DSDS), a schema created by PJ Onori. It’s worth noting that this is a community draft, and it’s still changing, although there’s now a [W3C community group](https://www.w3.org/groups/cg/designsystemdocs/) working on the same problem, born out of the original spec. It’s a great early resource for what we’re trying to do, and unsurprisingly, the failures I was seeing were documented in the spec as things you should focus on.

### Put the API On The Page As Data

Props, types, defaults, and token values need to exist as text, ideally generated from the code. DSDS doesn’t try to redefine this bit; it points at the formats that already do it (Custom Elements Manifest for component APIs, the Design Tokens format for values). In my scoring, this carries more weight than anything else, because it’s the difference between the agent answering and the agent giving a useless shrug and making something up.

[![Props as text in Baseline, zeroheight's demo design system: every prop with its type and default, plus the type definitions an agent can quote.](https://res.cloudinary.com/indysigner/image/fetch/f_auto,q_80/w_400/https://files.smashing.media/articles/how-make-design-system-documentation-ai-ready/1-smashing-zh-props-table.png)](https://files.smashing.media/articles/how-make-design-system-documentation-ai-ready/1-smashing-zh-props-table.png)

Props as text in Baseline, zeroheight's demo design system: every prop with its type and default, plus the type definitions an agent can quote. ([Large preview](https://files.smashing.media/articles/how-make-design-system-documentation-ai-ready/1-smashing-zh-props-table.png))

### Say How Strong A Rule Is

DSDS gives every guideline a level: must, must-not, should, or should-not. Compare that with _“avoid using more than one primary button where possible.”_ Is that a law or a preference? An agent can’t read tone, so it either treats everything as optional or everything as sacred. That approach to ambiguity is how you end up with inconsistent interfaces, _despite_ it being documented.

[![The rule-strength guideline from Carbon's report: nine pages state rules, none separates a requirement from a description.](https://res.cloudinary.com/indysigner/image/fetch/f_auto,q_80/w_400/https://files.smashing.media/articles/how-make-design-system-documentation-ai-ready/rule-strength-guideline-carbon-report.png)](https://files.smashing.media/articles/how-make-design-system-documentation-ai-ready/rule-strength-guideline-carbon-report.png)

The rule-strength guideline from Carbon's report: nine pages state rules, none separates a requirement from a description. ([Large preview](https://files.smashing.media/articles/how-make-design-system-documentation-ai-ready/rule-strength-guideline-carbon-report.png))

[![What stated strength looks like: the 'For Agents' tab on Baseline's Button page.](https://res.cloudinary.com/indysigner/image/fetch/f_auto,q_80/w_400/https://files.smashing.media/articles/how-make-design-system-documentation-ai-ready/3-smashing-zh-hard-rules.png)](https://files.smashing.media/articles/how-make-design-system-documentation-ai-ready/3-smashing-zh-hard-rules.png)

What stated strength looks like: the 'For Agents' tab on Baseline's Button page. ([Large preview](https://files.smashing.media/articles/how-make-design-system-documentation-ai-ready/3-smashing-zh-hard-rules.png))

### Write Down What Isn’t Allowed

Most of us document the happy path. However, an agent asked for a small destructive ghost button will happily make one unless something tells it that combination doesn’t exist. Invalid combinations are probably the cheapest thing on this list to add, because your team already knows them by heart.

### Name The Keys

Enter, Space, Escape, the arrow keys, where focus goes when something closes. If your docs say “keyboard accessible”, an agent has nothing to build from.

[![Keys named one row at a time on Baseline's Select page, including the ones that don't work yet.](https://res.cloudinary.com/indysigner/image/fetch/f_auto,q_80/w_400/https://files.smashing.media/articles/how-make-design-system-documentation-ai-ready/4-zh-keyboard.png)](https://files.smashing.media/articles/how-make-design-system-documentation-ai-ready/4-zh-keyboard.png)

Keys named one row at a time on Baseline's Select page, including the ones that don't work yet. ([Large preview](https://files.smashing.media/articles/how-make-design-system-documentation-ai-ready/4-zh-keyboard.png))

Here’s a made-up example of the kind of thing I mean:

> Buttons are keyboard accessible. Use primary buttons sparingly and avoid pairing them with other prominent actions where possible.

And the same guidance, rewritten:

-   **Must**: Use at most one primary button per view.
-   **Must not**: Combine the ghost variant with the destructive tone. Use the secondary variant instead.
-   Enter and Space activate the button. Tab moves focus to it. A disabled button doesn’t take focus.

If you want to go the whole way, the first two of those look like this in DSDS:

```
kind: component
id: button
name: Button
sections:
  - kind: guidelines
    for: all
    items:
      - level: must
        statement: Use at most one primary button per view.
        checkedBy: manual
      - level: must-not
        statement: Combine the ghost variant with the destructive tone.
        checkedBy: automated
```

I don’t think of this as writing for robots at the expense of people. A new starter gets as much out of _“must not combine ghost with destructive”_ as the agent does.

## Does A Well-structured Page Mean An Agent Can Use It?

Not necessarily. DS ARC gives you two numbers: a machine-readability score against 12 guidelines drawn from DSDS, and how many of the eight jobs the agent passed. I assumed they’d move together. Then I looked at two public systems that both ran in November:

System

Machine-readability

Props available as data

Jobs passed

Carbon

56%

17 of 17 pages

8 of 8

Another public system

44%

0 of 30 pages

8 of 8

[![Carbon's top-levelstats: a middling machine-readability score, and every job passed.](https://res.cloudinary.com/indysigner/image/fetch/f_auto,q_80/w_400/https://files.smashing.media/articles/how-make-design-system-documentation-ai-ready/carbon-top-level-stats.png)](https://files.smashing.media/articles/how-make-design-system-documentation-ai-ready/carbon-top-level-stats.png)

Carbon's top-levelstats: a middling machine-readability score, and every job passed. ([Large preview](https://files.smashing.media/articles/how-make-design-system-documentation-ai-ready/carbon-top-level-stats.png))

How does a system score 44% and pass every job? On the second system, my rubric found props available as data on none of the 30 component pages it sampled, and keyboard behaviour listed key by key on 7 of 28. The agent still listed the Button’s props, and still named the keys for a dialog. The answers were there in a form the agent could read, even though the rubric didn’t recognise it. Carbon is a similar story at 56%, with its props coming from the Storybook it links to. Structure helps an agent find the right page and trust what it finds there, but what decides the job is whether somebody wrote the answer down.

Some caveats: It’s one run per system on a sample of 40 pages. Scores moved enough between reruns of borderline systems that I ended up taking the “grading” of each system off the report, because it wasn’t reliable enough. I also threw out one guideline when I realised it favoured systems hosted on zeroheight. Bias helps nobody with a free tool like this.

Still, I think it changes where you spend your time. If you’ve got a quarter to make your docs agent-ready, I’d fill the gaps before restructuring anything. That’s the opposite of what most of us reach for, because a new schema is a far more enjoyable project than writing out the keyboard behaviour of 60 components.

## How Do You Keep It True Once It’s Written?

Everything above starts going stale the day after you fix it, because the code keeps moving and the docs don’t. The helpful irony is that the same agents can do a lot of the upkeep.

I’ve been building [a scheduled agent](https://zeroheight.com/mcp/use-cases/drafting-documentation-automatically-when-design-or-code-changes/?utm_source=Smashing_Mag&utm_medium=referral&utm_campaign=smashing-article-2026-12-08&utm_content=mcp-scheduled-agent) that watches for changes in Figma, Storybook, and the component code, then drafts the documentation update for a person to review. Two rules have come out of that which I’d pass on.

-   First, **generate whatever can be generated**. Props tables and token values should come straight from the code, which leaves the human writing for the things only humans know (when to use it, why, what not to do).
-   Second, **when design and code disagree, the agent should flag the drift and stop**. If a component changed in Figma and not in code, documenting either one means you’ve automated writing down the wrong answer.

One of the things that excites me about this is that we’re finally getting a good workflow for keeping our documentation in sync, no matter where that information lives. So much of what we need to document is a job of transcribing things like props, variants, and tokens from one place (like Figma, Code, or Tokens files) into another (your documentation site). Having this automated takes so much work off our plate and allows us to get closer to providing a _useful_ single source of truth for your design system.

You don’t need my tool, or anyone’s, to find out where you stand. Here’s the version you can run by hand:

1.  Turn JavaScript off and load a component page. Is the content still there?
2.  Pick one component. Can you copy its props, types, and defaults as text?
3.  Search your docs for “accessible”. Does each mention say which keys do what?
4.  Find a rule containing “avoid” or “where possible”. Is it a must or a should?
5.  Name one combination of props that shouldn’t exist. Is it written down anywhere?
6.  Ask an agent the same question about your docs five times. Do you get the same answer?

Should you throw your existing documentation out the window and restructure the whole thing for agents? Probably not yet. Should you go through it and write down the things you’ve been leaving people to work out for themselves (the props, the keys, the combinations that aren’t allowed)? Definitely.

Our unloved design system only gets to be the saviour if it can answer the question it’s being asked. The pipe is already laid, so it’s worth an afternoon checking that you’re not serving poop through it.

![Smashing Editorial](https://www.smashingmagazine.com/images/logo/logo--red.png) (yk)