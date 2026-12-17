---
title: "AI's Increasing Blast Radius"
source: "https://www.lukew.com/ff/2177/ais-increasing-blast-radius"
publishedDate: "2026-12-16"
category: "design"
feedName: "LukeW"
author: "info@lukew.com (Luke Wroblewski)"
---

Given how quickly coding agents have [changed](https://www.lukew.com/ff/2096/the-evolution-of-ai-products) the way software gets built, it's understandable that most conversations about AI's impact focus there. When you open up the aperture though, it's pretty clear the blast radius of AI is much wider.

A builder recently sent me a link to a 3D walkthrough of a cabin that captured the cabin before the walls were closed up, showing every stud along with the electrical, plumbing, and HVAC runs. Matterport, the company behind the walkthrough, only lets you view these online. There's no way to save one or run it off-line. And they don't make a Mac app. So I asked [Intent](https://intentapp.dev/) to make one. Within minutes, the full walkthrough was stored and running locally in a native Mac OS app.

![Matterport 3D walkthrough of cabin](https://static.lukew.com/matterport_website_3d.png)

That's the most obvious part of the blast radius: software development. Not that interesting anymore. Next I had Intent look up the plumbing, HVAC, and electrical codes for the location of the cabin and check every wall and material in the walkthrough, from the pipe in the laundry to the wire in the conduits. It noted the materials used, measured distances, and compiled a wall-by-wall report. Increasing blast radius: building inspection.

![Building Inspection done by AI from 3D walkthrough assets](https://static.lukew.com/cabin_wall_report2.png)

This analysis found a small problem: the metal strips protecting the dryer duct seemed to stop short of the wood framing, leaving a gap. I had Intent create a video walkthrough to the problem spot that I could send my builder. The text-to-speech narration it created was so annoying, though, that my builder would have thought I was a jackass.

![Temporary voice cloning interface built to test different text to speech models](https://static.lukew.com/cabin_vociecloning_site.png)

So I asked Intent to find the best voice cloning services and build me an interface to record my voice without visiting any sites or filling out forms. It recorded me, evaluated a few voice cloning models, and redid the narration in my voice with the best one. Further blast radius: AI model research, evaluation, and use.

Last but not least, I had Intent generate a video to share the process we went through: from link to Mac app, to code inspection, to video, to voice cloning. Now the blast hits video production and marketing. You get the idea.

This example reminded me that I, like many other people, am still not ambitious enough with AI. Years of software development trained us to lower our ambitions and ship small, because things take a long time and doing too much increases the odds we fail. Meanwhile, AI's blast radius keeps growing.