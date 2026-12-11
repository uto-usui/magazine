---
title: "How Next.js makes your apps safer, faster, and better with every release"
source: "https://nextjs.org/blog/how-nextjs-makes-your-apps-safer-faster-and-better-with-every-release"
publishedDate: "2026-12-10"
category: "frontend"
feedName: "Next.js Blog"
author: "Aurora Scharff"
---

Alongside new features and developer tooling, recent Next.js releases have delivered steady performance gains. [Next.js 16.2](https://nextjs.org/blog/next-16-2#faster-rendering) brought ~50% faster rendering, [16.3](https://nextjs.org/blog/next-16-3#less-memory-usage-in-dev) cut dev memory by up to 90%, [16.4](https://nextjs.org/blog/next-16-4#smaller-disk-cache-size) shrank Turbopack disk caches by 20–25%, and [16.5](https://nextjs.org/blog/next-16-5#faster-turbopack-builds) delivered ~4.2x faster cold compiles on Vercel's dashboard.

We want upgrading to each new release to feel safe and predictable. Shipping at this pace only builds trust if nothing regresses in security, build and runtime performance, or how well coding agents build real applications with Next.js.

For years, choosing a web framework was mostly about the abstractions and boilerplate you started a project with. Now that coding agents can generate or fork application code on demand, we believe a framework earns its place by keeping production apps safer, faster, and better across releases. To back that up, we've been investing heavily in verifying Next.js across three areas:

01

Security

Proactive audits, adversarial PR reviews, and memory-safe dependency isolation.

02

Benchmarks

Daily canary checks and automated PR bisection before stable releases ship.

03

Agent evals

Full-app browser evals and opt-in field feedback on what coding agents build.

Keep reading to see how these systems work in practice, and how we're making it easier to stay up to date as new releases ship.

## [Copy link to heading](#hardening-security-across-releases)Hardening security across releases

AI has lowered the cost of finding edge-case bugs across mature open-source codebases. In Next.js, published security advisories have risen sharply as both external researchers and automated tools surface more issues:

2024

6

2025

14

2026

51+

Published Next.js security advisories by year.

While rising advisory counts can look alarming at first glance, they reflect active auditing and reporting rather than declining security. Next.js is more secure today than it has ever been.

In our post on [how we're using AI to make Next.js more secure](https://nextjs.org/blog/how-were-using-ai-to-make-nextjs-more-secure), we covered how we keep pace with that volume: running a bug bounty program alongside independent audits, using an [Eve](https://vercel.com/blog/introducing-eve) bot to find bugs and triage incoming reports, checking pull requests with [Vercel Security Review](https://vercel.com/blog/vercel-security-review) before they merge, and shipping fixes on a predictable monthly security schedule.

We are also continuing to harden the dependencies that handle untrusted input. In Next.js 16.5, we shipped [safe mode for image optimization](https://nextjs.org/blog/next-16-5#safe-mode-for-image-optimization), replacing broad image decoders with memory-safe Rust libraries running inside memory- and time-limited sandboxes:

That work lets us ship frequent security updates you can trust, even as AI surfaces more edge-case bugs across the ecosystem.

## [Copy link to heading](#catching-regressions-before-stable)Catching regressions before stable

Shipping faster makes regressions harder to catch before release. Over the past six months, AI helped our team merge pull requests at a much higher pace, while confirmed regressions like slower performance or broken apps were still mostly caught by people after a release had already shipped:

More merged PRs

+38%

Regressions caught by humans

~78%

Measured over the six months leading into Next.js 16.5.

Those regression reports come from GitHub issues, production telemetry, and internal dogfooding by Vercel product teams across roughly 40 million lines of production code. That field data is essential, but it is reactive by nature. By the time a regression shows up in the field, developers have already hit it.

Relying on production reports alone cannot keep up with that release pace. To catch regressions proactively before a release reaches production, we built the **Next.js Release Safety Net**, an automated canary benchmarking and release-gating system.

### [Copy link to heading](#running-daily-benchmarks)Running daily benchmarks

The goal is to earn upgrade trust before a release ever ships. Instead of starting from synthetic microbenchmarks, we put ourselves in the shoes of teams running production apps and designed our daily canary benchmarks around four real-world outcomes:

-   **Build and runtime reliability:** Catching broken builds or 500 errors on page load after bumping a version.
-   **Visitor experience:** Hard and soft navigation latency, Server Actions and form submissions, layout shifts, and visual flickers.
-   **Development and build speed:** Dev server startup, HMR and Fast Refresh latency, and production build time.
-   **Operating cost:** CPU, memory, and response or prefetch bytes that drive dollar-per-request cost across both self-hosted `next start` and Vercel deployments.

Today, those benchmarks run across 48 application fixtures totaling ~18 million lines of code, from open-source projects to production-scale monorepos. Each run executes inside isolated [Vercel Sandbox](https://vercel.com/docs/sandbox) environments and compares scenarios against the previous build so regressions are caught and stopped at the release gate before stable ships:

Automated regression gating across both self-hosted and Vercel fixtures.

### [Copy link to heading](#blocking-regressions)Blocking regressions

When a metric regresses, our internal [**Maintainer Agent**](https://nextjs.org/blog/how-we-closed-1500-github-issues#the-maintainer-agent) investigates automatically. The same agent we use for issue triage bisects to find the pull request, explains the cause, and pings the on-call engineer, the PR author, and the benchmark owner in Slack. From there, the team verifies the finding and decides whether to fix it forward or accept it as a known feature cost before unblocking stable.

In the Slack alert below, the bot flagged a **6.5% bundle jump** on canary and traced it straight to the pull request that introduced it:

Slack

Thread

Next Bot (alpha)APP1:22 PM

Canary Benchmark Regression Report: Next.js 16.5.0-canary.67

1 Regression,0 Warn

Scenario

16.5.0-canary.66 → 16.5.0-canary.67

Fixture

Build bundle size

20.4 KB → 21.7 KB (+6.5%)

create-next-app-hello-world

Suspected change: [github.com/vercel/next.js/pull/101922](https://github.com/vercel/next.js/pull/101922)

Cause: #101922 defaults durableUseCacheEntries to true, adding Turbopack durability metadata (+1,325 manifest bytes).

1 reply

![Tim Neutkens](https://nextjs.org/static/team/tim.jpg)

Tim Neutkens1:35 PM

@devjiwonchoi It caught a real regression!! I know it's expected in this case, but this is mind-blowing.

In the month leading into Next.js 16.5, this workflow blocked three other unexpected regressions before stable shipped:

Scenario

Caught on canary

After fix (vs. previous canary)

Dev soft navigation time

941 ms to 1.03 s (+9.5%)

931 ms to 915 ms (-1.7%)

Client bundle size (gzip)

187 KB to 189.1 KB (+1.1%)

187 KB to 188.3 KB (+0.7%)

Server bundle size (prod)

1.3 MB to 1.32 MB (+1.3%, 17 KB dev leak)

1.3 MB to 1.1 MB (-16.1%)

Without automated canary checks, regressions like these would have shipped unnoticed until someone hit them in production.

### [Copy link to heading](#handling-noise-and-drift)Handling noise and drift

Automated regression alerts only hold up if engineers trust them. Building a benchmark suite that flags real regressions without crying wolf meant solving two measurement problems.

**Measuring sandbox noise.** Running the exact same commit twice in cloud sandboxes can return different timings due to host load. Rather than comparing a new canary `B` against a fixed average, we run the previous version twice (`A` and `A'`) in the same controlled environment to estimate live noise per scenario. Thresholds adapt dynamically, and failed scenarios re-run before the agent bisects a commit.

**Catching silent drift.** Daily alert thresholds need some buffer (around 2.5%) so tiny timing wiggles do not flood engineers with false alarms. The tradeoff is that small 1% to 2% slowdowns across several canaries can add up without tripping a single daily alert. To catch that gradual drift, a weekly benchmark compares the latest stable release directly against the latest prerelease.

Combining daily noise calibration with weekly drift checks keeps alerts actionable.

Together, those daily and weekly checks help make sure existing apps do not regress on upgrade, while also confirming real gains across releases. On the same fixtures, [Next.js 16.5](https://nextjs.org/blog/next-16-5#faster-turbopack-builds) delivered **15.8% faster** cold builds, **16.1% smaller** production server bundles, and **14.4% smaller** `.next` build output.

## [Copy link to heading](#helping-coding-agents-ship-better-apps)Helping coding agents ship better apps

Benchmarks protect existing apps on upgrade, but they cannot tell us how well coding agents build and maintain Next.js apps, or whether a framework change quietly causes agents to burn more tokens, get sidetracked by an unclear error, or ship a worse user experience.

Good web UX takes more than code that builds. Real apps need instant navigations, stable layouts as content streams in, responsive interactions, and reliable caching out of the box, not only after an engineer steps in to refactor them.

We have shipped [skills](https://nextjs.org/docs/app/guides/ai-agents#skills-for-multi-step-workflows) to guide agents through workflows like adopting Cache Components or verifying navigations with `instant()`, but optional skills require setup and do not always trigger. We want Next.js to deliver great results by default.

### [Copy link to heading](#learning-from-early-evals)Learning from early evals

We began evaluating Next.js with coding agents around Next.js 16, which introduced Cache Components and other new APIs outside model training data. We wanted to see whether agents could adopt those new APIs instead of falling back on outdated training knowledge. In [our `AGENTS.md` study](https://vercel.com/blog/agents-md-outperforms-skills-in-our-agent-evals), models passed 53% of the time without docs or with an optional docs skill, while adding a short docs index in `AGENTS.md` brought pass rates to 100%.

Based on that finding, we started [bundling version-matched documentation](https://nextjs.org/docs/app/guides/ai-agents#version-matched-documentation) directly inside Next.js releases so coding agents always have current docs on disk, and published [our public eval suite](https://nextjs.org/evals/agents-md), which we have continued updating as new models are released.

However, newer models quickly caught up. Frontier models now reach 100% even without `AGENTS.md`, and smaller models score near or at 100% with it. Passing smaller, focused checks showed that agents could use individual features, while opening the apps they built in a browser still exposed layout shifts, slow route transitions, and stale caches. While we still keep that suite around as a cheaper regression check for core APIs, it was saturated, so we needed harder evals to keep improving Next.js.

### [Copy link to heading](#shipping-agent-tooling)Shipping agent tooling

Meanwhile, we have continued shipping dedicated agent features across releases, including [browser log forwarding](https://nextjs.org/blog/next-16-2-ai#browser-log-forwarding), [skills](https://nextjs.org/docs/app/guides/ai-agents#skills-for-multi-step-workflows), and [`next upgrade --agent`](https://nextjs.org/docs/app/guides/upgrading/agent-upgrade).

To catch real-world friction across setups we could never replicate in a lab, we also introduced **Agent Feedback** ([`experimental.agentFeedback`](https://nextjs.org/docs/app/api-reference/config/next-config-js/agentFeedback)) in Next.js 16.4. When an agent hits an issue, it drafts a sanitized report in your browser that you can review, edit, and submit with one click.

Those reports surface misleading error messages, documentation gaps, and edge-case bugs from real repositories. The same Maintainer Agent that bisects our benchmark regressions groups and triages them in Slack, as in the example below:

Agents got stuck clicking behind the DevTools badge, so we documented how to move or hide it and improved the badge UX in Next.js 16.5.

Here is what opt-in Agent Feedback has brought in since Next.js 16.4:

Friction reports

6,100+

Fixes shipped

89+

Opt-in reports and shipped fixes since Next.js 16.4.

That feedback gives us direct visibility into where coding agents run into trouble in real repositories, along with concrete scenarios we can fold directly into harder evals.

### [Copy link to heading](#building-harder-evals)Building harder evals

Taking what we learned from our earlier `AGENTS.md` evals, we designed a new eval suite centered on full applications. Each task targets the kinds of apps teams ship in production (ecommerce storefronts, content sites, interactive dashboards, and agentic apps) across real workflows like adding new features, repairing bugs, optimizing performance, and upgrading existing code.

To ground tasks in real work, we draw ideas from sources such as:

-   **Production incidents:** Real problems encountered on customer sites and internal Vercel products like v0 and vercel.com.
-   **Agent friction:** Recurring issues surfaced from live repositories through Agent Feedback and past eval traces.
-   **New feature coverage:** Real-world use cases that new Next.js features are designed for.

Starter apps include the default `AGENTS.md` pointer to bundled docs that new Next.js projects ship with, so we evaluate agents against our real baseline. Tasks are packaged as a Harbor eval suite following Vercel's [end-to-end agentic eval workflow](https://vercel.com/blog/agent-evals). Using [Harbor's Vercel integration](https://vercel.com/kb/guide/run-terminal-bench-harbor-benchmarks-vercel-sandbox), parallel trials run inside Vercel Sandbox and route model calls through [AI Gateway](https://vercel.com/docs/ai-gateway). Finished runs save full transcripts and artifacts to [Vercel Blob](https://vercel.com/docs/vercel-blob) so we can query and inspect past trials:

End-to-end eval execution from task authoring to saved artifacts.

As much as possible, Playwright graders test the running app against observable, user-visible outcomes instead of checking for specific code patterns, for example:

-   **Working flows:** End-to-end interactions across routes, forms, mutations, and caching.
-   **Core Web Vitals:** Load performance, layout stability, and responsiveness in a browser.
-   **Navigation readiness:** Verifying instant route transitions with Next.js 16.3's [`instant()` Playwright test helper](https://nextjs.org/blog/next-16-3#playwright-test-helper).

Before trusting a task's scores, we validate tasks and graders in GitHub CI against three controls: a reference app, a second valid solution, and a deliberately broken control. Automated coverage audits also flag checks that never fail.

Even with automated checks, we keep a human in the loop when building evals. Coding agents help scaffold starter apps and Playwright checks, but they can still miss subtle UX issues on their own. Having a product or framework expert involved ensures we define what good UX looks like, inspect reference apps and passing runs in a browser, and keep prompts fair and realistic, written the way a developer would ask without leaking grader thresholds (such as "keep the layout stable" rather than "keep CLS below 0.1").

We keep these full-app tasks private to avoid eval contamination, and we are scaling task authoring by combining an internal skill with automated acceptance testing and code review for new tasks.

### [Copy link to heading](#results-from-the-new-suite)Results from the new suite

On our [earlier `AGENTS.md` evals](https://nextjs.org/evals/agents-md), success was measured as **`pass@4`**, meaning a task counts if any of four attempts passes. For the new suite, we raised the bar by measuring [**`pass@1`**](https://vercel.com/blog/agent-evals#step-2:-define-metrics): an agent has to pass all functional and UX checks on the first try. We care less about whether an agent can occasionally get lucky and more about whether it builds a fast, reliable app on the first attempt.

Alongside `pass@1`, we track per-trial means across all runs (passing and failing) for:

-   **Tokens:** Total usage, including cached input.
-   **Cost:** Model spend at public list token pricing.
-   **Coding time:** Active coding time, excluding sandbox setup and grading.

On our new evals against that stricter bar, scores dropped right away. We evaluate mostly frontier models alongside a couple of smaller, faster models as a baseline check. Smaller models that scored near 100% with `AGENTS.md` on the earlier suite drop to 0%, and frontier models land between 10% and 41% on [nextjs.org/evals](https://nextjs.org/evals):

AGENTS.md evals (pass@4)

100%

New suite (pass@1)

10–41%

Next.js 16.5.1 across Claude Fable 5.2, Claude Opus 5.5, Gemini 4 Neon, GPT 6.2 Astra, and GPT 6.2 Sol.

That headroom is a good sign. Nearly all generated apps build cleanly, then fail in the browser on the exact UX, layout stability, caching, and navigation issues developers and customers run into when building Next.js apps.

Because finished runs save transcripts and scores together, we can query across hundreds of trials to see where agents repeatedly get stuck. Some findings turn into straightforward fixes right away, while larger changes need experiments before we ship them.

Running the eval suite on pull requests, docs changes, or skills lets us run paired comparisons to confirm an idea improves outcomes without introducing regressions. Here are a few examples from recent traces and experiments:

What traces showed

Change

Result

Status

Agents stayed in `node_modules` instead of opening `nextjs.org` error links

Bundled ~300 error pages in Next.js 16.5

Nearly half of trials read local error docs

Shipped

Bundled MDX docs included JSX wrappers and duplicate code blocks

Converted bundled docs to clean Markdown

Cut doc token size by 14–19%

Shipped

Layout shift was the top failure mode when relying on written docs alone

Prototyping a dev warning for Suspense layout shifts

Every agent that saw the warning fixed the shift

Experiment

Agents relied on `next build` and missed runtime and browser diagnostics

Prototyping a per-route check command for dev and browser diagnostics

Pass rate rose from 18% to 50% on a layout-shift task

Experiment

Alongside these experiments, we run the suite across release milestones and canaries leading up to stable, holding the tasks, graders, and models fixed across compared releases. Because full-app agent evals are much more expensive than performance benchmarks, we run them on a more controlled schedule with repeated trials to verify that new releases are ready without regressions.

Individual pull requests rarely move overall scores dramatically on their own, and we have not yet started testing larger framework changes. Even so, tracking releases over time shows whether smaller improvements compound:

Progress across releases

Pass rate

:

up 7 pts

(16.3.8 to 16.5.1)

Better

Under 3 pts

Canary (prerelease)

Pass rate across five shared frontier models moved from 15% on 16.3.8 and 15% on 16.4.6 to 22% on 16.5.1 (+7 pts), with 16.6.0-canary.10 currently at 19%.

We started this work around Next.js 16.4, and **Next.js 16.5.1** shows an encouraging early sign as many of the improvements above landed. From 16.4.6 to 16.5.1, pass rates rose **+7 points** (15% to 22%), while trials used **13% fewer tokens**, cost **8% less**, and finished **17% faster**.

> **Note:** Confidence intervals are still wide this early in the suite and will tighten as we add tasks and run more trials. Every model runs at its harness's default effort level.

Having a controlled way to run experiments now opens the door to much bigger swings across APIs, defaults, and tooling, letting us test ambitious framework changes against real apps before shipping.

> **Follow the latest results at [nextjs.org/evals](https://nextjs.org/evals).** We will keep updating `/evals` as new Next.js releases and models ship, with per-model breakdowns, tokens, cost, coding time, and 95% confidence intervals. The earlier `AGENTS.md` evals remain available at [nextjs.org/evals/agents-md](https://nextjs.org/evals/agents-md).

## [Copy link to heading](#making-upgrades-easy)Making upgrades easy

Security patches, benchmark fixes, and agent improvements only pay off once they are running in your app, so staying current should take as little effort as possible.

Since Next.js 16.4, `next dev` and `next build` nudge you or your coding agent to upgrade on the spot when a known vulnerability affects your installed version. That [`agentUpgrade`](https://nextjs.org/docs/app/api-reference/config/next-config-js/agentUpgrade) reminder defaults to `'security'`, or you can switch it to `'latest'` for newer major and minor releases:

To hand an upgrade directly to your coding agent, run [`next upgrade --agent`](https://nextjs.org/docs/app/guides/upgrading/agent-upgrade). It checks your installed version, prepares the relevant migration guides and skills, and asks Claude Code, Codex, or another coding agent to apply the upgrade and verify the result. By default it uses the `security` policy, or you can pass `--agent=latest` to move straight to the latest release:

To run that same agent upgrade automatically in CI, Next.js 16.5 also adds [`next upgrade --ci`](https://nextjs.org/blog/next-16-5#automatically-upgrade-your-app-in-ci). It sets up a scheduled GitHub Actions workflow using your chosen agent and provider (currently Codex or Claude Code) that upgrades your app and opens a pull request for you to review when a matching release ships:

## [Copy link to heading](#looking-ahead)Looking ahead

This work is still early. As models improve and Next.js evolves, we are continuing to harden security across the framework and its dependencies, expand our pre-release benchmarks, and grow our coding agent eval suite. Stay tuned as we share more of this work and how these results progress across releases.

Whether a human or an agent is writing your code, upgrading Next.js should leave your app safer, faster, and better than the release before it.

## [Copy link to heading](#feedback-and-community)Feedback and Community

Share your feedback and help shape the future of Next.js:

-   [GitHub Discussions](https://github.com/vercel/next.js/discussions)
-   [GitHub Issues](https://github.com/vercel/next.js/issues)
-   [Discord Community](https://nextjs.org/discord)