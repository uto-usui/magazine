---
title: "Inside a Figma PM’s AI toolkit"
source: "https://www.figma.com/blog/inside-a-figma-pms-ai-toolkit/"
publishedDate: "2026-12-09"
category: "design"
feedName: "Figma Blog"
---

How can AI help product managers cover everything the job asks of them? For Ezra Mechaber, that starts with everyday needs like tracking outstanding decisions in Slack. On the podcast “[How I AI](https://youtu.be/ztt8irafLMQ?si=wUIOtnvlTnvqpsWN),” Ezra told host Claire Vo about his team’s Product Manager Operating System (PM OS), a shared AI toolkit of 31 skills that Ezra helped build for PMs at Figma. In this excerpt from their conversation, Ezra explains how Figma’s PMs use the toolkit and shares his experiments with AI-assisted testing and writing.

![](https://cdn.sanity.io/images/599r6htc/regionalized/fea5426e3c8bae1900c86537a2b8a1fffb422cba-800x800.png?w=800&h=800&q=75&fit=max&auto=format)

Claire V.

What were the problems that you thought were most important for PMs to solve with AI?

![](https://cdn.sanity.io/images/599r6htc/regionalized/dc392c07c7caa9ff4054dd6182d07ab0c4e077f3-2721x3200.png?w=2721&h=3200&q=75&fit=max&auto=format)

Ezra M.

The thing about being a PM is that you’re doing too many jobs. Which ones are you doing poorly or not doing at all? That’s where I started. For example, I often forget to loop in our incredible support team at the right time before a launch. Could AI help me remember? I’m also bad at meeting notes, but we have transcription tools. How could I get good enough at those so I’m not blocking other people? A lot of the skills grew out of those everyday needs.

![](https://cdn.sanity.io/images/599r6htc/regionalized/fea5426e3c8bae1900c86537a2b8a1fffb422cba-800x800.png?w=800&h=800&q=75&fit=max&auto=format)

Claire V.

I love this idea that you started with tasks you needed to do more consistently. I talk a lot about how AI can help raise the floor; help us do a little better on the baseline. You built PM OS to help with that. How are you relying on it day to day?

![](https://cdn.sanity.io/images/599r6htc/regionalized/dc392c07c7caa9ff4054dd6182d07ab0c4e077f3-2721x3200.png?w=2721&h=3200&q=75&fit=max&auto=format)

Ezra M.

PM OS started as a really simple repo, or collection of files. It’s a shared AI toolkit that I helped build alongside Lawrence Luk, a PM at Figma, and Jinen Kamdar, Director of Product at Figma. They actually [gave a talk about it](https://www.youtube.com/watch?v=2nn5J6tUzwE) at Config this year. We started by giving it instructions on how to behave: “You’re the PM’s chief of staff. You know their work.” Every PM at Figma can download the same basic setup and has a private workspace for their own work.

![](https://cdn.sanity.io/images/599r6htc/regionalized/fea5426e3c8bae1900c86537a2b8a1fffb422cba-800x800.png?w=800&h=800&q=75&fit=max&auto=format)

Claire V.

How did you get other PMs at Figma involved in building and using PM OS?

![](https://cdn.sanity.io/images/599r6htc/regionalized/dc392c07c7caa9ff4054dd6182d07ab0c4e077f3-2721x3200.png?w=2721&h=3200&q=75&fit=max&auto=format)

Ezra M.

We had a really small Slack channel of just a few of us hacking away. We had that sort of Cambrian explosion of a thousand skills and then started to whittle stuff down. Then we did an offsite with every PM at Figma where we had everyone install it, use it, hack on it, come up with what was good, what was bad, just roast it. Some of the skills came out of that. Some got whittled down or whittled away. As the models have gotten better, I’ve been trying to take stuff out that’s no longer useful. We also had a public Slack channel, and engineering managers started using it and asking if we could help them think about how to do knowledge work for engineering. Our data scientists have one that is essentially a fork of this.

## [Turning everyday tasks into skills](#turning-everyday-tasks-into-skills)

![](https://cdn.sanity.io/images/599r6htc/regionalized/fea5426e3c8bae1900c86537a2b8a1fffb422cba-800x800.png?w=800&h=800&q=75&fit=max&auto=format)

Claire V.

Can you walk us through a couple of your favorite skills in PM OS, maybe ones that teams haven’t thought of or that you think are particularly useful?

![](https://cdn.sanity.io/images/599r6htc/regionalized/dc392c07c7caa9ff4054dd6182d07ab0c4e077f3-2721x3200.png?w=2721&h=3200&q=75&fit=max&auto=format)

Ezra M.

At the start of a conversation, it reads some information about who the PM is and who they work with. We have several different org chart tools, and none of them are stitched together in useful ways. So one of the skills is literally: Who works on this team? Who owns x? It uses that when it writes docs. If you need review on a doc, you don’t need to remember to say, “My engineering manager is Amin.” It just adds all of the relevant people.

We also use it in Slack. I feel like anyone who’s in a large enough org in tech knows Slack becomes really unruly. We wanted to help PMs know where to focus, so I ran a skill called “what’s up” six times a day. It pulls all of my relevant Slacks and projects together: who I owe stuff to, what decisions are outstanding. It looks at certain channels we’ve identified as useful and reads the whole thread. It’s enormously helpful as someone who’s in way too many meetings and trying to do too many projects.

I also use the [Figma MCP server](https://www.figma.com/blog/the-tldr-on-mcp/)

all the time. One of our PMs built this amazing FigJam builder that produces these wild workshop templates very quickly. A lot of building that skill is figuring out what guidance to give it on how the templates should look and work. So there’s a lot of taste in how it’s designed.

My other favorite is probably coaching. As someone who used to manage people and is now an individual contributor again, I always wanted to make sure I was doing the first pass of my own coaching before taking it elsewhere. It uses our career ladder and my feedback as context, and remembers past experiences with colleagues to help me work through similar situations.

## [Experimenting beyond PM OS](#experimenting-beyond-pm-os)

![](https://cdn.sanity.io/images/599r6htc/regionalized/fea5426e3c8bae1900c86537a2b8a1fffb422cba-800x800.png?w=800&h=800&q=75&fit=max&auto=format)

Claire V.

You’re now working primarily in Codex. How are you using it?

![](https://cdn.sanity.io/images/599r6htc/regionalized/dc392c07c7caa9ff4054dd6182d07ab0c4e077f3-2721x3200.png?w=2721&h=3200&q=75&fit=max&auto=format)

Ezra M.

It’s a total beast at bug bashing. When we’re about to launch an experiment or redesign, we have FigJam files that explain how to bug bash the product: Here’s the test account, here’s the path to follow, here are the actions to do, and here are the things to look for. I’ve started giving the agent its own test account. Codex is much more diligent about following directions than I am. It runs through all of these scenarios in the browser, and when it’s done, it writes back to the FigJam board with what it’s done.

![](https://cdn.sanity.io/images/599r6htc/regionalized/fea5426e3c8bae1900c86537a2b8a1fffb422cba-800x800.png?w=800&h=800&q=75&fit=max&auto=format)

Claire V.

You also built a writing assistant prototype with the AI model Jev. How does that work?

![](https://cdn.sanity.io/images/599r6htc/regionalized/dc392c07c7caa9ff4054dd6182d07ab0c4e077f3-2721x3200.png?w=2721&h=3200&q=75&fit=max&auto=format)

Ezra M.

Jev is this model where you can ask complex questions in text and get essentially a number back. How good is this on a scale of one to 10? Is this true or false? It’s really fast and really cheap. I started thinking about all the different places we could use this that would change the way people work. If you’ve ever written a blog post and had a section where you aren’t sure what’s going to go there, you might write “TK” or leave some brackets. Or maybe you have a claim you’re not sure you have data for, and you need to go look it up in your notes later.

I built this prototype that makes a call to Jev anytime I stop typing. When you stop, it looks for places where you’ve left blanks or claims worth supporting, and it uses stuff in your library to substantiate those claims. Most people find it easier to keep writing than to stop and look something up. For example, I could say, “We spoke with X writers and they said,” and it both knows I need to finish this and pulls interview quotes from the library. The thing that blew my mind was that it was built for search and document retrieval as well. So it’s not just identifying that you’ve left something unfinished. It can take that block of text, relate it to a section in your library, and do it in real time.

![](https://cdn.sanity.io/images/599r6htc/regionalized/fea5426e3c8bae1900c86537a2b8a1fffb422cba-800x800.png?w=800&h=800&q=75&fit=max&auto=format)

Claire V.

One last question. When your AI is not giving you what you want, are you a yeller?

![](https://cdn.sanity.io/images/599r6htc/regionalized/dc392c07c7caa9ff4054dd6182d07ab0c4e077f3-2721x3200.png?w=2721&h=3200&q=75&fit=max&auto=format)

Ezra M.

No. Normally when I want to yell at AI, it’s because I’ve given it poor instructions. When you get a bad result, the odds that you’ve poisoned the context and asked a bad question are pretty high. I’ll occasionally find myself in loops, and usually my answer is: Start a new conversation and move on.

This is an edited and condensed version of Ezra and Claire’s discussion. For the full conversation, [watch or listen](https://youtube.com/watch?v=ztt8irafLMQ&feature=youtu.be) to the full episode.