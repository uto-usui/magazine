---
title: "AI design process"
source: "https://vanjek.co/bits/design-process"
publishedDate: "2026-12-14"
category: "design"
feedName: "Sidebar"
---

The process varies a little depending on where the work comes from: a client request, a fix based on a user report, me being proactive and improving something, or making something from zero. This is about the part after that, the execution.

### Sketch

I still like to think and scribble with pen and paper. I wish my sketches were pretty and polished, but they’re usually abstract shapes and notes that help me process what I’m trying to design, resolve or fix.

### Paper

Once I have the initial idea, however rough it is, I pull the actual screen or flow (if it exists) into [Paper](https://paper.design/) with [Paper Snapshot](https://paper.design/snapshot-extension).

Then, using the ideation, I prompt Claude (as I’m writing this, it’s Opus 5.5) to get at least a few directions, directly on the designs in Paper, based on my ideas and assumptions. The best part is that I can see the ideation play out in the design in a matter of minutes.

Depending on how confident I am in the fix, I give Claude some wiggle room to explore around the concept I’m proposing.

direction a

direction b

direction c

current

A few directions

If it’s a simple task, there’s a good chance I land on a solution I’m ready to run with. More often than not, though, this is where the real fun begins.

### The loop

This is where I manually tweak and try things out on the canvas. The speed and feel there are still unmatched: I can iterate without breaking my thinking to write a prompt. That doesn’t mean I don’t prompt. I tinker until something is rough but directionally right, then prompt Claude to expand the flow, polish it, bring in other elements, or work through the different cases.

The loop lasts until I have something that feels ready to make live and test. I don’t have a specific eval. It’s still a feeling, but one shaped by the research I’ve done and the experience I’ve built up, and in the end it’s my judgement call.

### Sandbox

When I think it’s ready, I build a fully coded prototype. Most of the time that happens in a completely separate sandbox, where I can go crazy without worrying about the real app environment, secrets, databases and so on. Sometimes it’s a branch of the actual product instead.

What helps is extracting the app’s data into a simple JSON file, so the prototype looks and feels like the real thing.

approvals.json

\[  {    "title": "Flight to Lisbon",    "amount": 420  },  {    "title": "Team dinner",    "amount": 312  },  {    "title": "Monitor arm",    "amount": 87  }\]

localhost:3000

Flight to Lisbon€420

Team dinner€312

Monitor arm€87

### Riffs

Depending on the task, I might bring in [visual-riffs](https://visualriffs.dev/?ref=vanjek.co), a little utility I made that lets me stack several versions of the same prototype, each with a description and the reasoning behind its concept. It also makes the process easy to share. Decision makers can go through the options and the thinking behind each one, so the conversation is about the trade-offs and not just one finished design.

### Dials

And if it’s something that needs customizing, I bring in [DialKit](https://github.com/joshpuckett/dialkit), another lovely utility by [Josh](https://x.com/joshpuckett), which lets me (and others) tune as many properties as we need.

Approvals

radius8

density4

accent

### Motion

A lot of what I work on needs animation and interaction. This is one of my favorite parts and I love to tweak the motion. Here I lean on [Emil and his skills](https://github.com/emilkowalski/skills), which take whatever I had in mind a step further.

### Ship

From here I’ll probably spend a few sessions prompting until the prototype works exactly the way I want, then it goes up, usually on Vercel. For each project or company I work with, I spin up a little repo where the coded prototypes live, so they’re all in one place. Pushing to GitHub gives me a URL I can share with the team, the client, or whoever else is involved.

### Feedback

Another utility I use from time to time is [Vercel’s toolbar comments](https://vercel.com/docs/comments). If it’s client work or it needs feedback, people can comment directly on the prototype.

That’s it, essentially.

### Wrap-up

Like I said at the start, the starting point varies, but this is how I execute. Research, testing and the other phases aren’t covered here.

It’s pretty simple. There’s no pile of skills, no billions of tokens, no one prompt that does everything.

I still experiment with different models, tools and skills, but as of writing this, this is my go-to process.

What designing with AI gave me is a way to iterate faster, to work on a coded prototype that’s basically one to one with the real thing, and to hand off the repetitive work: data manipulation and the like. The thinking part is still the good ol’ pen, paper and a little bit of brain.