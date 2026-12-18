---
title: "The most interesting question in the world right now"
source: "https://michaelrbock.com/most/"
publishedDate: "2026-12-17"
category: "design"
feedName: "Sidebar"
---

_13 Dec, 2026_

I talked to ~40 companies in the last month about the most interesting question in the world right now:

**Why can't AI _actually_ just do all knowledge work today? Why are we still hiring humans and not agents?**

There are two possible answers to this question: Diffusion or Training. The Diffusion camp believes it's a context & people problem, the Training camp believes it's a technology & model problem.

Depending on your belief, you might start or run a company taking one of these two approaches:

![Diagram of the Diffusion camp and the Training camp, the two answers to why AI can't do all knowledge work](https://bear-images.sfo2.cdn.digitaloceanspaces.com/michaelrbock/why-cant-ai-do-all-knowledge-work.webp)

## 1\. Diffusion: Deploy Cos

In path 1, the belief is the main bottleneck to automating more knowledge work is diffusion: a) configuring AI to work inside of enterprises and b) getting people to actually adopt it.

Companies with this viewpoint **are making money selling to enterprises** and tackling the adoption problem via:

**A) "AI Transformation"**: Deploying FDEs inside of enterprises to understand workflows and create custom agents.

(optionally: these agents can be meta-level improving: finding new ways to improve performance, micro RSI-style.)

The bottleneck to adoption in this worldview is expertise (enterprises don't have the expertise to build agents that actually work) and/or adoption (employees at enterprises could but aren't adopting agents and need change management to help).

**B) AI PE rollup**

In case you think it's hard to convince companies/people to adopt AI from the outside, you can buy the companies giving you more control to force them to adopt AI.

**C) Post-training custom models**: Harvesting the unique data of companies to train open-weight models to get better performance on specific domains.

There are a set of companies betting that collecting custom data from companies and helping them post-train custom smaller models will allow them to out-perform (either on cost, performance, or both) the frontier models[1](#fn-1).

_Note: I personally don't believe this hypothesis. I think we've learned the [Bitter Lesson](http://www.incompleteideas.net/IncIdeas/BitterLesson.html) enough times at this point that we should continue to believe bigger & bigger & bigger models will generalize better than custom smaller models. (Though we may continue to see post-trained smaller models for cost reasons[2](#fn-2).)_

## 2\. Training: RL Environment / Task Cos

In path 2, the belief is the bottleneck to AI doing all knowledge work is creating more environments & tasks for AI to train on to continue getting better at the things it can't yet do well.

Companies with this viewpoint **are making money selling to the labs** by taking one of a few approaches:

**A) Extract raw data from companies (external)**

Data brokers and others convince companies to license/sell their data to either turn into tasks (see below) or sell raw (for pre-training) to the labs.

This is likely mostly short-term revenuemaxxing, but the implicit "worldview" (if there is one) is that the labs will be the vessel through which knowledge work is automated - and the bottleneck is data.

**B) Extract data from companies (internal)**

In this variant, it's hard to convince companies to license their data, so you literally buy the companies, PE-style, and start to license your newly-acquired data.

**C) Turn raw data into tasks**

Assuming you have access to raw data (via 2A or 2B), this step involves turning that raw data into verifiable tasks to sell to the labs to do post-training on. It seems like tasks are 5-10x more valuable today (Dec 2026) than raw data.

You may have this expertise in-house (i.e. you both source the data and can create RL environments) or you may be a non-technical data broker looking for technical help creating tasks from your raw data.

**D) Experts create tasks (mass-market)**

In this variant, you become a large hiring/expert marketplace, finding experts across domains to label data and create tasks. The experts are likely creating made up data or obliquely syphoning data from their actual work (and/or frontier model tokens), in a way everyone turns a blind eye to.

There are perverse incentives here, because the experts on the platform likely want to make as much money, with as little work as possible.

**E) Hand-curate hard tasks (high-quality)**

Some task companies take an alternative approach: instead of contracting with a high-volume of experts, these shops hire very smart, often junior, programmers who spend 1-2 weeks creating very high-quality, hard tasks that sell for a premium.

**F) Generate synthetic tasks**

Some orgs are eschewing human experts. Learning from [AlphaGo and move 37](https://en.wikipedia.org/wiki/AlphaGo_versus_Lee_Sedol) they believe that fully synthetic pipelines can produce hard tasks at the frontier (i.e. that frontier models can only solve XX% of the time) and continuously, via "self-play", produce harder & harder tasks to help AI models continually improve.

* * *

There's a lot of overlap between these companies - taking one approach does not preclude them from taking another (or planning to do more in the future). For example, a Diffusion Co. may work with an enterprise to extract raw data, turn it into tasks, and then _also_ do post-training in addition to building agents for the enterprise to adopt.

![Chart of the gap between what models can do, which training companies raise, and the work actually automated, which diffusion companies raise](https://bear-images.sfo2.cdn.digitaloceanspaces.com/michaelrbock/knowledge-work-capability-vs-automation.webp)

Here's how I think things will play out:

On the Diffusion side:

There's a huge Capability Overhang at the moment. Models are really really good at lots of tasks and not adopted nearly to the level they "should" be. Diffusion Cos will do amazingly well across lots of verticals seeping this intelligence into the economy via context, harnesses, change management and elbow grease.

On the Training side:

Human data will be saturated, eventually. There's a lot of work to do (and people financially motivated to do it) to reach into every corner of the economy to find & extract knowledge work data for the labs to train on.

But you only need so much of it. Once models have saturated a task area, e.g. financial modeling, they don't need more data in that area. The search for data is Depth-first.

That means, eventually, the only Training path is Generating synthetic tasks. You can start by training models to do 1 human's worth of work, then a team of human's work, but eventually, if you want the models to be superhuman, similar to AlphaGo's move 37, you have to have the model train itself to find creativity & ability beyond human data.

All paths lead to RSI[3](#fn-3).

_Thanks to Hannah Squier, Lakshman Mody, Yoni Rechtman, and Gavin Nachbar for reading & providing feedback on early versions of this post!_

To get notified (extremely rarely) when I publish a new post, subscribe here:

1.  A sort of prisoner's dilemma situation arises with other people in your field. If none of you defect and share your proprietary non-public data with a model company, you all can have unique data that you can post-train on and each stay at the frontier for your specific tasks. But as soon as one of you defects, the capability is in a frontier general model. At the moment, it seems like we live in the defection world of this dilemma: act accordingly.[↩](#fnref-1)
    
2.  There's also this question of what you believe is valuable and what is a commodity that you _want_ models to get good at. For example, accounting is a commodity for everyone but accounting firms and even within accounting firms some will view advice, service, brand, etc. as ultimately being more valuable than their ability to do rote production work.[↩](#fnref-2)
    
3.  I think there are extremely important safety considerations to this that we need to address (and even lots of safety considerations for RL envs/tasks themselves!), but I left those aside for now for the sake of keeping this essay focused on capabilities.[↩](#fnref-3)