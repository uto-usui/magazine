---
title: "How we built a data ecosystem for AI agents"
source: "https://www.figma.com/blog/how-we-built-a-data-ecosystem-for-ai-agents/"
publishedDate: "2026-12-17"
category: "design"
feedName: "Figma Blog"
---

At Figma, we use AI in every part of our data stack. But along the way, we’ve encountered a well-known issue: Models can’t get to the correct result without sufficient business context. This includes the right tables to use for certain queries, or the appropriate interpretation of specific metrics. If we’re counting daily active users, what time zone do we use to determine when a day ends? Without context, AI models will guess and give subtly incorrect or inconsistent results.

Leaving it up to individual data scientists to figure out what context to provide, and when, would lead to a lot of extra work and fragmentation. Instead, we wanted to create a more scalable solution: a system for sharing context across our entire data organization, one that we could maintain and build on long term, that all of our AI tools would automatically access.

That’s why we developed what we call Data OS, a shared system for business, context, skills and workflows for our AI agents. It aggregates an enormous amount of context that would either be scattered in various places or not recorded at all—everything from a weird gotcha, notes about a data source, or how to avoid a broad category of failure modes. And since Data OS also includes agent skills, anyone can add a skill and make it available to the rest of the team to use. With shared skills, tasks like data visualization become more predictable, while the data scientist remains in the driver’s seat.

Here, we’re sharing how Data OS manages context and skills, how it supports key workflows like data visualization, and what the results have been across our team.

