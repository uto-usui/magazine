---
title: "The human-centered approach designers bring to AI evals"
source: "https://uxdesign.cc/the-human-centered-approach-designers-bring-to-ai-evals-bb92a2244265"
publishedDate: "2026-12-11"
category: "design"
feedName: "Sidebar"
fetchedBy: "playwright"
---

## If we know users best, shouldn’t we have a say in how we assess AI systems’ reliability?

[](https://arinbhowmick.medium.com/?source=post_page---byline--bb92a2244265------------------------------------------)

[![Arin Bhowmick](https://miro.medium.com/v2/resize:fill:32:32/1*XIRnKrYzq1vcuMcbKI3E3g.jpeg)](https://arinbhowmick.medium.com/?source=post_page---byline--bb92a2244265------------------------------------------)

8 min read

3 days ago

Press enter or click to view image in full size

![Cover illustration for “Why AI evals need designers’ unique POV,” showing a UX designer leading an AI evaluation discussion with an AI robot, a developer, and a product manager around a table, highlighting the importance of including designers and a human-centered perspective in AI evals.](https://miro.medium.com/v2/resize:fit:700/1*Hn_-B54k_9BdM_iVxCUrqA.png)

AI evaluations (better known as AI evals) are one of many practices that seem to be exclusive to software developers and product managers.

When teams decide what and how to evaluate an AI product, however, they don’t limit themselves to talking about the technical side. They also define what “good” means for the product: whether the AI completes the user’s task correctly, produces accurate and relevant responses, behaves safely, handles edge cases, and delivers a consistent experience.

Designers should be part of these decisions. The problem is that they are often brought into the process only after the evaluation criteria are defined or not involved at all.

It’s time to break that habit. We should have an important role in how AI quality is defined and how evaluation criteria are built. Our understanding of users, context, goals, behaviors, and expectations gives us a perspective that is hard to replicate.

Let’s put that human lens to work.

### When AI passes the evals but fails the user

I’ve read a fair amount about AI evals this year, including consultancy explainers, [guides for product managers](https://www.news.aakashg.com/p/ai-evals), research papers, and interviews with people building AI products and [training professionals](https://www.youtube.com/watch?v=BsWxPI9UM4c&t=1s) on this new skill.

The conclusion I take from all of these pieces is that an AI system can pass every technical eval and fail the user. So a product can have perfect architecture on the software development side and still feel unusable or cause an unpleasant experience to the person who uses it.

An example to understand this is seeing how an AI assistant works when it helps someone write a performance review. The user can get a response that could be correct, an answer with no obvious error. But it may sound too confident when the evidence is thin (making up results or contradicting its own logic).

The surest way to catch those issues is to have someone on the evaluation team recognize them as things to test for.

Designers do this all the time when building new features. We always keep the end user in mind and consider the different scenarios and situations they might encounter, including unusual behaviors and edge cases.

Just see [how Figma evaluated its AI-powered tool, Make](https://www.firstround.com/ai/figma). Their team used a human-centric eval process to build the best tool possible for its target user base.

Designers and product managers were deliberately included in the evals because the team expected them to use Make. They tried different prompts, reviewed what Make produced, and scored the results.

Figma collected around 1,000 examples of projects people wanted to build. They saw where Make worked, where it failed, and how people used it in ways the team hadn’t expected. The feedback they collected shaped the product’s features and designs.

In all of that, designers were acting as users testing the system, as well as evals architects. Every result was scored on two scales from 1 to 4: one for whether the thing worked, and one for whether it looked good and whether anyone would want to use it. So, designers’ judgment shaped the evaluation rubric.

We understand the people using the product and what a good experience should look like. More importantly, we can spot where the product falls short and help the team figure out what needs to change.

Press enter or click to view image in full size

![Illustration showing an AI robot beside a technical AI eval checklist marked “Passed,” while a confused user questions an AI-generated response on their laptop, illustrating how an AI system can pass technical evaluations while still failing the user experience.](https://miro.medium.com/v2/resize:fit:700/1*XZonibqsMr803AcIQ_-QoQ.png)

### AI evals require taste and judgment

Taste and judgment are probably the two qualities I’ve written about most this year. They’re designers’ most valuable contribution at a moment when AI is taking over a lot of the thinking and evaluating. You should not outsource them.

The word taste in particular sounds like preference, like something you either have or you don’t. At least that’s what most non-designers assume. It means deciding what good looks like for a particular person, doing a particular job, with a particular amount riding on the outcome, and being able to explain that decision to someone who disagrees. Every design critique runs on it.

Evals need those decisions made before any measurement starts: what gets tested, what counts as acceptable, how much error a product can carry… Right now, engineering and product teams make them, with design brought in afterward.

There are three points in that process where designers can make a difference.

### #1. Write the criteria

Writing criteria implies deciding what “good” means. Developers consider a “good output” a system that takes the request and does what it was built to do. In design and product, good usually means a trustworthy and usable solution.

Suppose the AI system receives a question it can’t answer. This may happen because it needs a record from a database it can’t access, or the regulation it based its argument on has changed.

## Get Arin Bhowmick’s stories in your inbox

Join Medium for free to get updates from this writer.

Remember me for faster sign in

In this case, it can do two things:

1.  It can say it doesn’t have the information.
2.  It can write an answer anyway, in the same confident tone it uses for everything else, and leave the person to discover the problem on their own.

Both responses meet the technical evaluation criteria. After all, the system is giving you an answer, and unless the eval has the right one stored to compare against, nothing flags that it was invented.

I’m sure you’ve experienced this with whichever tool you use: there’s an answer to every single query, every time. Models are trained to be helpful. And for these systems, a confident answer is more helpful than admitting doubt.

Designers can’t let this pass. We build products to serve people and give them the best experience possible. An answer that isn’t 100% factual, delivered with complete confidence, wrecks it. We know that better than anyone.

So we set the criterion:

> _When the system doesn’t have the information it needs, it says what’s missing instead of guessing._

With that rule in place, the user knows to check another source instead of trusting a system that sounds more certain than it is.

### #2. Audit the test set

When we run UX research, we test with the people who will use the product. Every AI evaluation runs against a list of examples, too. People are involved in grading the results, but the examples themselves are another matter; most look too “clean.” They read as if there were just one perfect user (too good to be true) using the product.

Real people are messy by nature. They cut sentences halfway through and answer the same question differently depending on the day, the deadline, or how much they already trust the system. Humans are unpredictable.

[The Institute of AI Product Management](https://www.institutepm.com/knowledge-hub/ai-evaluation-design-guide) warns that one of the most common mistakes when doing AI evals is evaluating systems on ideal, well-formed inputs. They call this trap the “golden path illusion.” If you only test your AI against curated, pristine prompts, you will get an optimistic quality estimate that’s as spectacular as it is surreal.

UX teams are trained to avoid unrealistic samples. Every time we plan a qualitative study, we know which users to recruit and what tasks to give them. Our core skills transfer directly to building a realistic test set for an AI eval.

It’s true that sourcing and building a test set from real-world situations takes longer. It can cause friction and even push a release date. But designing an evaluation framework tested against the chaotic nature of the people who will use it is non-negotiable.

### #3. Rank the failures

There are three main ways to run an eval:

1.  Programmatic rules are code-based checks with a yes-or-no answer.
2.  LLM-as-judge uses a second model to score outputs against a rubric.
3.  Human evaluation puts people in front of a sample of outputs with the same rubric.

At the end, you get a number. Something like “94% of cases passed,” or “an average score of 3.8 out of 5.”

A pass rate just counts failures. One failure is one failure, no matter what it was. A rubric score rates each answer on a scale. But it’s rating the answer (was it clear, was it relevant, did it read well), not how it affected the user.

In 1994, [Jakob Nielsen](https://www.linkedin.com/in/jakobnielsenphd) [published a method](https://www.nngroup.com/articles/how-to-rate-the-severity-of-usability-problems/) for rating how serious a usability problem is. He said a problem’s severity combines three factors: frequency (how often it occurs), impact (how difficult it is for users to overcome), and persistence (whether they get past it once they know about it or keep running into it). He put that on a scale from 0 to 4, where 1 is cosmetic and need not be fixed unless there’s spare time, and 4 is a catastrophe that has to be fixed before the product ships.

We could use the same method to rate failures when evaluating AI systems.

Now, these systems are probabilistic. You can ask the same question twice and get two different answers, and one of them might be made up. In a regulated industry, that made-up answer could end up in an audit or a financial report. If the eval team doesn’t include someone who can describe what a good solution looks like, nobody is checking for that. That puts the company, its customers and the people using the product at risk.

Product managers usually decide which failures the business can live with. That’s the right call for them to make. But what if designers helped by telling them what each failure did and what it cost the user? We’re the ones who watch that happen. We can tell whether someone ignored the error and carried on, or lost trust in the system and stopped relying on it.

Press enter or click to view image in full size

![Illustration of a UX designer standing outside a closed door while a developer, product manager, and AI robot conduct AI evaluations around a table, visualizing how designers are often excluded from the AI evaluation process.](https://miro.medium.com/v2/resize:fit:700/1*50VMSqyjkzscYMs2ZDVe_A.png)

### Evals without designers is a business risk

It’s a big mistake to treat AI evals as a forbidden territory for designers, due to its technicality.

We have always had to make calls when answers aren’t obvious and decide when something feels wrong, even when we can’t point to a failed requirement. We question the assumptions behind the work.

So if you’re a designer working on an AI product, don’t leave the eval to technical teams or the people writing the tests. Have a say in what gets tested and how the results are judged.

[_Arin Bhowmick_](https://www.linkedin.com/in/arinb) _(_[_@arinbhowmick_](https://twitter.com/arinbhowmick)_) is Chief Design Officer at SAP, based in San Francisco, California. The above article is personal and does not necessarily represent SAP’s positions, strategies or opinions._