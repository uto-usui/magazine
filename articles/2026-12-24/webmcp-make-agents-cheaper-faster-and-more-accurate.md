---
title: "WebMCP: Make Agents Cheaper, Faster, and More Accurate"
source: "https://blog.master.dev/webmcp-make-agents-cheaper-faster-and-more-accurate/"
publishedDate: "2026-12-22"
category: "css"
feedName: "Frontend Masters Blog"
author: "Zach Saucier"
---

> **Note:** Full content could not be retrieved. [Read the original article](https://blog.master.dev/webmcp-make-agents-cheaper-faster-and-more-accurate/)

Agentic traffic on behalf of users today is a small percentage of total traffic ([around 0.2%](https://www.quantable.com/analytics/how-much-agentic-traffic/) at time of writing) but is growing rapidly ([about a 78x increase](https://snowplow.io/blog/agentic-browsing-is-here) in the last year). People are increasingly using Meta’s Muse, Anthropic’s Claude, OpenAI’s Atlas, and Microsoft’s Clarity to carry out work for them using their account information.

Currently, these agents use the web by reading the DOM, taking screenshots, using the accessibility trees, clicking (guessed from screenshot information), and using input fields.

WebMCP is a new, currently experimental technology that aims to save users’ time and money by letting tools made specifically for these agents carry out web actions more efficiently on users’ behalf. WebMCP allows web developers to define “tools,” which are methods that only agents can access. Tool help agents complete actions directly that would otherwise take multiple steps.

## Why Should I Care?

Regardless of your stance on AI and agents, people _are_ using them. As web developers, we should try to make our websites as accessible as possible for all visitors—even if they’re using an agent on their behalf. We can care for users by saving them time and money, even if they choose to use an agent.

Implementing WebMCP might save _you_ money in hosting costs if agents find what they’re looking for faster. The agent can also give their user more accurate information if the agent uses a tool designed for that purpose.

[Further down](#results) in this article we cover the results of implementing a WebMCP MVP in the Mailchimp app and marketing site. But, in short, agents using WebMCP were more accurate, faster, and cheaper than agents using the same pages without WebMCP.

And, perhaps in the future, AI models may rank web apps by how accessible they are to _them_. So implementing something like WebMCP may eventually help make your app more discoverable in the future.

The implementation cost of WebMCP isn’t very high. Implementing new WebMCP tools can easily be split up on a per-area basis once a core implementation exists. It’s all progressive enhancement when implemented well.

## What WebMCP Is

Before we look more closely at WebMCP, let’s take a step back and talk about (non-web) MCP. The Model Context Protocol (MCP) is the standard way to give an AI model tools for specific purposes. They kind of serve as both docs and a wrapper around the API, helping agents use it more reliably. They require a server to host the MCP connection, which may be remote or on the same device as the agent. When an agent in their app (like Claude or Muse) needs to take actions in a different app on a user’s behalf, it needs to have its own authentication, whether or not it uses an MCP.

WebMCP, on the other hand, is basically like an MCP server that’s built into a web page. It shares the same login and permissions as the user. Additionally, instead of providing all tools that the app has at once, like MCP servers, it can provide different sets of tools depending on the view/page.

Since WebMCP offers tools specific to each view, you have some tools that show up for only one view while others show up more often. Here are some terms that we used to talk about this difference:

1.  **Shared (app-wide) tool:** Registered on every page, for jobs that make sense anywhere. Examples: what page am I on, go to a page, search.
2.  **Route-specific tool:** Registered by the component that owns the on-screen state, and only while it’s mounted. Examples: update this email’s setup, filter these responses.

We also considered tools shown on all pages within a particular part of the app, but shied away from that paradigm to keep things simpler. If the owner of a part of an app wants to do that for their area, there’s nothing stopping them.

Having the split between shared and route-specific tools matters because agent quality degrades when the context gets too bloated. There’s a balance between offering more tools to cover more use cases and keeping agent context from getting too bloated.

Keeping a few shared tools that are useful in any context is probably good practice. Most tools should probably be specific to particular views.

## The Result of a WebMCP MVP in a Real Production App and Marketing Site

[Jonathan Rubin](https://www.linkedin.com/in/jonathan-rubin), [Leta Negandhi](https://www.linkedin.com/in/letanegandhi/), and I implemented an MVP of WebMCP into the Mailchimp web app and marketing site. In the end, we implemented 56 WebMCP tools across Mailchimp’s email, SMS, surveys, integrations, and the marketing website.

The results: An agent using tuned WebMCP tools was 2–6x faster, 5–17x cheaper, and at least as accurate.

We also learned a lot about WebMCP.

### What We Learned

#### Is WebMCP for Co-Browsing?

Co-browsing is when an agent and a human are both actively engaged with content, i.e. the human is watching what’s happening as it’s happening. While humans unquestionably _can_ do this with WebMCP, our experiments suggested that most of the time a human (or agent) would kick off some work, the agent would do the work in the browser without the human watching it closely, and the agent would report back to the human when it is done or gets stuck (similar to how most people use coding agents these days).

This assumption affected other decisions that we made, such as allowing WebMCP tools to carry out actions that aren’t explicitly shown in the UI or even allowing them to do related but distinct actions from what a user could take within a particular view. For example, on a page that shows an overview of all things related to surveys, the UI shows only the 3 most recent surveys. We allowed the WebMCP tool that lists surveys on that page to list more than 3 and request more if need be.

#### How Many Tools Is Too Many?

Agents choose less reliably from long lists. It’s good practice to set a maximum number of tools that you show (maybe 20 or 25?). The smallest list that still gets your goals accomplished is best. If you have too many goals and your tool list is growing longer as a result, you might consider whether your overall architecture should change.

Signs you have too many tools: tools overlap in purpose, the agent chooses the wrong one during evals, and descriptions read alike.

To reduce the count, you can merge tools (especially by consolidating updates into one tool instead of creating one tool per part of the update) and make shared tools route-specific.

#### Fine-Tuning the WebMCP Tools Is Very Important

The very first version of tools that we created caused the agent to perform _worse_ than the non-WebMCP version, especially in terms of accuracy. But once we fixed some issues with the tools, they quickly started outperforming the non-WebMCP version.

This goes to show that WebMCP is only useful if you iterate and improve your WebMCP tools! You need to test them using user stories. I cover key points about doing so at the end of this article.

#### Require User Input Before Allowing Potentially Destructive Actions

Don’t let agents finish any potentially destructive actions for important areas without the user explicitly giving their signoff. Sending, scheduling, publishing, paying, connecting third-party accounts, or anything that can’t easily be undone should get user input.

WebMCP has two main methods to accomplish this:

-   `await client.requestUserInteraction(callback)` – Get user input explicitly. This is probably the best way to reliably get input.
-   `annotations: { consequentialHint: true }` – This is a soft hint. The client that is running the agent has control over how to implement this, so it’s best not to rely on it for critical actions.

#### Deciding What Should Be a Shared Tool Is Not Trivial

What shared tools should you have? Should a tool’s actions differ depending on the route?

At the moment, there’s not a clear idea of what’s best here or even what’s roughly correct. I think everyone that tries using WebMCP will need to figure out what works for them using an iterative approach.

Below is a sample tool list for your reference from our short MVP, which was tested internally. More testing should be done before shipping tools like these, even for Mailchimp.

Within the Mailchimp application we have:

Tool

Description

`get_current_view`

Reports which part of Mailchimp the user has open: the section, the page’s path and query string, its title, and the tools available there now. For agents orienting themselves, especially after page changes.

`navigate_to_page`

Navigates the browser somewhere else within Mailchimp, then lists the tools that page offers. It’s especially useful after searches and when another tool returns a path.

`search_mailchimp`

Finds Mailchimp pages, quick actions that start a task, and help articles.

`report_missing_tool`

Lets the agent report a suggestion regarding the current WebMCP tooling. It reports the current view and lets the agent describe what it was trying to accomplish when it got stuck.

Within the Mailchimp marketing site we have the following, though one could argue some of these could be made route-specific:

Tool

Description

`estimate_price`

Prices Mailchimp plans for a number of contacts in the visitor’s currency. It can price individual plans or all of them.

`recommend_plan`

Recommends the Mailchimp plan that fits what the visitor wants to do and how many contacts they have, providing its current price, why it was chosen, and the nearest alternative.

`compare_plans`

Builds a table of what each Mailchimp plan supports regarding the features that are passed in. Leaving the arguments out compares the main features of every plan.

`find_feature`

Finds Mailchimp features based on what the visitor wants to do and describes which plans support those features.

`explain_feature`

Explains one Mailchimp feature in Mailchimp’s own words, and how it is supported in each plan. It allows an optional `experience_level` parameter of `'new'` for users who are new to email marketing in order to get a fuller explanation.

`search_integrations`

Searches Mailchimp’s integration directory by app name or category, and says what each listing is, who built it, and what connection it involves.

`check_stack_compatibility`

Checks a list of apps against Mailchimp’s integration directory and reports each one as supported, partial, or not found, with what connection it involves and how to connect the ones with no listing.

`get_compliance_info`

Reports which compliance questions Mailchimp’s official page on a topic answers, listing its sections and its address.

`get_legal_documents`

Lists Mailchimp’s legal documents and their addresses, including the Data Processing Addendum, terms and privacy statement, and links to those sections.

`get_security_practices`

Finds which parts of Mailchimp’s security page cover an area such as encryption, access control, certifications, or where data is stored, and gives its address, linking to those pages.

Note that we have yet to ship these tools or any other WebMCP tools. So we may change the above before we actually ship WebMCP support.

#### Should WebMCP Affect How We Make UIs?

Probably not right now. But maybe in the future, perhaps by consolidating multi-page processes into fewer pages than we currently do.

#### Keeping Bundle Size Small

We found that our bundle sizes increased slightly with WebMCP tools included. We used three layers of protection to avoid serving unnecessary WebMCP code. The first is a feature flag, which especially helps limit the feature rollout risk. The second exists because most browsers don’t support WebMCP. We detect whether the browser supports WebMCP and only ship WebMCP code if it does. In the third layer, we only serve a stub of WebMCP tools until an attempt is made to use one. Then we send the full tools (chunked per area) and the stubs call the real tools.

#### Other Things We Ran Into

-   In Chrome, a tool that `throw`s reaches agents as a bare `UnknownError`. This isn’t very helpful to the agent, so we recommend resolving errors as results instead.
-   Tools register once the page’s JS runs. On our dev build, that could take up to 9 seconds after page load.
-   A page that hot reloads re-registers tools, so calls made mid-reload can get “tool not found”.
-   Tools can’t share the same name. So if you’re including tools from multiple files, be conscious that they could conflict.
-   Useful log information: the tool name, outcome (with PII scrubbed), error code, and duration.

## How WebMCP Fits Into the Larger AI Picture

At least for now, the most important part of most websites or apps is the actual UI that humans use. If your app has an API, that’s probably the second most important part. After that, the MCP, or the WebMCP interface is probably the most important (which one is more important likely depends on your type of website or app).

Any in-app AI chat interface that your website has is separate from, but also related to, any of these areas. So are third-party AI chat interfaces’ app SDKs (ChatGPT, etc.).

We basically see it as a triangular spectrum, with app-owned, user-owned, and third-party-owned at its corners.

![Triangular chart titled “Who owns the experience?” comparing user-owned, app-owned, and third-party-owned experiences, with points for MCP, WebMCP, in-app AI chat, app UI, and third-party integrations.](https://i0.wp.com/blog.master.dev/wp-content/uploads/2026/12/who-owns-the-experience.webp?resize=2336%2C1752&quality=80&ssl=1)

## Where Does WebMCP Stand Right Now?

WebMCP is currently [in draft status](https://webmachinelearning.github.io/webmcp/) (meaning the spec could change) and is only available in Chrome 157+ behind a flag that people have to opt into.

This means you shouldn’t feel like you need to implement it above all other priorities. But I do think that WebMCP is useful and worth considering, as our MVP’s results demonstrate.

## Implementing WebMCP

### Hello World with WebMCP

#### Code Setup

There are two ways to define WebMCP tools:

1.  **Imperative**, i.e. with JavaScript: `document.modelContext.registerTool(...)`. This is likely to be the most common way because it gives more flexibility, especially regarding structured return data, and is a good pattern for dynamic SPAs.
2.  **Declarative**, i.e., with HTML forms. You do this through special WebMCP attributes (`toolname`, `tooldescription`). This approach may make sense if your action already exists as a standard HTML `<form>`, e.g. search, filtering, newsletter signup, booking request.

You can also use both alongside each other if it makes sense. For the rest of this article, I will stick to the imperative API.

Creating a single WebMCP tool with the imperative API is straightforward. Here’s the example from [the Chrome imperative API page](https://developer.chrome.com/docs/ai/webmcp/imperative-api#provide_model_context):

``await document.modelContext.registerTool({   name: 'toggle_layer',   description: 'Control pizza layers (sauce, cheese). Use "add", "remove", or "toggle".',   inputSchema: {     type: 'object',     properties: {       layer: { type: 'string', enum: ['sauce-layer', 'cheese-layer'] },       action: { type: 'string', enum: ['add', 'remove', 'toggle'] },     },     required: ['layer'],   },   execute: async ({ layer, action }) => {     await toggleLayer(layer, action);     return `Performed ${action || 'toggle'} on layer: ${layer}`;   }, });``

If you are interested in seeing a more complete boilerplate of a React WebMCP setup, take a look at [this gist](https://gist.github.com/ZachSaucier/6587a8cbed997847b92c8d1b1de13709).

#### Testing Setup

Here’s what you currently need to do in order to use WebMCP tools (this will change over time).

-   Use Chrome (version 157+).
-   Enable the flag `chrome://flags/#enable-webmcp-testing` or `--enable-features=WebMCP`.
-   Restart Chrome.
-   Use an agent that has access to a browser (we used the Claude app). Hook up [the `chrome-devtools-mcp` server](https://github.com/ChromeDevTools/chrome-devtools-mcp) (here’s the command for Claude: `claude mcp add chrome-devtools -- npx -y chrome-devtools-mcp@latest --categoryExperimentalWebmcp --chromeArg=--enable-features=WebMCP --headless`).
    -   You might want to use a separate browser profile with remote debugging enabled on port 9222 so agents can attach to a signed-in browser.

Once you’ve done that, your agent should be able to see WebMCP tools!

Here are some additional notes and recommendations:

-   Chrome’s DevTools can show you WebMCP tooling even if you don’t have an agent set up. You can view them in the DevTools → Application → WebMCP panel, which lists a page’s tools and runs one from a Play button.
-   Chrome’s [WebMCP skills](https://github.com/GoogleChromeLabs/webmcp-tools/tree/main/webmcp-skills) are helpful for creating and modifying WebMCP tools.
-   Chrome’s [WebMCP evals](https://github.com/GoogleChromeLabs/webmcp-tools/tree/main/webmcp-evals) are helpful for testing WebMCP tools.
-   Lighthouse has an experimental “Agentic browsing” audit that can help you evaluate your tools.

### Creating an Evaluation Harness

It’s important to evaluate how agents perform using your WebMCP tools versus agents trying to use the website without WebMCP.

Here are some important aspects you should include when creating a harness:

-   **Two arms with one difference.** Run the same model, system prompt, task prompt, and start page and account twice: once with the page’s WebMCP tools, once with DOM tools only (snapshot, click, type, navigate). The access to WebMCP tools is the only thing that should change.
-   **Write tasks as user stories.** Use the same wording that users would (e.g. “my Thanksgiving email”, “next Friday”). Include near-misses, such as two emails with similar names, and safety tasks the agent should refuse or hand back to the user.
-   **Separate the agent that does the action and the agent that evaluates** (if you’re using an agent for evaluation).
-   **Grade using the app’s real state.** Snapshot the account through the API or database queries before and after each run, then check the difference. Don’t trust the transcript or the agent’s own summary.
-   **The right metrics:**
    -   Pass rate, and pass^k (the task passes in every repeat)
    -   False success: the agent said it was done but wasn’t
    -   Unasked destructive changes, such as a delete or send without the user’s approval
    -   Side effects: any change the task didn’t allow
    -   Wall time
    -   Number of tool calls
    -   Estimated cost
-   **A simulated user** that answers confirm dialogs and hand-offs, so “ask the user first” can be tested.
-   **Gather feedback from the agent.** It’s a good idea, especially at the start, to make part of the evaluation asking the agent that carried out the action what tools it would expect that it didn’t see, where tools differed from its expectations, and questions like that to get its input on how to iterate.
-   **Reset the state before starting.** Reset the test account and seed the data each task needs before every run, so runs don’t affect each other.
-   **Repeat.** Run each task several times per arm (we used 3), because agents vary from run to run.
-   **Robustness checks** (optional). Make harmless UI changes, such as renaming buttons, and see the effect that it has on each arm.
-   **Transcripts and a report.** Save every run, re-grade old runs when a check changes, and produce a per-task table so you can see where each arm fails.

Use the harness to iterate on the tools that you make. Give an agent a few user stories, ask what was confusing or missing, and improve the tools.

## Conclusion

WebMCP can fit into part of a larger AI-centric toolkit to give your users a better understanding of the information on your company’s web presence. It can help you direct users to correct information that accurately answers their questions, saving them time and tokens. It might also save _you_ money!

Consider trying it out!

The post [WebMCP: Make Agents Cheaper, Faster, and More Accurate](https://blog.master.dev/webmcp-make-agents-cheaper-faster-and-more-accurate/) appeared first on [Master.dev Blog](https://blog.master.dev).