![Shows concentric circles with an AI model in the center, surrounded by skills, pointers, and context provided by Data OS. Then that is surrounded by a larger circle of  trusted sources: databases, dashboards, semantic knowledge, experimentation platforms, Slack, and Google Drive.](https://cdn.sanity.io/images/599r6htc/regionalized/381ebc656b701ef57466032a8699b41f89e3f39a-3264x3264.jpg?w=1080&h=1080&q=75&fit=max&auto=format)

## [How we manage contextual knowledge](#how-we-manage-contextual-knowledge)

Context is the secret sauce that enables AI agents to complete large jobs end-to-end, without manual intervention. With Data OS, our approach is to make it as easy as possible to capture context, then apply that context behind the scenes wherever it’s useful.

Data OS is structured as a Git repository with multiple directories: a personal directory for each data scientist, a directory for each team, and a directory for the entire org. Each data scientist’s AI agents are instructed in an [agents.md](https://agents.md/) file to check for relevant context in their personal directory first, their team’s directory, and the org directory.

In the personal directory, users can save context just by asking their agent to “remember” something. Examples include:

-   Methods to tell whether a table that seemed like it was frozen and not updating correctly was actually functioning correctly
-   Correct sources of truth for analytics reference data
-   Correct formatting for technical design docs

Every machine and devbox under the data scientist’s control has access to the personal directory. This is useful for people with multiple remote boxes and a local machine: remember once, and it’s available anywhere. This is your own space to use as you want.

But what if someone wants to share a piece of context more widely? Let’s say a data table is being deprecated, and the whole team needs to avoid using it in queries. A data scientist can ask their agent to share that context—with their immediate team, another team, or all data scientists at Figma—and the context will be moved to a new Markdown file in the right place. First, however, it has to go through a governance process which checks:

1.  Is it ready to be shared? Context must be durable and repeatedly useful.
2.  Is it duplicative of something already shared with the same people?
3.  Is it safe to share, or does it contain anything sensitive?
4.  Does it have an explicit individual owner, responsible team, and asset ID? If not, we’ll make one.

All of these checks are run first by an AI agent, then approved by a team member. These guardrails ensure that the context not only creates real value for the team, but also that it’s trackable long term.

![Shows a flow chart of what happens when the agent learns something new. The user can choose to share it, causing a series of automates checks and human review. Finally, the user chooses to share it either with their immediate team or the entire organization.](https://cdn.sanity.io/images/599r6htc/regionalized/c40929548d7c1f8036293b5a8eee4d35d17c469a-3264x1398.jpg?rect=2,0,3261,1398&w=1080&h=463&q=75&fit=max&auto=format)

After the agent learns something useful, the user can choose to share it with their team or the whole organization.

### [Skills management](#skills-management)

Data scientists at Figma often build [custom skills](https://www.figma.com/blog/got-skills-make-the-figma-agent-a-better-collaborator/)

to create scalable solutions to tough challenges. Data OS supports skills in several ways. Just like with context, every user can make skills to save in their own personal space. If they find it’s useful for others, Data OS makes it easy to share skills with everyone in their team or organization.

Shared skills go through the same governance process that we have for shared context: An agent checks the skill for usefulness, potential duplication, sensitivity, and proper metadata. The only difference is that with skills, the agent also captures which prompts should (or shouldn’t) activate the skill. The user also has the option of including evals to make sure that the skill’s output is correct.

Once a skill has been shared, agents access it automatically through Data OS whenever they’re asked to do a relevant task. This way, users don’t need to continually keep themselves aware of what’s being added.

### [Trusted data sources and pointers](#trusted-data-sources-and-pointers)

Not all knowledge and skills can be governed by Data OS. Context for agents often lives in other trusted data sources—Git repos, experimentation platforms, Google Docs, Notion, and so on. For example, we may store skills to manage a certain database in the same repository as the database code itself. Or agents may need to reference important conversations in Slack.

Separate from Data OS, Figma maintains a semantic layer that describes a wide range of datasets like these, which are used by many different business analytics processes. Just as we don’t want Data OS to have duplicates of skills or context, we don’t want it to have copies of data that lives in the semantic layer. Duplication makes it unclear which is the canonical source of truth, and difficult to maintain access restrictions.

We avoid duplication using pointers, a link to a canonical source for Data OS to follow. When an agent finds a useful and durable external reference, it adds a pointer to Data OS. We maintain pointer registries (per-term and org-wide), with each entry providing a unique ID, description, topic tags, access method, and path. By explicitly registering and managing pointers, we can be sure they’re all actively being tracked. This helps prevent some common failure modes, such as pointers going stale.

Data OS considers pointers to be first-class sources of truth. Agents using Data OS will follow pointers to skills in other repositories when appropriate, and will pull in data from docs and databases using pointers just as easily as context stored within Data OS itself.

## [A deep dive on data visualization](#a-deep-dive-on-data-visualization)

Technically, there is one core data visualization skill that users or agents can invoke, and this skill calls other subskills behind the scenes depending on the use case. For instance, we have a `hex-to-figjam` skill that acquires or faithfully recreates Hex charts and places them in FigJam. We also have separate actor and critic skills.

Data visualization is central to just about everything that data scientists do. All information eventually becomes part of a narrative, and clear, thoughtful information design is critical. But a lot of this work is tedious for data scientists, who aren’t necessarily designers themselves.

Data OS includes a set of skills for creating compelling visualizations across a wide range of use cases—without replacing a data scientist’s thought process or judgment. These skills lean on our internal expertise as a design company. And they tie closely into Figma’s own tooling, which provides a great canvas for taking AI output and refining it with human creativity.

These skills let agents create:

-   **One-off charts in Figma Design.** Outputs can come in a range of visual styles—everything from simple and clear to highly eye-catching. The agent will visually review each output to ensure the design is well-composed, demonstrates proper use of visual elements, and makes good use of space and color.
-   **Flow charts in FigJam.** The agent will examine the design to ensure proper narrative flow, colors are used consistently, and there are no clear mistakes like overlapping elements.
-   **Large, comprehensive reports in FigJam and Figma Slides.** The agent will rework all visual elements into a single report, using consistent visual styles, even if they came from separate sources.

![Daily color bands show the moon’s altitude above and below New York’s horizon from September 16 to October 13, with white ticks marking moonrise and moonset.](https://cdn.sanity.io/images/599r6htc/regionalized/8d03112a6ad905e7cc4eb65e63a0bf3a4559c24f-1600x1600.png?w=528&h=528&q=75&fit=max&auto=format)

A sample chart created by an agent in Figma Design using the core data visualization skill

![Heatmap of average hourly subway entries in September 2026 shows weekday peaks at 8 a.m. and 5 p.m. and smaller weekend peaks at 4 p.m.](https://cdn.sanity.io/images/599r6htc/regionalized/613e16bfc082e0070d3f6dee0115ad7d2020f490-1640x1253.png?rect=0,1,1640,1252&w=528&h=403&q=75&fit=max&auto=format)

Another sample chart in a different visual style

![Flowchart shows how a language model learns to predict tokens, is fine-tuned with examples and feedback, and is tested before release and monitored afterward.](https://cdn.sanity.io/images/599r6htc/regionalized/b1cb0a005ff413735308f589fd07a6f998eaf2c0-2880x3180.png?w=528&h=583&q=75&fit=max&auto=format)

A sample flow chart that an agent created in FigJam

These skills also let users point an agent at a basic design created by a data scientist or designer, and automatically update hundreds of graphics in that same style.

Finally, narratives can be added to provide context on the data, such as comments about trends and what actions to take. Crucially, these insights come from the data scientist, not the AI. When a data scientist asks an agent to prepare a report, it returns the raw data and basic observations in the agent chat, and defers to the data scientist for their final narrative and perspective. Humans own the judgment calls, while the agent handles the execution: turning that direction into a finished report.

![Shows the interplay between the data scientist and the agent: the data scientist frames the question, and the agent gathers data and observations. Then the data scientist interprets the narrative. The agent produces the output, and the data scientist refines it as needed.](https://cdn.sanity.io/images/599r6htc/regionalized/9962fbd3a13fa4462540ace622dc469b88d9bad0-3264x1836.jpg?rect=2,0,3261,1836&w=1080&h=608&q=75&fit=max&auto=format)

One key part of our approach is the interplay between the agent and the data scientist, preserving the user’s judgment and control throughout the process.

### [Building the core data visualization skill](#building-the-core-data-visualization-skill)

When we were designing our core data visualization skill, our main goal was to make the outputs immediately useful. They didn’t need to be perfect, but they needed to avoid the standard issues of AI-generated visualizations, like poor visual narrative structure, overlapping lines and sections, and generally sloppy composition.

An **actor-critic approach** is a technique borrowed from reinforcement learning, which combines two components: an actor, which decides what actions to take, and a critic, which evaluates how good those actions are. The critic provides feedback that helps the actor improve its decision-making over time.

To tackle this, regardless of the use case, the core data visualization skill always employs an actor-critic approach. It first calls an actor skill that instructs the agent on how to create visual artifacts like charts, diagrams, and reports. Then it calls a critic skill that instructs the agent on how to review visual artifacts. The agent judges artifacts against a wide range of criteria, including data integrity, message effectiveness, hierarchy and composition, typography, accessibility, and more.

Crucially, we built the critic skill first. We collected a corpus of over 500 examples of good design and bad design, including published works in the field of information design and internal design compilations. We then asked an agent to build the critic skill by finding a set of rules that would consistently be able to accurately separate good design from bad, on all of the important axes we’d identified, aided by human guidance.

When this skill passed review from human testers, we proceeded to use it to build the actor skill. We tasked our AI agent with creating a skill to make Figma designs for a wide range of use cases, and then we ran each output by the critic. The critic provided a judgment about the quality of each output. Any time the critic caught issues, we asked our agent to update the actor skill to avoid making the same kind of mistake again. This continued on an autonomous loop, until the actor’s outputs consistently received strong positive feedback from the critic.

This method proved highly effective—we found that modern AI agents are highly effective in building ambitious projects, as long as they have a good way to check the quality of their work. In this case, the critic skill served as that objective function. While this skill required a lot of time and effort, the rest of the process was straightforward. We’re planning to replicate this approach for building other skills.

## [Usage and adoption](#usage-and-adoption)

Today, Figma’s data scientists, engineers, analysts, and researchers use Data OS to work more efficiently.

We recently surveyed the data team that piloted Data OS, and nearly six in ten respondents reported using Data OS to save and recall context, while over half used it for visualization and reporting. Users of the data visualization skill have noted that it saves them significant amounts of repetitive effort—one data scientist observed that a single use can save over 12 hours of work.

At Figma, we sweat the small details, and care about sharing great things, even internally. When used the right way, AI can accelerate that process, amplifying human taste and raising the floor for craft.