---
title: "Workflow lab: From existing code to editable designs with MCP"
source: "https://www.figma.com/blog/workflow-lab-mcp/"
publishedDate: "2026-12-14"
category: "design"
feedName: "Figma Blog"
---

_Welcome to Workflow lab, where we present [a sample workflow](https://www.figma.com/blog/workflow-lab-specs-and-the-figma-agent/)_

_using Figma products and tools._

When I build directly in code, my Figma designs don’t always keep up. [Figma’s Model Context Protocol (MCP) server](https://www.figma.com/blog/the-tldr-on-mcp/)

lets me quickly bring the app’s current screens onto the canvas, where I can review the experience and ask a coding agent to make design changes without recreating the screens by hand.

In this workflow, I’m redesigning part of the onboarding experience for Tally, a fictional web app that automatically sends bank transactions to tools like Google Sheets and Airtable. Follow along as I work through the design before changing the production code.

## [The problem](#the-problem)

Usage data from Tally indicates that customers drop off when they’re prompted to connect their bank account in the onboarding flow. The app doesn’t clearly explain what happens after they take this action, so I suspect the lack of communication makes users hesitant to connect their accounts. I’m redesigning that step so it shows customers how their bank transactions will appear in their chosen tool once connected, and why that connection is valuable.

Onboarding flows can be tricky. Users can take different paths through setup, and some routes need extra information. I originally built these pages one at a time in code, without considering how they worked together. To understand what users see before and after the bank connection step, I want to review the full onboarding flow in Figma.

[Figma’s MCP server](https://www.figma.com/blog/4-ways-were-using-our-mcp-server-at-figma/)

lets Codex bring the existing screens onto the canvas as design frames and edit them from my instructions. I can focus on improving the experience without having to recreate the screens by hand.

## [Bring the existing flow onto the canvas](#bring-the-existing-flow-onto-the-canvas)

Because I never designed this existing onboarding flow in Figma, I don’t have any design frames to work from. But I _can_ capture what I already have from the existing Tally app. [After connecting Codex](https://help.figma.com/hc/en-us/sections/44601682035607-Get-started) to Figma’s MCP server, I prompt: `Capture the onboarding flow pages into Figma, and arrange them in sequence.`

Codex captures each page of the app and places the screens in order on the Figma canvas. Now I can see the full flow end to end. To carry out that request, Codex uses the `generate_figma_design` tool through Figma’s MCP server to capture the app’s pages and bring them onto the canvas as design frames.

![Tally’s existing onboarding screens arranged left to right: account signup, choosing a destination for bank transactions, and connecting Google Sheets with a sample transaction table.](https://cdn.sanity.io/images/599r6htc/regionalized/3f7617987a0be9896107b87744787fa9abda2902-6416x2384.png?rect=0,1,6416,2382&w=1080&h=401&q=75&fit=max&auto=format)

The existing onboarding screens—from signup to connecting Google Sheets—laid out in sequence on the Figma canvas

I can see all the screens together on the canvas, making it easier for me to work through the experience holistically and visualize the many routes a user could take.

## [Review and refine the flow](#review-and-refine-the-flow)

Now comes the heavy lifting: walking through the onboarding process from start to finish. I bring reference images and screenshots onto the canvas of other onboarding flows that I’ve used and thought worked well, then look at them side by side. What do I like about them? What do they have in common? What do they leave out? How do they compare with what I’ve already built?

![Sixteen onboarding reference screens from other products, grouped by patterns such as product choices, preview cards, and secondary options, with notes comparing their layouts.](https://cdn.sanity.io/images/599r6htc/regionalized/3f82b721ca45d79f94770f0bd1382696621afe8c-5232x4641.png?w=1080&h=958&q=75&fit=max&auto=format)

Reference screens from other products, grouped by onboarding patterns to compare and draw ideas from

After gathering my thoughts, I review the frames of the existing onboarding flow on the Figma canvas. The first step asks users where they want to send their bank transactions. I start by focusing on the page for those who choose Airtable, which previews how their transactions will appear there and lets them connect their Airtable account. I want this page to better preview these transactions. I use Figma’s comment tool to click on specific elements and leave notes describing the changes I want to make, like: “Remove this section,” “Only present two options for the user,” and “Increase the size of the hero section.” Once I’m happy with that design, I’ll use it as the basis for the setup pages for Google Sheets, Notion, and the other tools.

When my feedback is on the canvas, I ask Codex to take a first pass at the redesign. I prompt Codex: `Design the Airtable connection page, based on the comments I’ve added on the existing design.` Figma’s MCP server gives Codex access to the comments and design frames in my file, so it can read my feedback and edit the designs to address it.

After a few rounds of iterating on the designs with Codex, I have a version I’m happy with. By showing users a more detailed preview of their Airtable dashboard, it clarifies the intent of onboarding, hopefully making it more likely a customer will finish the process.

![Tally’s Google Sheets connection screen, showing a preview of bank transactions in a spreadsheet and a “Connect Google account” button.](https://cdn.sanity.io/images/599r6htc/regionalized/c9ecf7a9d66d33c725d809cedf69fa401372954a-3216x2428.png?rect=0,1,3216,2427&w=1080&h=815&q=75&fit=max&auto=format)

The redesigned Airtable connection page previews how bank transactions will appear once users complete setup.

Now, the Airtable redesign becomes a starting point for updating the other connection pages. I ask Codex to apply the same design and layout to the other pages where users connect like Google Sheets (shown below) and Notion.

![Tally’s original Google Sheets connection screen, with a sample transaction table, a “Connect account” button, and a disabled Continue button.](https://cdn.sanity.io/images/599r6htc/regionalized/f9c76f5896bec04458d7cf9c8efeb3fc4a8e0bf5-3840x2824.png?rect=0,1,3840,2823&w=804&h=591&q=75&fit=max&auto=format)

The original Google Sheets connection page previews transactions in a plain table.

![Tally’s Google Sheets connection screen, showing a preview of bank transactions in a spreadsheet and a “Connect Google account” button.](https://cdn.sanity.io/images/599r6htc/regionalized/cae78b9746b1345b05596ccaa6be30453706507f-4536x2847.png?rect=2,0,4533,2847&w=804&h=505&q=75&fit=max&auto=format)

The updated Google Sheets page applies the Airtable redesign’s layout, giving users a more realistic preview of where their transactions will appear.

## [Connect the screens into a clickable prototype](#connect-the-screens-into-a-clickable-prototype)

The design updates are now in place across the connection pages, so the frames already laid out on the canvas show the updated onboarding experience. Next, to get closer to how the experience will feel in practice, I ask Codex to connect the screens into a quick clickable prototype: `Wire up the onboarding flow as a prototype, factoring in all the branches and routes a user can take.`

I can see those connections in [Figma’s prototype view](https://help.figma.com/hc/en-us/articles/4411431245335-View-prototype-connections), where blue connectors show how the screens link together and where the flow branches.

![Onboarding screens arranged on the Figma canvas, with blue prototype connections mapping the different setup paths for Google Sheets, Airtable, and other tools.](https://cdn.sanity.io/images/599r6htc/regionalized/e469cc178a40c3bfa60a0c34138a68bb1ea2ed7d-8888x3556.png?rect=0,1,8888,3555&w=1080&h=432&q=75&fit=max&auto=format)

The updated onboarding screens in Figma’s prototype view, with connections showing each path through setup

## [Test the flow with a code layer](#test-the-flow-with-a-code-layer)

The final step before building is to turn the prototype and frames into [a code layer](https://www.figma.com/blog/design-together-with-code-layers/)

—an interactive prototype backed by running code on the canvas. I select all the work I’ve done so far and ask

[the Figma agent

![World Peas website design in Figma beside an agent conversation showing a request to replace the main image with a close-up mushroom photograph.](https://cdn.sanity.io/images/599r6htc/regionalized/e45f20141c28283bd8a1a0a1889c5f8e9befd922-7680x4320.png?w=7680&h=4320&q=75&fit=crop&crop=focalpoint&auto=format)

### 6 easy ways to use the Figma agent right now

From making designs more expressive and automating busywork, to exploring more possibilities on the canvas, here are six ways to push designers further with the Figma agent.



](https://www.figma.com/blog/6-easy-ways-to-use-the-figma-agent-right-now/)

to build it for me, prompting `Convert this onboarding flow to a code layer.`

![Figma agent prompt reading “Convert this onboarding flow to a code layer,” with selected design frames and prototype connections visible behind it.](https://cdn.sanity.io/images/599r6htc/regionalized/007df27b9e5f2813f5c5c7a58bb503611f49c07b-3392x1736.png?rect=0,1,3392,1734&w=804&h=411&q=75&fit=max&auto=format)

The Figma agent takes all the frames, the connections between them from the prototype, and any additional metadata on the page as context to build out my prototype. What it generates is a real, code-backed app that I can interact with on the canvas and share with my team. Compared with the static prototype I built before, this gets me one step closer to how it will feel in production, and I can start testing things like validation states, accessibility, and animations.

## [The path to production](#the-path-to-production)

With the prototype built out, I can start writing production code. I can give Codex a link to the Figma file so it can use the designs and decisions I’ve worked through to start making changes in the codebase alongside me. From there, my team and I will build the feature, create a pull request for review, and merge the approved changes for release.