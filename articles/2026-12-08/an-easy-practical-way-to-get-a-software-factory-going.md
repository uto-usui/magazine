---
title: "An Easy & Practical Way to Get a Software Factory Going"
source: "https://blog.master.dev/an-easy-practical-way-to-get-a-software-factory-going/"
publishedDate: "2026-12-07"
category: "css"
feedName: "Frontend Masters Blog"
author: "Chris Coyier"
---

([There’s a TLDR](#h-tldr) if you just want an answer without all the learning.)

If you’re like “_what the heck is software factory?_“, don’t worry. I’m not sure it’s 100% locked in as an official thing, and it’s probably not a massive departure from what you’re already doing. It’s just a bit **more automated** and forces you to think about what to automate and what not to.

Here’s a quick video that I hope sets the stage:

## You Need a Source-of-Work

In my video I used Sentry as that source. I don’t have anything to do with Sentry, it’s just the app CodePen happens to pay for and use for error tracking. The point is, my app, and likely your app, has bugs in it. Sometimes those bugs are knowable because they literally throw errors, detectable on the client or server. Sentry is a big ol’ backlog of those bugs. Could be HoneyBadger or PagerDuty or New Relic or whatever else.

![Sentry issue feed dashboard showing unresolved issues, trends, event counts, users, and assignees](https://i0.wp.com/blog.master.dev/wp-content/uploads/2026/12/Screenshot-2026-12-07-at-1.59.45-PM.png?resize=1024%2C773&quality=80&ssl=1)

Not only is it a backlog of bugs, they can even be prioritized fairly easily.

-   Is the bug affecting a lot of people?
-   Was the bug caused by a specific user?
-   Has the bug happened recently?
-   Has the bug happened before?

At CodePen, we even attach anonymous metadata to the errors that helps prioritize bugs.

![Screenshot of an error details panel showing a ServerError with HTTP status 502 on CodePen, highlighted by an orange arrow.](https://i0.wp.com/blog.master.dev/wp-content/uploads/2026/12/CleanShot-2026-12-07-at-2.05.29-PM%402x.png?resize=1024%2C360&quality=80&ssl=1)

I like fixing bugs that affect a PRO user first.

We’ll circle back to this, because while Sentry is a perfectly nice source-of-work, there are many other possibilities.

## A Software Factory Is Just a Loop

The source-of-work is where one chunk of work comes from. A bug needs fixing. Got it.

![](https://i0.wp.com/blog.master.dev/wp-content/uploads/2026/12/Screenshot-2026-12-07-at-2.07.24-PM.png?resize=986%2C922&quality=80&ssl=1)

From there:

1.  A **Pull Request (PR)** is made against the code base
2.  The Pull Request is reviewed & merged
3.  The change is deployed to the live website (production)
4.  It is determined if the change from the Pull Request was successful.

And then another bug is plucked from the source-of-work, and it all happens again. **Multiple loops can and probably are happening simultaneously.**

## Some Parts Are Automated; Some Parts Aren’t

In our example so far, Sentry is automated. Errors are automatically collected by that service. But _choosing_ which errors/bugs to focus on is a service that was likely done by a human in the past, and probably needs AI automation in order to really get a software factory going.

The phrase, which I’m told is overused but I think is very apt here, is **humans in the loop**. Where is it still important for your project or team to put them?

I think the easiest way to get started looks like this:

![Circular workflow diagram showing Evaluate & Track, Deploy, Review PR, and Make PR stages with illustrated user and AI icons](https://i0.wp.com/blog.master.dev/wp-content/uploads/2026/12/Screenshot-2026-12-07-at-2.28.06-PM.png?resize=1010%2C922&quality=80&ssl=1)

I think most everyone here is using AI of some kind to write the code to make the fix. So the part we need to automate is plucking off which thing to work on from the source-of-work and giving it to a coding AI agent to fix.

## The Bot

As we automate this more and more, we’ll need something to kick off this loop at whatever frequency we choose. This could even be a CRON job. But these days, it’s more likely to be an AI bot. By “bot” I mean one of these services the AI companies are offering that is always on and continuously does what we ask it to do.

I’ll use Claude Duet as an example of a bot here, and I’m literally just going to ask in Plain English what I want to happen to kick off this software factory.

![Dark-mode Claude Duet chat interface showing Sentry connected and a request to review daily Sentry issues and create GitHub draft pull requests.](https://i0.wp.com/blog.master.dev/wp-content/uploads/2026/12/CleanShot-2026-12-07-at-2.33.09-PM%402x.png?resize=1024%2C792&quality=80&ssl=1)

Claude Duet is just one example. It could be Grok Bot, Meta Muse, OpenAI Dot, or whatever. Y’all probably know about way more of this fancy stuff than I do.

You can easily refine this over time by talking to your bot more, but this setup was a decent one-shot for me:

> Every day at noon, look at our Sentry issues. You’ve got the Sentry MCP connected; let me know if that ever fails. Prioritize issues that affect PRO users and/or that are affecting a lot of users. See if the error can has a straightforward code fix that can be done and tested. Open as many as two draft PRs that will fix the problems.

Now we’ve got automation on the source-of-work as well as the coding and making the PRs.

## What Else Can We Automate?

Maybe **code reviews** could be automated too? If it’s a PR on GitHub, I know Copilot can automatically review PRs with AI. Maybe you’ve got CodeRabbit which does this. Maybe you wire up your own thing which uses a different model to review the work.

![Circular workflow diagram showing Make PR, Review PR, Deploy, and Evaluate & Track, with Claude and ChatGPT icons.](https://i0.wp.com/blog.master.dev/wp-content/uploads/2026/12/Screenshot-2026-12-07-at-2.39.29-PM.png?resize=1024%2C955&quality=80&ssl=1)

Maybe you use `/review` in Codex to look at PR’s that clearly need as much certainty they will accomplish the goal as possible.

Part of reviewing PR is generally waiting for CI (Continuous Integration) to pass. CI is where tests run, ensuring the code does what we want it to, and that changing a bit of code doesn’t break something elsewhere in the codebase. Hopefully!

But CI used to be talked about in conjunction with CI/CD. Continuous Deployment. The idea was not waiting around to get code live. If the tests pass, ship it! So maybe the review process is a combination of CI and AI having a look.

I’ve seen setups that have Jev look at the code churn in a PR and give it a risk rating. Low-risk PRs can be auto-merged, while high-risk ones may need more scrutiny, perhaps even human scrutiny. But then perhaps most of deployment is automated.

And perhaps your bot can ensure that the goal of the bug fix and post-production deployment was entirely fixed.

![Circular workflow diagram showing Evaluate & Track, Make PR, Review PR, and Deploy stages with technology and user icons.](https://i0.wp.com/blog.master.dev/wp-content/uploads/2026/12/Screenshot-2026-12-07-at-2.48.55-PM.png?resize=996%2C972&quality=80&ssl=1)

Maybe you only pick one spot where there are “humans in the loop” and automate the rest. Or maybe you even try full automation. That’s the point of this, the experimentation and implementation is up to you, and you can step in and make changes anytime.

## What Can We Change About the Loop?

Maybe we don’t even do PRs.

Perhaps the expectation is that testing is done thoroughly locally and then code goes straight to `main`. And even automatically deployed from there. The loop could get smaller and quicker:

![Circular workflow diagram showing ChatGPT and analytics tools, with stages labeled “Evaluate & Track” and “Code Fix, Ship to Production.”](https://i0.wp.com/blog.master.dev/wp-content/uploads/2026/12/Screenshot-2026-12-07-at-2.52.56-PM.png?resize=982%2C986&quality=80&ssl=1)

Code review is designed to prevent problems, but what if we quickly detected problems and quickly fixed them instead? Horrible or the future?

Maybe that’s what _this_ software factory is doing, but you’ve got _other_ software factories with different setups. Entirely possible and somewhat likely.

## The Source-of-Work Can Change

I like the Sentry example because the source of work is so obvious. But there are other obvious things.

-   Maybe it’s Jira tickets.
-   Maybe it’s GitLab issues.
-   Maybe the AI bot quizzes you about things you think are important today.
-   Maybe the bot looks at the `.specs/TODO` folder in your repo for Markdown files that list tasks needing to be done.

Maybe the only human thing in the loop is making a human-produced source of work.

![Circular workflow diagram showing Todo list, Make PR, Review PR, Deploy, and Evaluate & Track stages.](https://i0.wp.com/blog.master.dev/wp-content/uploads/2026/12/Screenshot-2026-12-07-at-2.56.26-PM.png?resize=1004%2C994&quality=80&ssl=1)

## TLDR

1.  Get an AI bot, like Claude Duet or the like
2.  Make sure it’s got a connection to Sentry (or another source-of-work)
3.  Tell your bot [the prompt](#the-loop-prompt)
4.  Figure out where you want yourself in the loop
5.  Let ‘er rip