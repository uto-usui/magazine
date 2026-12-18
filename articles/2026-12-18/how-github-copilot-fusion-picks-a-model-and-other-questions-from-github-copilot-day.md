---
title: "How GitHub Copilot Fusion picks a model, and other questions from GitHub Copilot Day"
source: "https://blog.github.com/ai-and-ml/how-github-copilot-fusion-picks-a-model-and-other-questions-from-github-copilot-day/"
publishedDate: "2026-12-17"
category: "engineering"
feedName: "GitHub Engineering"
author: "Cami Williams"
---

[GitHub Copilot Day streamed live on December 15, 2026](https://github.com/events/github-copilot-day/2026-12?utm_source=day-qa-blog-day-website&utm_medium=blog&utm_campaign=github-copilot-day-during-post-event-dec-2026) to discuss the latest and greatest from the people building it and the developers putting it to work.

If you missed the event, here’s what we covered:

-   [GitHub Copilot Fusion](https://www.youtube.com/watch?v=BGAVxG5_ybs&t=840s) picks the model, or combination of models, for each task at the effort level you choose. We also partnered with Microsoft AI for Good Lab and [announced new energy savings from Copilot Fusion](https://blog.github.com/ai-and-ml/github-copilot/how-github-copilot-fusion-can-save-energy-on-coding-agent-tasks?utm_source=day-qa-fusion-energy-saving-blog&utm_medium=blog&utm_campaign=github-copilot-day-during-post-event-dec-2026): 58% lower cost than Opus 5.5 Max with Claude Code and 41% lower energy.
-   [Software factories](https://www.youtube.com/watch?v=BGAVxG5_ybs&t=2200s) in GitHub Copilot build a team’s standards, checks, and reviews into workflows that agents can run around the clock. You set the direction, review the results, and decide what merges. You can build these factories with the Copilot SDK alongside [decision models and programmatic tool calling](https://blog.github.com/changelog/2026-12-12-decision-models-in-github-copilot-cli-and-sdk?utm_source=day-qa-blog-decision-model-changelog&utm_medium=blog&utm_campaign=github-copilot-day-during-post-event-dec-2026), both now in public preview.
-   [Computer use in cloud sessions](https://blog.github.com/changelog/2026-12-15-github-copilot-computer-use-available-on-linux-and-in-the-cloud-select-an-option/?utm_source=day-qa-blog-cloud-computer-use-changelog&utm_medium=blog&utm_campaign=github-copilot-day-during-post-event-dec-2026) lets GitHub Copilot run and test apps in its cloud sandbox, then share screenshots and videos for you to review. Cloud sandboxes now have a [file browser, terminal, port forwarding, and Tailscale connectivity](https://blog.github.com/changelog/2026-12-15-new-ways-to-build-and-test-with-copilot-in-the-cloud/?utm_source=day-qa-blog-build-test-cloud-changelog&utm_medium=blog&utm_campaign=github-copilot-day-during-post-event-dec-2026), all generally available.
-   [Automations](https://blog.github.com/changelog/2026-12-15-copilot-automations-easier-sharing-and-new-tools/?utm_source=day-qa-blog-automations-changelog&utm_medium=blog&utm_campaign=github-copilot-day-during-post-event-dec-2026) can be copied between repositories, shared with a link, and attach their results to issues and pull requests.
-   In [GitHub Copilot code review](https://blog.github.com/changelog/2026-12-15-copilot-code-review-max-adaptive-security-scans-and-holiday-discount/?utm_source=day-qa-ccr-changelog&utm_medium=blog&utm_campaign=github-copilot-day-during-post-event-dec-2026), Adaptive and Max review effort, secret protection AI scan, dependency vulnerabilities, and license scans are generally available.
-   [Agent Merge in the cloud](https://blog.github.com/changelog/2026-12-15-agent-merge-in-the-cloud-adds-review-fixes-and-easier-rollout-at-scale/?utm_source=day-qa-blog-agent-merge-changelog&utm_medium=blog&utm_campaign=github-copilot-day-during-post-event-dec-2026) can address review feedback and code scanning alerts, and organizations can turn it on with one policy.
-   [Pull request artifacts](https://blog.github.com/changelog/2026-12-15-pull-request-artifacts-public-preview/) are in public preview, and [GitHub Noodles](https://blog.github.com/changelog/2026-12-15-github-noodles-in-technical-preview/?utm_source=day-qa-blog-noodles-changelog&utm_medium=blog&utm_campaign=github-copilot-day-during-post-event-dec-2026) is in technical preview by invitation.
-   Mary Shaw, an applied AI engineer at OpenAI, [demoed GPT-6.3 Astra in GitHub Copilot](https://www.youtube.com/watch?v=BGAVxG5_ybs&t=8820s) by adding 3D furniture placement to a sample online store in VS Code. [GPT-6.3 Astra is generally available in GitHub Copilot](https://blog.github.com/changelog/2026-12-11-gpt-6-3-astra-in-github-copilot/?utm_source=day-qa-blog-gpt-63-astra-changelog&utm_medium=blog&utm_campaign=github-copilot-day-during-post-event-dec-2026), including in GitHub Copilot Fusion.
-   Developer and streamer bashbunni closed the day with [an hour of live coding](https://www.youtube.com/watch?v=BGAVxG5_ybs&t=12500s) in GitHub Copilot CLI, letting GitHub Copilot Fusion choose the models while she modded Stardew Valley to add Canadian items such as craftable poutine and bagged milk.

Our live audience sent in questions through the event page, YouTube chat, and X. We put together this post to summarize and answer the 12 most frequently asked questions.

[![GitHub Copilot Day livestream](https://i.ytimg.com/vi/BGAVxG5_ybs/hqdefault.jpg)](https://www.youtube.com/watch?v=BGAVxG5_ybs)

## [GitHub Copilot Fusion](#github-copilot-fusion)

### [How does GitHub Copilot Fusion pick a model?](#how-does-github-copilot-fusion-pick-a-model)

For each request, GitHub Copilot Fusion looks at what the task needs, such as reasoning, code generation, debugging, or tool use. It then chooses the most efficient approach that meets the quality bar for your effort level, and it checks each model's real-time health and availability before routing. It uses one of three execution patterns:

-   **Single:** one model does the work. Most requests run this way.
-   **Cascade:** an efficient model writes a draft, and a judge accepts it or escalates to a stronger model.
-   **Critique:** one model drafts, other models review it in parallel, and the first model revises. The reviewers point out problems and never edit the draft.

GitHub Copilot Fusion picks from models across providers, limited to the ones your plan includes and your organization allows. That pool changes as GitHub evaluates new models. To see which models handled a response, hover over the effort level below it. For the full picture, read [about GitHub Copilot Fusion](https://docs.github.com/en/copilot/concepts/models/copilot-fusion?utm_source=day-qa-blog-fusion-docs&utm_medium=blog&utm_campaign=github-copilot-day-during-post-event-dec-2026) and check out [our latest blog](https://blog.github.com/ai-and-ml/copilot-fusion-1-among-coding-agents-at-one-third-the-cost/?utm_source=day-qa-blog-fusion-blog&utm_medium=blog&utm_campaign=github-copilot-day-during-post-event-dec-2026).

### [Is GitHub Copilot Fusion a separate product, and what does it cost?](#is-github-copilot-fusion-a-separate-product-and-what-does-it-cost)

GitHub Copilot Fusion is part of GitHub Copilot on every plan. You choose it in the model picker the same way you'd choose a specific model in the GitHub Copilot app, GitHub Copilot CLI, VS Code, Visual Studio, JetBrains IDEs, github.com, and GitHub Mobile.

There's no extra charge for GitHub Copilot Fusion itself. You pay for each model it calls, at that model's [standard rate](https://docs.github.com/copilot/reference/copilot-billing/models-and-pricing?utm_source=day-qa-blog-fusion-billing-docs&utm_medium=blog&utm_campaign=github-copilot-day-during-post-event-dec-2026). The High and Max effort levels can call more than one model per task, so they can use more AI credits than Standard.

When you want a particular model for a task, pick it in the model picker. Enterprise administrators can also [make GitHub Copilot Fusion the default model](https://blog.github.com/changelog/2026-10-28-route-and-orchestrate-models-with-github-copilot-fusion/?utm_source=day-qa-blog-fusion-route-orchestrate-blog&utm_medium=blog&utm_campaign=github-copilot-day-during-post-event-dec-2026) for their users, at any effort level. _From now until December 31, 2026, you can take advantage of 30% off Copilot Fusion usage._

### [Can I control which models GitHub Copilot Fusion uses?](#can-i-control-which-models-github-copilot-fusion-uses)

GitHub Copilot Fusion only picks from models your plan includes and your organization allows. Enterprise administrators can [turn off a model for GitHub Copilot Fusion](https://blog.github.com/changelog/2026-10-28-route-and-orchestrate-models-with-github-copilot-fusion/?utm_source=day-qa-blog-enterprise-controls-fusion-blog&utm_medium=blog&utm_campaign=github-copilot-day-during-post-event-dec-2026) without turning it off everywhere. If they turn off a model that the Max effort level requires, Max disappears from the model picker.

[You can also add local models.](https://blog.github.com/changelog/2026-10-28-github-copilot-fusion-now-supports-selection-of-local-models/?utm_source=day-qa-blog-fusion-local-models-changelog&utm_medium=blog&utm_campaign=github-copilot-day-during-post-event-dec-2026) In public preview, the Standard effort level can route to MAI Code 1.1 Flash on Windows, or to Qwen3.8 Flash Next running through a provider such as Ollama in GitHub Copilot CLI. To use local models, turn on experimental features first. In GitHub Copilot CLI:

Start a session with `copilot --experimental` or use `/experimental on` if you are already in a session.

In the GitHub Copilot app, turn on **Local model auto routing** under **Settings** > **Experimental**. The setup details are in [Selecting local models in Copilot Fusion](https://docs.github.com/copilot/concepts/models/copilot-fusion?utm_source=day-qa-blog-fusion-local-model-docs&utm_medium=blog&utm_campaign=github-copilot-day-during-post-event-dec-2026#selecting-local-models-in-copilot-fusion). Burke Holland ran one of his automations on a local model during the stream.

## [GitHub Copilot code review](#github-copilot-code-review)

### [How do I keep code review thorough without overspending?](#how-do-i-keep-code-review-thorough-without-overspending)

Turn on [Adaptive review effort](https://docs.github.com/copilot/how-tos/use-copilot-agents/use-code-review?utm_source=day-qa-blog-review-effort-docs&utm_medium=blog&utm_campaign=github-copilot-day-during-post-event-dec-2026#choosing-a-review-effort-level), now generally available. For each pull request, Adaptive weighs complexity and risk and reviews at Lite, Balanced, or Max. It never goes above the maximum effort set for your enterprise, organization, or repository, and every review shows the level it picked. _[You can now enjoy 30% automatic reviews at Adaptive effort from now until December 31](https://docs.github.com/en/site-policy/promotional-discount-terms/copilot-code-review-holiday-promotion-2026?utm_source=day-qa-blog-ccr-promotion-terms&utm_medium=blog&utm_campaign=github-copilot-day-during-post-event-dec-2026)_.

Max runs independent review passes with models from different providers and reconciles them into one review. On average, a review uses an estimated $0.25 in AI credits at Lite, $1.50 at Balanced, and $10 at Max. The [estimated consumption](https://docs.github.com/copilot/concepts/agent-capabilities/agent-powered-workflows-and-operations/code-review?utm_source=day-qa-blog-estimated-consumption-docs&utm_medium=blog&utm_campaign=github-copilot-day-during-post-event-dec-2026#estimated-consumption) section shows typical ranges. Starting January 14, 2027, Adaptive becomes the default review effort wherever no other setting picks one.

[Three new security features are generally available too](https://blog.github.com/changelog/2026-12-15-copilot-code-review-max-adaptive-security-scans-and-holiday-discount/?utm_source=day-qa-blog-three-security-features-changelog&utm_medium=blog&utm_campaign=github-copilot-day-during-post-event-dec-2026): secret protection AI scan, dependency vulnerabilities, and license compliance. They're off by default, and each one adds to the AI credits a review uses.

## [Automations and the Copilot SDK](#automations-and-the-copilot-sdk)

### [How do I build the factories from the stream?](#how-do-i-build-the-factories-from-the-stream)

If you played along with [Burke Holland](https://github.com/burkeholland)'s jargon bingo, you heard "factory" a lot. Each of the three workflows from the event page walks you through building one with automations:

-   [Modernize legacy code](https://docs.github.com/copilot/tutorials/automate-workflows/modernize-legacy-code?utm_source=day-qa-blog-modernize-legacy-code-docs&utm_medium=blog&utm_campaign=github-copilot-day-during-post-event-dec-2026) one small, tested piece at a time.
-   [Speed up CI](https://docs.github.com/copilot/tutorials/automate-workflows/speed-up-ci?utm_source=day-qa-blog-speed-up-ci-docs&utm_medium=blog&utm_campaign=github-copilot-day-during-post-event-dec-2026) with a continuous agent loop that finds bottlenecks and measures each fix.
-   [Test and fix your app](https://docs.github.com/copilot/tutorials/automate-workflows/test-and-fix-your-app?utm_source=day-qa-blog-test-fix-app-docs&utm_medium=blog&utm_campaign=github-copilot-day-during-post-event-dec-2026) so bugs surface before you merge.

Then read [Creating automations](https://docs.github.com/copilot/how-tos/use-copilot-agents/cloud-agent/create-automations?utm_source=day-qa-blog-automations-docs&utm_medium=blog&utm_campaign=github-copilot-day-during-post-event-dec-2026). Automations work in private and internal repositories on all paid GitHub Copilot plans. You can create them from a repository's **Agents** tab on github.com, the **Automations** tab in the GitHub Copilot app, or the Agents window in VS Code.

Yes. Copy an automation to any repository you can write to, or share it with a link. Both keep its triggers, tools, and prompt. A shared link is a snapshot, so create a new one after you change the automation.

An automation runs with only the tools you give it, on its own branch unless you add the **Change branch** tool. To keep a person in charge of an action, have the automation write its result as an artifact with the **Write issue artifacts** or **Write PR artifacts** tool, and have a teammate review it before anything goes out. The [automations changelog](https://blog.github.com/changelog/2026-12-15-copilot-automations-easier-sharing-and-new-tools/?utm_source=day-qa-blog-automations-changelog-2&utm_medium=blog&utm_campaign=github-copilot-day-during-post-event-dec-2026) lists every new tool.

### [What does it mean to run an agent "as your organization"?](#what-does-it-mean-to-run-an-agent-as-your-organization)

It means the agent authenticates as a GitHub App installed in your organization. With [server-to-server authentication](https://blog.github.com/changelog/2026-12-03-github-copilot-server-to-server-authentication-is-now-generally-available/?utm_source=day-qa-blog-server-auth-changelog&utm_medium=blog&utm_campaign=github-copilot-day-during-post-event-dec-2026), generally available since December 3, services and agents built with the [Copilot SDK](https://github.com/microsoft/copilot-sdk?utm_source=day-qa-blog-sdk-repo&utm_medium=blog&utm_campaign=github-copilot-day-during-post-event-dec-2026) use short-lived GitHub App installation tokens to make requests for an organization, without a signed-in user's credentials.

Usage is attributed and billed to that organization, and its model policies, budgets, and spending controls still apply. Organization owners can see app-attributed usage in AI usage CSV reports, and can cut off access by suspending or uninstalling the app.

## [Cloud sandboxes](#cloud-sandboxes)

### [How does an agent in a cloud sandbox reach our private resources?](#how-does-an-agent-in-a-cloud-sandbox-reach-our-private-resources)

Connect your cloud sessions to your Tailscale network, now [generally available](https://blog.github.com/changelog/2026-12-15-new-ways-to-build-and-test-with-copilot-in-the-cloud/?utm_source=day-qa-blog-tailscale-changelog&utm_medium=blog&utm_campaign=github-copilot-day-during-post-event-dec-2026). Add your auth key as an Agents secret named `COPILOT_TAILSCALE_AUTH_KEY` in the repository settings, or at the organization level for selected repositories. Then use Tailscale grants to limit what agent sessions can reach, such as a private package registry or a staging environment.

To bring your own instructions, skills, and custom agents into every sandbox, keep them in a dotfiles repository with a root `.copilot` directory. You can adjust other sandbox settings at [github.com/copilot/customize](https://github.com/copilot/customize?utm_source=day-qa-blog-sandbox-settings&utm_medium=blog&utm_campaign=github-copilot-day-during-post-event-dec-2026).

### [Is a cloud sandbox the same as a codespace?](#is-a-cloud-sandbox-the-same-as-a-codespace)

A cloud sandbox is an isolated, short-lived Linux environment that GitHub creates for one GitHub Copilot session. GitHub Copilot clones your repositories into it, runs commands and tests there, and keeps going after you disconnect, so you can run several sessions at once without tying up your machine. As of December 15, you can open a terminal in a sandbox, browse its files, and forward a port to try a running app from your own device.

A codespace is a development environment that you set up and manage. If a session needs your own tools and setup, you can register a Linux machine or a codespace as a custom environment and run the session there. Read [About cloud sandboxes](https://docs.github.com/copilot/concepts/security-governance-and-network-settings/about-cloud-sandboxes?utm_source=day-qa-blog-cloud-sandbox-docs&utm_medium=blog&utm_campaign=github-copilot-day-during-post-event-dec-2026) to compare the options.

## [For engineering leaders](#for-engineering-leaders)

### [How do I keep AI spend predictable across a team?](#how-do-i-keep-ai-spend-predictable-across-a-team)

-   Set [budgets for usage-based billing](https://docs.github.com/copilot/concepts/billing-and-usage/organizations-and-enterprises/budgets?utm_source=day-qa-blog-set-budget-docs&utm_medium=blog&utm_campaign=github-copilot-day-during-post-event-dec-2026) and decide what happens when a team reaches its limit.
-   Use [model policies](https://docs.github.com/copilot/how-tos/copilot-on-github/set-up-copilot/configure-access-to-ai-models?utm_source=day-qa-blog-model-policy-docs&utm_medium=blog&utm_campaign=github-copilot-day-during-post-event-dec-2026) to choose which models people—and GitHub Copilot Fusion—can use.
-   Set a maximum review effort for code review. Adaptive reviews stay within it.
-   Track usage with [GitHub Copilot usage metrics](https://docs.github.com/copilot/concepts/copilot-usage-metrics/copilot-metrics?utm_source=day-qa-blog-metrics-docs&utm_medium=blog&utm_campaign=github-copilot-day-during-post-event-dec-2026). As of December 10, code review activity no longer appears in the cloud agent counts, so you can compare the two features directly.
-   Try [programmatic tool calling](https://docs.github.com/copilot/concepts/prompting-and-context/programmatic-tool-calling?utm_source=day-qa-blog-programmatic-tool-call-docs&utm_medium=blog&utm_campaign=github-copilot-day-during-post-event-dec-2026), in public preview. The model chains tool calls in one short program, which means fewer round trips and lower token use on predictable workflows. In GitHub Copilot CLI, turn it on with `/settings programmaticToolCalling on`.

### [How do I get my security team on board?](#how-do-i-get-my-security-team-on-board)

Walk them through the controls:

-   [Content exclusion](https://docs.github.com/copilot/concepts/context/content-exclusion?utm_source=day-qa-blog-content-exclusion-docs&utm_medium=blog&utm_campaign=github-copilot-day-during-post-event-dec-2026) keeps specified files out of the context GitHub Copilot uses.
-   Model policies decide which models anyone in your organization can use.
-   Cloud sandboxes are isolated and short-lived, and they follow the policies you already set for GitHub Copilot running in the cloud.
-   Tailscale grants limit which internal resources agent sessions can reach.
-   Server-to-server authentication attributes agent usage to your organization, and owners can suspend an app at any time.
-   Secret Protection AI Scan in code review flags exposed secrets before they merge.

Then propose one read-only workflow to start, with a named owner, a clear scope, and a way to stop it.

## [How to optimally use AI](#how-to-optimally-use-ai)

### [With AI doing more of the work, should I still learn coding fundamentals?](#with-ai-doing-more-of-the-work-should-i-still-learn-coding-fundamentals)

Yes. While agents now draft more of the code, you still decide what ships. You’ll need to be able to understand the code your agents generate and make decisions about whether the code is safe and does what it is supposed to. To help you build those skills, ask GitHub Copilot to explain its changes, and use Plan mode to review its approach before it writes code.

Start with [GitHub Copilot app for Beginners](https://awesome-copilot.github.com/learning-hub/app-for-beginners/?utm_source=day-qa-blog-awesome-beginner&utm_medium=blog&utm_campaign=github-copilot-day-during-post-event-dec-2026), then take the GitHub Skills course [Idea to Merge with the Copilot App](https://github.com/skills/idea-to-merge-with-the-copilot-app?utm_source=day-qa-blog-skills-course&utm_medium=blog&utm_campaign=github-copilot-day-during-post-event-dec-2026).

## [Keep building](#keep-building)

[Watch the GitHub Copilot Day recording](https://www.youtube.com/watch?v=BGAVxG5_ybs) and try the [three workflows](https://docs.github.com/copilot/tutorials/automate-workflows?utm_source=day-qa-blog-automation-tutorial-docs&utm_medium=blog&utm_campaign=github-copilot-day-during-post-event-dec-2026) on your own repositories. _Through December 31, 2026, paid GitHub Copilot plans get 30% off model costs with GitHub Copilot Fusion, and 30% off automatic code reviews at Adaptive effort ([terms apply](https://gh.io/ccr-holiday-promotion-2026))._