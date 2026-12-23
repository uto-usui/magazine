---
title: "A universe for agents"
source: "https://sidebar.io/out/50272"
publishedDate: "2026-12-23"
category: "design"
feedName: "Sidebar"
---

December 21st 2026

Self-modifying graphical interfaces powered by agents are fascinating. After using one for a week I believe they are going to be the tool of choice for people who want to use agents extensively. I call this pattern "Agents Universe".

A week ago I built a small space for agents, asked a swarm to build weird things, and I swear I've seen the singularity there:

Among the things that appear in this video you can see:

-   a WebGL Physarum simulation that extends across the canvas in SVG
-   a "Ministry of Minor Permits" that stamped the other agents' work
-   a fortune teller that talks about the other experiments
-   a music tool where the instruments are based on the position and size of the elements on the canvas, so when you edit the canvas, the music changes 🤯.

When agents are given the means to express themselves and are aware of each other, they do incredible things.  
I'm currently writing this article in a dedicated interface, tailored for my preferences: a rich markdown editor with vim bindings, a space for drafts, margin notes and agents that shame me when a sentence makes no sense.

The general idea behind this was along the lines of: "Instead of replying with text in a chat, a swarm of agents gets the whole DOM to reply and can interact with each other".

Any aspect of this interface can be modified live by agents, including the interface for prompting them. Ultimately it is capable of turning itself into... anything. The final interface to build them all.

## Obvious in retrospect

In its initial state the interface is, in fact, rather modest.

![](https://sidebar.io/out/media/screenshot-2026-12-20-at-00-38-59-2.png)

Back in June, Paul Graham wrote this tweet:

> [![](https://sidebar.io/out/media/tweet-paulg.jpg)**Paul Graham**@paulg](https://x.com/paulg/status/2067633525168165076)
> 
> No one knows yet what the next form factor for computing will be, and yet there will be a next form factor, and it will seem obvious in retrospect.
> 
> [June 18, 2026](https://x.com/paulg/status/2067633525168165076)

After just a week using this I'm convinced that a blank page where agents benefit from the full capabilities of the browser is the "obvious in retrospect" interface.  
In a way this is "the bitter lesson" applied to interfaces: hand-crafted interfaces get in the way.

## A better place for artifacts

So, what do you do with an interface that can do anything?  
Exactly what we already build with agents and artifacts, but in a better way. You make tools that adapt to the problem. You put side by side your notes, prototypes, visualizations... anything that helps you think and make decisions.

Artifacts are very rich and very useful. All they need is a better place than being left on the side of a chat.

Here are some examples of how I've used artifacts for my projects:

Here is another example: I asked it to build a page with several icon options. Clicking on an icon immediately applies it to the application.

## Things I like about this setup

#### Building tools in this environment is _fast_.

Modifying the interface while working causes very little disruption because the changes are contextual and very "work oriented". I am not building the perfect tool instead of doing the actual work.

#### Let the agents fight cooperate with each other

If this is a universe for agents, we should not try to separate them from each other.  
This year we learned to isolate the work of agents into separate worktrees. In this setup, agents can modify the work of other agents and expect their own work to be modified by other agents. I'm a bit surprised by how well it works, but even with worktrees agents have to eventually resolve merge conflicts so both ways are kinda equivalent.  
Allowing multiple agents to work at the same time is essential for the fluidity of the experience.

#### Complete flexibility solves hierarchy issues

A part of building a good interface is grouping related things together. Most agentic interfaces offer very little in the way of organizing your work. Generally all you have is a list of tasks in a sidebar. Maybe this is good for organizing chats, but this does not scale for complex projects.  
A malleable interface lets you organize work in a network rather than a tree. You can also display the same elements in different places, where they are needed.

#### Parallels with Lisp languages

Lisp is a programmable programming language: you use the language to build a language that suits the problem at hand.  
Similarly, what we have here is an interface that can adapt to the problems at hand. But this goes one level further, because these domain-specific interfaces can use both the capabilities of the computer and the intelligence of the agents.  
From Lisp and Emacs we know that a small extensible core is great but having some batteries included is welcome. Also, the lack of structure can be destabilizing. Well-designed distributions can help people get used to the system.

## Similar approaches

Many people have already realized how powerful these interfaces are:  
In October, Patrick Collison [mentioned integrating a way to self-improve his apps](https://x.com/patrickc/status/2116636967517798672).  
[Pi Dev](https://pi.dev/) is built around the idea of a small core, with strong extensibility capabilities.  
[Superego](https://superego.githubnext.com/) by [Mikkel Malmberg](https://x.com/mikker) is based on similar principles, although the interface in its current iteration seems more oriented towards software projects.  
There is a rich history in the malleable software scene, which Ink & Switch detailed in [their 2025 essay](https://www.inkandswitch.com/essay/malleable-software/). Their own [Patchwork](https://www.inkandswitch.com/project/patchwork/), which they demoed at Local-First Conf in July, embodies these principles.

## An interface for 2027

For me there is no way back. I don't see myself using anything else for working with agents.  
Other people have noticed the same thing, the idea of self-modifying apps is in the air these days.  
2026 was the year of Skills and Worktrees, 2027 will be the year of Agents Universes.