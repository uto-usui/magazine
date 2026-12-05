---
title: "Changing the Whole Delivery Process for AI: The AI-native SDLC"
source: "https://www.bitovi.com/blog/the-ai-native-sdlc"
publishedDate: "2026-12-04"
category: "frontend"
feedName: "Bitovi"
author: "mick@bitovi.com (Mick McGrath)"
---

Claude can write a feature in a few minutes. Shipping it still takes weeks, because the process around the code hasn't changed. Here's what changes, stage by stage, and where to start.

## Coding got fast. Shipping did not.

Have you noticed this yet? Claude can write the feature in literally a few minutes, and that same feature still takes weeks to reach production.

We keep seeing it with clients. The coding step got dramatically faster. Everything around it stayed about the same.

The reason is simple: AI sped up one step in a process built for people typing every line.

-   Planning still happens in meetings.
    
-   Requirements still live in a ticket
    
-   Review still waits for a person to find an hour.
    
-   Deploys still need a checklist (& a nervous engineer).
    

![bottleneck-moves](https://www.bitovi.com/hubfs/bottleneck-moves.svg)

When build gets faster, the slow part moves to the stages on either side of it. Bar heights are illustrative.

AI's ability to implement features is fantastic, but the process around it is now the bottleneck.

Anthropic published a course on this called [The AI-native SDLC playbook](https://academy.claude.com/courses/ai-native-sdlc-playbook), with a matching [blog post](https://claude.com/blog/the-ai-native-sdlc-playbook). This course clicked for me because it rethinks the whole process around the SDLC, from the first idea to what happens in production. There's so much more to delivering software than writing code, and if you only focus on writing code, you miss out on a lot of the gains that Claude and other AI tooling can give you.

This post is a summary of the course with notes on how we apply it with clients. We also built an [interactive version of the playbook](https://bitovi.github.io/ai-native-sdlc-playbook/) that you can click through.

## What "AI-native" means

The traditional SDLC works a lot like a game of telephone. An idea gets passed from the person who had it, to product, to design, to engineering, to QA. Every handoff loses a little of what the original person meant, and nobody finds out until the end of the line. (If you've ever read a ticket and wondered who wrote it and what they were thinking, you've played this game.)

An AI-native software development lifecycle (SDLC) changes the shape of the whole process. The idea gets written down once, in a file, and every stage reads that same file. Four ideas hold it together.

![hero-line-vs-loop](https://www.bitovi.com/hubfs/hero-line-vs-loop.svg)

The line becomes a loop. What happens in production feeds the next round of planning.

-   **The line becomes a loop.** Signals from production flow back into the next piece of planned work instead of landing in a backlog nobody reads.
    
-   **Each stage leaves a file.** A stage ends by committing a document, such as `intent.md` or `spec.md`, that the next stage reads. Nothing important lives only in someone's head or a chat thread.
    
-   **The commit history is the audit trail.** If every decision is a file in the repository, you can see what was asked, what was decided, and who approved it.
    
-   **People stay accountable at the gates.** Agents do the drafting and the checking. People decide at a small number of defined points.
    

![artifact-thread](https://www.bitovi.com/hubfs/artifact-thread.svg)

The artifact thread. Each file is the input to the next stage, and the last one feeds the first.

The second idea matters most for leaders. A file in a repository can be reviewed, compared with earlier versions, and approved. A decision made in a meeting cannot. When agents do more of the work, that difference decides whether you can trust the output.

## The six stages

The course walks through six stages. Here is the single most important change in each. For more detail, the [Bitovi Interactive version of Anthropic’s AI Native SDLC playbook](https://bitovi.github.io/ai-native-sdlc-playbook/) has a page per stage.

![six-stages-shift](https://www.bitovi.com/hubfs/six-stages-shift.svg)

The six stages, before and after.

### 1\. Plan: capture intent in hours

Traditional planning turns an idea into agreed work over several weeks of meetings and rewrites. The course instead captures intent in an `intent.md` file: the goal, who it is for, the limits, and what done looks like. It says this can take intent capture from multi-week to hours.

One of my favorite ways of working in modern tech is to record and transcribe a meeting. We humans get on a call together and literally just talk about what we want to happen. Feed the transcript into Claude, and out pops an intent document! A person still reads and corrects it before it's committed, but the hard part (getting the idea out of people's heads) is done in one conversation.

The file can start three ways: a person has an idea, a ticket is filed, or an alert from production raises an issue. A person approves it, and that approved file starts everything else. See the [Plan stage](https://bitovi.github.io/ai-native-sdlc-playbook/plan/).

### 2\. Design: a spec in one session

An approved `intent.md` becomes a `spec.md` in a single working session. What makes this safe is how your standards are handled. Security rules, API conventions, and design patterns are packaged as skills, which are reusable instruction sets the agent loads when it needs them.

This turns standards from a wiki page people forget into something the agent applies every time. It is the course's answer to keeping institutional knowledge from walking out the door. See the [Design stage](https://bitovi.github.io/ai-native-sdlc-playbook/design/).

### 3\. Build: plan first, then run in parallel

Build has four practices that work together:

-   **Plan mode.** The agent proposes an approach, and a person approves it before any code changes are made.
    
-   **CLAUDE.md.** A short file of project rules the agent reads at the start of every session. The course advice is to keep it under a page.
    
-   **Skills.** The same packaged standards from the design stage, now applied while coding.
    
-   **Parallel sessions.** Several agents work on separate pieces at once. The course suggests starting with two or three. It's a little like managing a team that never needs coffee... or sleep.
    

The shift is from one developer doing one thing at a time to a developer directing a few streams of work. See the [Build stage](https://bitovi.github.io/ai-native-sdlc-playbook/build/).

### 4\. Test: a feedback loop and continuous evals

Give the agent a way to check its own work, such as running the tests and reading the failures, and it fixes many problems before a person sees them. This creates a feedback loop that saves time and prevents `final_final_forrealthistime_2.ts`.

For anything that depends on AI behavior, the course adds evals. An eval is a repeatable test that scores AI output against what you expect. The course suggests collecting 20 to 50 real tasks and running them in your CI pipeline on every change, so a regression shows up the way a failing unit test does. See the [Test stage](https://bitovi.github.io/ai-native-sdlc-playbook/test/).

### 5\. Deploy: layered review, with gates you control

Review is where many teams stall, so the course layers it. An AI reviewer reads every pull request first, so people can spend their time on design and risk. The course says time to first review falls to minutes. It also suggests capping style comments at 5 nits per review so the feedback stays readable. In our own setup we go further and have the agent resolve every review item, nits included. More on that below.

Hooks add the approval gates. A hook is a script that runs at a defined moment, for example before a deploy, and can stop the process until a person approves. Autonomy is set by environment: an agent may have wide freedom in a sandbox and very little in production. See the [Deploy stage](https://bitovi.github.io/ai-native-sdlc-playbook/deploy/).

![people-in-the-loop](https://www.bitovi.com/hubfs/people-in-the-loop.svg)

Agents do the drafting and checking. People answer one question at each gate.

### 6\. Maintain: production feeds the next intent

The loop closes here. Production signals, such as errors and latency, are compared with a baseline. The course uses a 30-day rolling baseline and bands at 1, 2, and 3 sigma (standard deviations) to separate normal noise from a real change.

When a signal crosses a band, an agent can diagnose it and draft a new `intent.md`. A person decides whether it is worth doing. That is how the end of one cycle becomes the start of the next. See the [Maintain stage](https://bitovi.github.io/ai-native-sdlc-playbook/maintain/).

## What this looks like in practice

Bitovi is helping a top U.S. insurance company build shared CI/CD workflows as a part of modernizing their digital transformation. Here's a quick AI-native SDLC before-and-after of that effort:

**Before.** A ticket came in and got assigned. Someone worked on it for a few days. They wrote tests if they were feeling adventurous, but there were usually gaps. Then they opened a pull request with a short description that assumed every reader already had all the context in their head. The reviewer did an "as good as humanly possible" review of the code, and sign-off came down to a (probably) gut feeling. (We've all been that reviewer. No judgment.) We merged, thought we were good, and there was a high chance of regressions.

![story-before](https://www.bitovi.com/hubfs/story-before.svg)

Before: one person, a few days, and a gut-feel sign-off.

**Now.** Claude pulls the ticket, writes the tests, builds the code, and runs the tests locally using skills, scripts, and hooks. We push (Claude pushes) to source control. Claude then spins up sandbox tests across a range of repositories and posts the results back to the pull request. The pull request description is thorough and assumes nothing from the reader.

A person still approves the pull request. The difference is that they now have the full context and links to every test run.

Before that person even gets there, Claude does its own pull request review in a separate session, using a different skill, and posts it to the ticket. Keeping it in its own session matters. One agent implements and another reviews, and each has to keep its own context, so the review is adversarial and the reviewer never grades its own homework. Every review item gets resolved, nits included. There's no reason to skip them. Be thorough.

![story-after](https://www.bitovi.com/hubfs/story-after.svg)

Now: Claude implements, a separate session reviews, and a person approves with full context.

So by the time a person looks at the change, it has had a world-class implementation, a thorough review, and follow-up fixes for anything the review found. And the docs get updated with every change too.

## Where to start

Six stages at once can sound like a large program. It does not have to be. The course organizes its twelve plays by dependency. Some plays need nothing else first. Others only make sense once an earlier one is in place.

The [roadmap page](https://bitovi.github.io/ai-native-sdlc-playbook/roadmap/) in our interactive playbook shows that dependency map. A practical way to use it:

1.  **Pick a play with no prerequisites.** Writing `intent.md` by hand, or adding a short `CLAUDE.md` to one repository, are both good first moves.
    
2.  **Run it by hand before you automate it.** Prompt the agent yourself and review every output. You learn what good looks like and where it goes wrong.
    
3.  **Then automate.** Once the manual version works, turn the prompt into a skill, a hook, or a CI step.
    

![start-here](https://www.bitovi.com/hubfs/start-here.svg)

Start small. Each play makes the next one easier.

Start with one team and one repository. A team that has felt one stage change is a better advocate than a slide deck.

## How to tell it is working

Because every stage leaves a file, most of the measurements already exist in your repository and your tracker. The course pairs each play with a few simple measures. Three examples:

-   **Time to a committed intent.md.** Read it from Git history, from the first conversation to the approved file. The course expects it to fall from multi-week to hours.
    
-   **Eval pass rate over time.** A steady or rising rate tells you the AI parts of your system are holding up as models and prompts change.
    
-   **Review time per pull request.** This comes from pull request data and should fall as the AI reviewer takes the first pass.
    

Pick two or three of these before you begin, and write down today's numbers. Leaders then have something concrete to look at in a month, instead of a general feeling that things are faster.

## What tends to go wrong

A few traps are worth naming before you start. Ask me how I know.

-   **Automating a fuzzy step.** If nobody agrees what a good spec looks like, an agent will write a fast, confident, wrong one. Settle the definition first.
    
-   **Skipping the gates.** Speed without approval points lets a mistake reach production sooner. Decide where people sign off before you add autonomy.
    
-   **Changing one stage only.** Faster build with the old planning and review is the problem we started with.
    
-   **Treating it as a tooling project.** The hard part is agreeing on files, owners, and gates. Tools come second.
    

## How Bitovi helps

Bitovi is an official Anthropic partner, and we help teams change how they deliver software with AI. There are two ways to begin.

-   **Embed and scale.** Bitovi experts work inside your teams as AI Captains. Together we set up the processes and intelligent automations that suit your organization, prove them on real work, and use that success to scale across the organization.
    
-   **Start at the root.** We work with many teams at once to design a new operating model for delivery.
    

If you are not sure which fits, our paid AI Adoption Workshop helps you choose processes and use cases, and gives you a way to identify and prioritize them. We also run Art of the Possible sessions, a webinar-style demonstration of what AI can do for your teams. They are free with any paid engagement.

Your code is already fast. It's time for the rest of the process to catch up.