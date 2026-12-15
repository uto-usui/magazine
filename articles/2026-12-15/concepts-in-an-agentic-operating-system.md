---
title: "Concepts in an Agentic Operating System"
source: "https://www.lukew.com/ff/2176/concepts-in-an-agentic-operating-system"
publishedDate: "2026-12-14"
category: "design"
feedName: "LukeW"
author: "info@lukew.com (Luke Wroblewski)"
---

Today's AI products are an ever increasing set of features wrapped around chat threads. Every few weeks a new noun shows up (projects, spaces, artifacts, skills, plugins, connectors) each with a different mental model for where things are and how they work. Can all this get simplified to just a few concepts that define a truly agentic operating system?

Despite lots of technology and [constant iteration](https://www.lukew.com/ff/2117/platform-shifts-redefine-apps), the modern computing paradigm can be expressed pretty simply. You have an interface that runs applications, and those applications work on files. Underneath there's a kernel, network, security, hardware, etc. that most people never have to think about.

![Alan Cooper quote on concepts in software](https://static.lukew.com/alancooper_software_concepts.png)

Actually explaining [how](https://medium.com/@Asadi123/how-does-operating-system-work-part-1-46a406af57cd) a computer operating system really works takes a long time, but the version people carry around in their heads fits in one sentence. That's a big part of why computers work for so many people.

Now try doing the same for today's AI products. Projects are now spaces, spaces have tools, tools can use plugins, plugins use connectors, skills are prompts, and you can make artifacts which be turned into apps in some cases... You get the idea. Everyone building in this space seems to be struggling with an evolving set of concepts and how they fit together. That makes it hard for end users to know what's going on and where the things they're working on and with are.

![concepts in Claude AI changing on a weekly basis](https://static.lukew.com/concepts_in_claudeai2.png)

So what are the interface, apps, and files of an agentic operating system? What set of concepts could we simplify down to? My current thinking (which may well change tomorrow given how fast things move in AI) is that the agent [ultimately](https://www.lukew.com/ff/2159/ai-agents-and-layers-of-abstraction) becomes the kernel: a manager and coordinator of running tasks on computer hardware. When an AI model works at that level, you don't have to think about which machine or which chat thread something lives on. Your agent can act on it all.

In this model, the agent also takes care of organization. It makes "folders" with your stuff in them and lets you share them to cover two critical collaboration use cases: working on something with someone, and handing someone a thing you worked on. It can talk to or manage other agents to get things done as well, including other people's agents.

In this model people shift from "this is my computer" to "this is my agent" or "this is my AI". Your device (my phone, my car, my TV, my watch) is no longer the binding construct. Your agent picks up wherever you are. That's pretty abstract so let's look at hints of what this looks like where you might least expect it... Siri.

I'm very aware that when it comes to AI, Siri is last on most people's list and Apple's new [HomeView](https://www.apple.com/apple-homeview/) isn't close to a breakout hit. But the device does point to a future where an agent is the computer. At first I was confused why the HomeView shipped with a bunch of Apple apps: "great another set of app icons to manage". The HomeView, though, can access multiple views/features of each app and surface them in response to voice commands.

![results from the Weather and find my apps in Apple's Homeview](https://static.lukew.com/homeview_%20MapsWeather.png)

Ask whether it's going to rain at 7am tomorrow and HomeView brings up the weather app with a line marking 7am on its rain chart. Ask where a family member is and it shows them on a map using the Find My app. The agent decides what app to run, when, [and how](https://www.lukew.com/ff/2115/rethinking-applications-for-ai).

Obviously, that app view or feature can also be generated on the fly by your agent. Today, that's too slow. Which is probably one of the reasons Apple uses their existing apps. But [just-in-time](https://www.lukew.com/ff/2139/ai-enables-as-needed-software-features) interfaces are pretty much inevitable. AI models will just build the UI you need, when you need it.

So you have an agent, your stuff (likely still represented as files), and ephemeral UI that may take a while to shed the apps label. That's the kind of simplification we should be pushing towards instead of more sites, sessions, projects, plugins, spaces, skills, artifacts, connectors, etc. etc.