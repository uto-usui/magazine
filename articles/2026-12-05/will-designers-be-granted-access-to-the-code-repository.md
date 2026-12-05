---
title: "Will designers be granted access to the code repository?"
source: "https://elchdl.com/notes/essays/designers-in-the-repo/"
publishedDate: "2026-12-04"
category: "design"
feedName: "Sidebar"
---

![](https://elchdl.com/notes/essays/designers-in-the-repo/scene-1.png)

## An old tension

The tension between design and development is much older than AI. Designers and developers share one aim, an interface people use, but they don’t do the same job. Each side has its complaints about the other. Seen from development, we designers slow down shipping: we work in a bubble, far from where the interface is built, and leave developers a lot to interpret. Seen from design, developers are the ones who “don’t respect the design”. I lived it at the start of my career, and I still do whenever I work far from code. I also hear it around me, from designers who tell me the integrated version of their design isn’t “pixel-perfect”. Under these complaints sit two old wishes. Developers have always wanted designers who understand the environment they build in and the medium they build for. Designers have always wanted developers who carry our ideas into the code faithfully, with as little left to interpret as possible.

All of this comes to a head at the handoff, the moment we pass a picture of the interface to a developer who rebuilds it in code. What has changed lately is the clock around that moment. Joel Lewenstein is head of product design at Anthropic. In a team able to build a feature in 48 hours, Lewenstein says, asking for a week of exploration is “a huge ask”.[2](#note-anthropic) Karl Koch is a designer at DuckDuckGo. Koch turns the same point towards us designers: “Someone can value our contribution and still find working with us unnecessarily difficult.”[3](#note-koch-ship)

Koch’s sentence points at a pattern I know well. Most of the time, our place swings like a pendulum. We have to keep proving our value, and explaining why we’re at the table. That pattern leaves me with a question I’ll come back to at the end: do designers and developers really want this collaboration, or has complaining become a habit?

## Where the real thing is made

That old tension would be easier to leave alone if nothing had changed around it. A lot has, and that’s where the _now_ in my conviction comes from. The changes have made the distance between us designers and the real product larger, not smaller.

The first change is speed, and it hasn’t been the same for everyone. Ramp’s head of engineering, as relayed by Department of Product, puts the gains from AI at about a hundred times for engineering, ten for product and five for design. As a result, “the overall experience gets less coherent”.[4](#note-ramp) I wouldn’t defend second-hand numbers, but the direction matches what I see in my own work: the code moves faster than anything we designers, me included, produce about it.

[4](#user-content-fnref-ramp)

Department of Product, [This Week in AI](https://www.youtube.com/watch?v=TK_dAxMaABA), 29 October 2026, relaying Ramp’s head of engineering. Second-hand figures.

Interfaces can be built far faster today. To me, what’s at stake isn’t slowing down what we’re now capable of, but who shapes those interfaces as they’re generated, and brings usability and a user-centred approach into them. Progress won’t wait for us, and holding it back would mean missing it. Some steps will still call for slowing down, when going too fast brings the risks I come back to later.

The second change is in what each side produces. For developers, AI speeds up what ships: the code itself. For us designers, it mostly speeds up the static picture of the interface: mock-ups. That picture loses its value when iterations, and even new interfaces, can be generated close to the code and to what ships, without a laborious handoff. So the faster both sides go, the further our work stays from where the interface will live.

The labs’ own playbooks show where that leads. Anthropic, Google and OpenAI have each published a guide to building software with agents. Nielsen Norman Group read all three and found that they reduce UX to context that guides the agents. In Anthropic’s, UX owns no stage and no approval gate, and it’s the product owner who mocks up the interface.[5](#note-nng-factories) If we designers don’t take part in these new agentic workflows, interfaces risk getting made without us.

None of this distance is new. Agents only make it harder to ignore. Dozens of times in my career, Sketch and then Figma couldn’t show what a component does: each of its steps, how its layout behaves, what happens with real content and data, the edge cases, a layout that flips from left-to-right to right-to-left. We settled those questions at the developer’s desk, and they weren’t details. Christine Vallaure teaches Figma, design systems and AI workflows to designers. On a sample system she built, she counted that a Figma component expresses about 17% of what its React counterpart does.[6](#note-vallaure)

Pixel-perfect was already a fiction, because Figma and the browser don’t even draw the same way. Figma is a vector engine, and the browser lays out boxes. So strokes don’t sit in the same place, shadows and blurs don’t spread the same way, text doesn’t render quite the same, and Auto Layout only approximates Flexbox and Grid, the browser’s own layouts. Now that agents change the code every day, it can’t even be an aim. The designers I talked with at Thales said it in their own words: a component isn’t even finished in Figma before it already differs from the code, and two days after it’s published, it’s obsolete. A design tool can’t be the source of truth when the product is made of code.

So far, every change has widened the distance. But two others pull the other way, and they’re the half of my conviction that says the step is now possible. First, the agent’s interface is prose: a prompt, a spec and a review comment are all written in the same language, by designers and developers alike. Second, the agent takes on most of the tooling that kept many of us out of the repository: Git, the branches where each change is made apart, and the pipelines that test and deploy each change. It’s the idea of my last article, the agent as a proxy to almost anything, applied to the developers’ own tools.[7](#note-proxy) If the distance can shrink, the next question is what we would bring once we’re close.

## What a designer brings to the repository

I can start from my own case, because I’m already there. I’m a designer first. I lead a design system, the shared set of components and rules that a product’s interfaces are built from. I’m also a self-taught developer. Long before AI, I started implementing my own designs. It confronted my design-centric view with where the product would live, and showed me constraints I wouldn’t have anticipated. It also made me rethink how I worked in Figma.

On my own projects, I laid the foundations in Figma, then carried the work on directly in code. Figma soon became a graveyard: a few experiments came back now and then, but nothing was kept up to date. What I took from those years is that the useful work had moved into the code. The tool hadn’t followed, so it couldn’t really narrow the gap between design and development.

The question isn’t whether we designers can write code. It’s whether we get close enough to the real thing to judge it. Agents make the code easier to reach than ever. But reaching the code is one thing. Understanding enough of how it works to keep control of what the agent makes is another, and that’s what I’ve always meant by learning to code. Jon Sabutis is a designer who now prototypes in code on a product team. Sabutis puts it as an architect would: designers should understand code the way an architect understands stone, “what it can do, not how to cut it. AI now does the cutting.”[8](#note-sabutis)

Getting that close changes several things.

### What we learn

The first is what we learn. In code, we meet the semantics, the accessibility rules and the platform guidelines that a design tool lets us ignore. A design tool redraws buttons, checkboxes and menus without the standards the browser already defines for them. That’s why generating code from Figma never convinced me: its best-known case is a button that came out as a plain `<div>`, an element that means nothing to the browser or to assistive technology.[9](#note-roselli) In code, the standards stop being a reference and become the material itself. That’s a real asset for a product. Accessibility, above all, becomes tangible. We designers claim to be the closest to users, and in code we can experience it for ourselves, in an environment that brings these problems to the surface on its own.

### How we check

The second is how we check the work. A prototype in code lets us review our own work closer to production. We see it in all its states, not as the inert pixels of a mock-up. It also becomes a tangible reference that can really be compared with the final integration, because both are made of the same living material, or a close one. As Anthropic’s design team puts it, “You can’t bullshit in a prototype”.[2](#note-anthropic) Checking the work is something we already know how to do.

### What we hand over

The third is what we hand over. Instead of a picture and its annotations, the developer receives something that runs. It carries the interactions, animations and layout behaviour we used to spell out, on the rare occasions we did. What’s left for the spec is what a prototype can’t say: the UX decisions, the business rules, and the product’s intent, function and value. When the prototype starts from the system’s own components, the developer has less to guess and, in Vallaure’s words, “transcribes decisions instead of reverse-engineering a picture”.[10](#note-vallaure-prototyping) A prototype doesn’t carry everything, though. Real data, error handling, performance optimisation, cross-browser compatibility, platform constraints and more are still the developer’s to add. It’s worth saying so before anyone mistakes the prototype for the finished thing.

### What else changes

Handing over from inside the system brings one more thing, and as a design system lead, it’s the one I watch most: the system’s gaps show. TJ Pitre founded the design system agency Southleft and has since joined Figma. He says the most useful thing his agent told him was that his system had no pagination.[11](#note-pitre) Each time a design crosses into code, the system gets a second look. A picture drawn beside the system can’t do that: it draws whatever we ask.

The conversations change too. Andy Budd is a design leader who founded the agency Clearleft. Budd describes designers moving from “we should fix this” to “I fixed this”.[12](#note-budd) When we can show instead of persuade, the pendulum I described earlier may swing less, and excuses like “it can’t work like that” fade. Designers can more easily keep control of _what_ gets implemented, and developers stay responsible for _how_ it’s implemented.

## What’s being tried, and where it breaks

Those are the arguments for getting closer. So far, they come from my own case. Other teams are already testing the idea, in roughly four ways, each with its own limit. I put my own intuition through the same test after theirs.

### Shipping to production

The most direct way is to let designers ship to production. Linear,[13](#note-linear) Workable[14](#note-workable) and Ramp[15](#note-inspect) each do it in some form. At Anthropic, every designer pushes a pull request in their first week. But Anthropic makes the agent, so it’s the least transferable case.[2](#note-anthropic) The tension doesn’t disappear; it moves from the handoff to the pull request. Anton Zaides is an engineering manager. In the team Zaides manages, the first try produced a 10,000-line pull request from a designer, with mocked backend work, and Zaides asks who is on call for it.[16](#note-zaides) Pitre has seen the same pattern on many teams this autumn: an engineer inherits a designer’s pull request to fix, and ends up asking for the design file back.[17](#note-pitre-handoff) And the cost isn’t only the developers’. A designer who ships spends on production code the time that should go to deciding what to build.

[15](#user-content-fnref-inspect)

Karim Atiyeh, Ramp, [Inspect](https://ramp.com/blog/introducing-inspect), 27 October 2026.

### Code in the classic design tool

The opposite way brings the code into the classic design tool. Figma’s code layers clone a repository into the canvas, the infinite surface where a design tool lays out screens. From there, they push changes back to the repository.[18](#note-config) They leave me perplexed. They add one more layer to a tool that doesn’t speak the developers’ language. And as Vallaure notes, they don’t point at a codebase’s real components.[10](#note-vallaure-prototyping) More fundamentally, I don’t think the code should be carried into a classic design tool, or a repository updated from one. Those tools run on a different rendering model from the browser’s, and what they draw isn’t what ships.

### Prototyping inside the system

The third way, the closest to mine, is prototyping inside the real system. At Zalando, more than twenty designers have pushed pull requests from Capsule, a tool built on their design system and real product data.[19](#note-zalando) Pitre’s design branch is a lighter version: designers work with an agent on a branch that can’t reach production,[11](#note-pitre) and a pull request takes the result to an engineer.[20](#note-pitre-kids) Vallaure works on a branch too, and never merges it. For her, the branch is “a source of decisions, not of code”.[21](#note-vallaure-round-trip) At Mercury, prototypes are built in the product’s own code, on mock data, and live as draft pull requests that engineers build from.[22](#note-mercury) Youtrust’s Design Mirror Zone goes further: a one-to-one replica of the app, kept in sync with the repository, on a simulated backend.[23](#note-youtrust)

Behind the same words, the fidelity varies. Knak uses a branch of the production code, made safe by six weeks of developer work.[24](#note-knak) Intercom uses a playground of production components,[25](#note-fin) and Notion one of the system’s styles.[26](#note-notion) Microsoft’s Foundry has a sandbox away from the production codebase,[27](#note-coreai) and Will Newton, a designer at Ramp, uses an open kit, shadcn/ui.[28](#note-newton) The same limits come back. The first is access. At Zalando, many workshop participants dropped out over access requests and VPN issues. The second is drift, because an agent copies whatever the code holds most, old versions and one-offs included.[10](#note-vallaure-prototyping) The third is infrastructure nobody counts, down to a shared environment kept running by one engineer who has another job.[17](#note-pitre-handoff) In the end, the schedule pays for it.

### Half canvas, half code

The fourth way is a new kind of tool, half canvas, half code. I call them hybrid tools, to tell them apart from classic design tools like Figma or Penpot. New ones appear every month. I sort them by what they hold as the truth, and that gives three families.

In the first family, the code is the truth, and the canvas shows it running in the browser. Onlook draws its canvas on the running product, and the agent a designer connects to it edits the real files. It works with whatever the product’s local server runs, which Onlook’s own list limits to the React world, and only on a Mac for now.[29](#note-onlook) Dessn connects to a repository, renders its front end as it is, and simulates the backend behind it.[30](#note-dessn) It’s the closest to the most faithful prototype space I describe later. But what a designer does on these canvases, pointing at an element and asking the agent to change it, feels to me closer to editing content and styles in a CMS than to building a component.

In the second family, the canvas follows the web’s own model and exports code. Paper draws its canvas in HTML and CSS, so it renders the way the browser does, and agents can read and edit it.[31](#note-paper) Subframe and MagicPath let designers edit real React components on the canvas.[32](#note-subframe) MagicPath can also push its code to a repository and read it back.[33](#note-magicpath) Magic Patterns generates prototypes from a design system,[34](#note-magic-patterns) and Wonder says its format maps one to one to code.[35](#note-wonder) In this family, the code is something the tool produces. Someone still has to bring it into the product’s code and keep the two in step.

In the third family, design keeps a format of its own. It can sit in the repository, but it’s drawn on a vector canvas. Pencil stores its designs as text files in the repository, with a canvas inside the code editor and an agent that works in both directions.[36](#note-pencil) Elyx’s files can sit in Git too. Elyx reads React components and exports CSS and tokens, without writing the product’s code.[37](#note-elyx) Elyx says it “makes product design the new source of truth”. That’s the direction I don’t believe in, as with Figma to code. A component comes out of a design tool’s interface, and the code then has to follow it.

All of these tools are young. Almost all of them are built around React. And a canvas tied to one stack covers only one corner of a range like the one we can find at Thales.

### The limit under all four

One limit runs under all four, and it’s the one that weighs most for me. Nearly every case is either one person’s experiment, like Pitre’s or Vallaure’s, or one team on one main product, like Ramp, Zalando, Mercury, Youtrust, Knak or Notion. Even Anthropic’s products form one suite, built by one company on a narrow, deliberately lean set of stacks. The widest case I’ve read is Microsoft’s CoreAI, where one design system now serves a family of portals, through a Figma library for designers and a server that agents query. Yet they’re all web portals, built on components forked from Fluent, Microsoft’s design system.[27](#note-coreai) The products our design system serves at Thales run on far more platforms: web, desktop, mobile and embedded. Within each platform, the stack can change from one product to the next. For us in the system’s core team, the question is how to make this work at scale, across projects and teams that don’t look alike, with the agentic tools we’re allowed and have access to. Mercury names the constraint: “The ceiling now is how much context your agents have.”[22](#note-mercury) And all of this is very new. Each of these spaces and tools is described by the team that built it. What reads as a mirror of the real code may be a replica that isn’t faithful, built on another stack, or one that drifts once people use it.

## The risks it brings

The designers who name these risks best are the ones who have already taken the step. They don’t keep AI at a distance. They know it’s here, imposing itself on all of us, and they’re looking for ways to tame it. Some of what they ran into came up in the four ways above: code that ignores the system, more for developers to review, designers pulled into playing engineer. Xiang ‘Anthony’ Chen is a researcher in human-computer interaction at UCLA. Chen covers most of these risks in a talk built as a series of myths, offered as provocations rather than verdicts.[38](#note-chen) Read as risks, each myth will need its own answer:

[38](#user-content-fnref-chen)

Xiang ‘Anthony’ Chen, [HCII Seminar](https://scs.hosted.panopto.com/Panopto/Pages/Viewer.aspx?id=f2425176-da00-46e6-83ec-b4ef00e8a5b0), Human-Computer Interaction Institute, Carnegie Mellon University, 6 November 2026, video.

-   _The false finish._ “Looks Finished = Is Finished”: a polished interface hides assumptions nobody has checked, and generated designs remain hypotheses. It calls for a spec that says what is decided and what isn’t.
-   _The system ignored._ Generated front ends get messy, with no consistent design system. It calls for a list of what the system sanctions, which the agent checks before it writes.
-   _Security._ Chen cites Veracode’s 2025 report, which found flaws in 45% of its tests of AI-generated code, with newer and larger models doing no better.[39](#note-veracode) A year is long in this field, but the summary of the 2026 report says the rate hasn’t decreased. It calls for tools chosen by each project’s level of sensitivity, and for nothing to reach production without a developer reintegrating it.
-   _Review._ Integration and review land on developers, who already have the most to review. It calls for handing them something to reintegrate, not more code to check.
-   _The agent’s own behaviour._ Someone has to decide when the agent asks, when it decides alone and when it refuses. It calls for rules and skills written for it.
-   _Playing engineer._ Chen doesn’t name this one, but designers interviewed by Ron Goldin, a design leader, do: time spent wrangling production code is time taken from finding what’s worth building.[40](#note-goldin) It calls for the prototype space I argued for at the start, which stops before production, where code is a material to think with, not a deliverable.

Yet Chen doesn’t conclude that designers should stay away. Chen argues that vibe coding is the new sketching: a way to explore behaviour and flows before deciding what to build. That’s how I read these risks too. They’re situations to adapt to, with new processes, skills, guardrails and tools, not reasons to keep agents out of our work. Agents are here to stay. Protecting what design brings means making developers’ tools our own, to be closer to what reaches the people who use the product. If we designers don’t help shape how agents are used, others will do it for us, or no one will. Either way, the answers to these risks won’t take what our work brings into account. And the work will go on without us. It already does when we can’t answer developers’ questions fast enough, or at all. It also does when other stakeholders go around design, to push their own ideas or to get something real to test or ship sooner. My own intuition owes these risks an answer too, and that’s the test it goes through next.

## My intuition, put to the test

My intuition has two parts, the prototype space and the contracts.

### The prototype space

The first part is a prototype space. In an ideal world, without constraints, it would sit as close as possible to dev, the environment where developers integrate their changes. It would be shared with developers, fed from dev in one direction only, and separate from production. Guardrails would keep agents driven by designers from breaking the architecture or adding dependencies on the fly. It’s an intuition, not an experiment. What I’ve actually lived is coding with an agent in a branch of a project and opening a pull request, as Pitre does. And what we plan first at Thales is lighter, and less faithful to each product, as I’ll explain at the end. For a long time, I pictured this space as a mirror repository of dev. Today I’m less sure. A branch and a mirror repository each have their strengths, and I weigh them further on. Whatever its form, the space doesn’t escape drift: being close to dev isn’t a guardrail on its own.

### The contracts

The second part is the contracts, the idea I’ve carried longest. More than two years ago, I started from a simple idea: describe a component in such detail that it can be reproduced faithfully in any technology, by hand or by generation. The spec we’re building at Thales belongs to no technology and no tool, but it isn’t neutral about what it has to get right. It starts with everything the code needs to work. Its reference is the web model, the most complete we have, and it adds the rules each other platform needs. Design tools get the closest rendering they can manage, because an imperfect component in Figma costs far less than one in production. That’s what I mean by the code as the source of truth. The format owes a lot to Nathan Curtis’s component specs as data,[41](#note-curtis) except that his start from Figma and ours from what the code needs. Writing contracts changed our strategy. Heavy in-house libraries are too much for a small core team, so we provide themes for the strongest open-source libraries, a reference implementation in plain code, and the contracts.

In many teams, the code is the source of truth by default. With ten engineers for one designer, Pitre notes, it “gets defaulted into”.[42](#note-pitre-pingpong) Vallaure adds that this holds with one codebase, perhaps two, and falls apart at three, when web, iOS and Android each hold part of the truth.[6](#note-vallaure) At Thales, the range is wider still. It includes desktop and embedded too, across hundreds of projects that can each have a stack of their own. Our answer is to write down what the code needs, measured against the web, in enough detail to carry over to the other platforms.

The closest experiment I know points the same way. Southleft’s DS Contracts converts a design system both ways between React and Figma through a JSON contract, and refuses rather than guesses when it meets something it doesn’t support. Its first numbers are low: on IBM’s Carbon, the first button it wrote into Figma passed 40 of its 84 variants.[43](#note-pitre-button) Nothing of ours is proven yet either. Southleft’s other test is encouraging. On a set of screens, an agent left to itself scored 69 out of 100, and the same model held to the contract catalogue scored 100, reporting the gaps it met instead of faking its way around them.[44](#note-pitre-less-ai) That’s the guardrail my prototype space needs, and here it is measured.

At first, Vallaure’s reading of that work looked like the strongest objection to mine. I say the code is the source of truth. For her, neither the code nor Figma should be: the truth is the contract, and Figma and the code are both “printouts of the same recipe”.[45](#note-vallaure-contracts) Our spec crowns no tool either, so we’re closer than the words suggest. We part on what the recipe has to be faithful to. Southleft treats the design tool as a target of the same rank as the code, and can turn a Figma library into React through the contract.[46](#note-southleft-repo) We don’t go from Figma to the spec, and when the two can’t be equally faithful, the code wins, because it’s what people use. What I haven’t tested is the cost: the spec has to keep pace with the code and the platforms, and that work falls on my team.

## Weighing the options

Those attempts don’t add up to one answer. They leave two questions: how close we designers get to the code, and what kind of space we work in once we’re there.

### The levels of proximity

Taken together, the attempts turn access from a yes or a no into a gradient of proximity, and someone pays a price at each level. What sets the levels apart is what we designers hand back: nothing, comments, something alive, or code that ships. A designer can sit at several levels at once, and each organisation chooses how far it goes.

Level

What we hand back

What the designer does

What it needs

What it gives

Explore

Nothing: we look, we don’t change

Asks the agent about the real code (the states a component handles, which props exist), or clones and runs the project to interact with the living product: inspecting it, resizing it, going through its flows. They can also export screens of the running product into a design tool, as a snapshot of the real thing to design from. The agent works as in a plan mode, reading and explaining, never editing

Read access and an agent; to run the project, a setup that works locally, which not every project allows

Designs from the real material, not from a guess in Figma or an interrupted developer

Review

Comments, on the pull request

Reviews what developers build, live, in every state, while it’s still a pull request, against what we handed over

A review step in the developers’ workflow, and a preview per pull request where the stack and constraints allow one

QA on the living thing, early enough to act on, not on a mock-up or over a developer’s shoulder at their desk

Prototype

Something alive, and its spec

Builds and tests in a prototype space, one feature or fix at a time, never merged into production. The space ranges from a playground on the system’s own components, outside any specific product’s stack, to a space set up in the product’s own code

A prototype space, the list of what the system sanctions, an agent

Less to guess for the developer, who reintegrates rather than reverse-engineers

Ship

Code that goes to production

Works in the product’s main repository, on a branch rather than in a prototype space, and opens pull requests that go to production

Write access, review, someone on call

The far end, where Anthropic sits, and where a designer risks playing engineer

The first two levels are older than AI. Where design and engineering already work closely, designers read the code or run the project, and every pull request has a review step. That isn’t the case everywhere, probably not even in most places, and both levels improve the collaboration on their own, with or without agents. What agents change is how easy exploring is. An agent answers questions about the code in plain language, and helps run the project. That’s where Koch’s reading of code fits: following a behaviour through the code to judge what the AI chose.[47](#note-koch-read) Exploring asks little of developers, which is why I’d start there.

Review is the level where agents change the least, and what matters most there is timing. A change first waits in a pull request, before it’s merged into dev. That’s when a designer’s comments help most. Once the change has reached staging, where a release is checked before it goes out, a late fix too often becomes a fix for later. Our comments often come late because many of us don’t know this workflow: a pull request gets merged before the designer even knows it existed. So review has to be a step in the developers’ workflow, with a preview of each change where the project allows one. Where it doesn’t, the review can happen on a shared environment or with the developer, but still before staging.

Prototyping, the third level, is the one I think most organisations can reach. It isn’t new either: teams with design engineers, designers who write code, handed over prototypes in code long before agents. What agents change is who can reach this level. A prototype in code now costs little, so many more designers can get there, though not without some training. Shipping is another matter. It takes a developer’s advanced skills, which a design engineer partly has and most designers don’t, and someone to answer for the code once it runs. That’s why the fourth level stays a no-go zone for many teams.

I draw the line through prototyping, because it’s the last level where a designer stays a designer and shapes what gets built. Review alone would make us what Romina Kavcic, who writes The Design System Guide, refuses to become: an administrator who checks what others decided.[48](#note-kavcic) Review still matters, and it works best when developers have received something from us to check the product against: a mock-up or, better, a prototype. Prototyping comes with a learning curve, but I think it’s worth starting on now, because it’s how we keep a place in what ships in the end.

[48](#user-content-fnref-kavcic)

Romina Kavcic, [Craft first, AI second](https://learn.thedesignsystem.guide/p/craft-first-ai-second), The Design System Guide, 23 November 2026. She doesn’t want to become a “design administrator” who only reviews tickets and pull requests.

### Where a prototype space sits

The second question is what the prototype space should be. The teams I’ve read about use three forms, from the least faithful to the most.

The lightest is a playground, built on the design system’s own components. Intercom and Notion use one, and Newton builds his on an open kit. A playground sits outside any specific product’s stack. Its base can look like a product’s stack, but it isn’t the real project’s full stack. The design system’s core team can carry it alone, but it follows no product. We’ll start with a playground of our own at Thales.

For more fidelity, the space has to sit in each project, as close as possible to dev. Sitting close to dev rather than prod is a deliberate choice: prod is already behind, and dev is where the next version is being made. Nothing in the space moves on to staging or prod. A prototype that deserves to ship goes back through a developer and the usual review, so the pipeline stays as it is. That space can take two forms, and today I can’t say which one I lean towards.

A design branch in the product’s repository is the most faithful form: the real code, the real stack, the whole product. Staying in step with dev takes a merge, a move developers already know. The way back is a draft pull request, with changes developers can read in their context. Pitre and Mercury work this way. But a branch needs access to the product’s repository, usually all of it, and that access isn’t always granted. The agent also sees every old pattern and one-off the product still carries. And a branch looks like a real change. The temptation to merge it is never far, and a branch that lives for weeks drifts away from dev.

A mirror repository is set up from the product and synced from dev in one direction. It draws a clearer line: nothing in it can reach production by mistake. It can sit where designers are allowed to go, without the product’s secrets or backend. It can be trimmed to the front end and to what the system sanctions, so the agent sees less noise. It also gives design’s own tools a place of their own, such as the skills, the guardrails, or an export to a canvas. But someone has to build and own the sync from dev, and when the sync breaks, the space drifts. Youtrust describes such a sync, but nobody I’ve read has yet shown one that holds over time. A trimmed copy is also less faithful, and the way back is less direct. A prototype has to be carried over into the product’s repository, by a developer or an agent, which is a different kind of logistics from a merge.

So the choice doesn’t play out in the project alone. It plays out at several levels at once: organisational, operational and technical. Can designers get access to the product’s repository? Is its code clean, or full of old patterns? Who would own a sync? Do developers want design branches in their repository? What does security allow? Each answer touches collaboration, security and more. That makes the two forms that sit close to a project’s code, the branch and the mirror repository, hard to put in place. At first, it gives the playground the advantage.

### The price

Then comes the price, and it doesn’t fall where the benefit does. Whatever its form, building the space is engineering work, and so are the list of what the system sanctions and the connection the agent uses to read it. Designers never see that work, and developers have to do it. A branch costs them access and attention, and a mirror repository costs them a sync to keep alive. That’s where the strongest case against the idea lives: a team already short of time is asked to build and maintain one more environment. Zaides’s question, who is on call, has an answer here, since nothing reaches production. But the hours move from fixing designers’ pull requests to keeping the space alive, and leaders pay in the time it takes for habits to change. So the space is only worth it if it costs developers less than the picture it replaces: less reverse-engineering, fewer questions at their desk, fewer rebuilds under pressure. The playground shifts that price onto the core team, which is why we’ll start there at Thales, as I explain at the end.

If it holds, what reaches developers changes nature. We don’t have to hand developers code to review. We can hand them something alive, and say what it means.

## Where the canvas lives

The prototype space holds the code side of our work, but not all of it. As building moves to the code, I think the canvas becomes less the place where we build and more the place where we present, document and work together. It becomes a snapshot of the real thing at a given moment, not a picture of something that never quite existed. Sabutis already works that way: the prototype in code is what gets reviewed, and the design file is regenerated from it after each pass. I still find a canvas the better place to see flows laid out flat, and to give each other targeted feedback.

The argument most often made for the canvas is comparison. Vallaure prototypes in code and still wants a canvas. To argue for it, she leans on a Stanford study from before AI. Designers who made several versions in parallel did better than those who improved one version at a time.[49](#note-dow) A prompt box works like the second group: one screen, then a better version of it.

I keep the finding, but not the conclusion Vallaure draws from it about the tool. Comparing is what a canvas is for, but it doesn’t have to be a classic design tool’s canvas. An infinite canvas is itself an interface, made of code like any other. It could live next to the code and lay real versions of a screen side by side. Claude Design already points that way: it builds with a repository’s own components, offers several directions on its canvas, and now works inside Claude Code.[50](#note-claude-design) Once designers can compare real versions there, going back to a classic design tool for that will feel like a chore. Working on the canvas by hand will also seem less and less useful where a design system is already in place, because describing an idea in plain language now costs less than drawing it. The exceptions are a project that starts with no system at all, or one where a brand’s own look is still being found. That’s where Kavcic puts craft first, before any agent, because an agent’s ideas, recoloured, leave “a brand with no personality”.[51](#note-kavcic-craft)

[51](#user-content-fnref-kavcic-craft)

Romina Kavcic, [Craft first, AI second](https://learn.thedesignsystem.guide/p/craft-first-ai-second), 23 November 2026. Sketch and decide the look first, then let the agent build; ideas taken from the agent and recoloured leave a brand without a personality of its own.

Comparing may not even be the canvas’s main use. Its main use is to bring together the different people on a project: product owners, leaders, designers, developers and sometimes users. On the canvas, they look at the same thing, add context through annotations, discuss it and make decisions. That shared space is still the classic design tool’s great strength, and it’s what keeps the tool in the picture for now. The question is where that space will live tomorrow, if we no longer build in the design tool.

For a while, I can see prototyped screens being exported to it for discussion, then going back to the prototype space. Pitre makes the same point from the code side: a live prototype is good to build with and poor to review.[52](#note-pitre-feedback) Some designers will also find it easier to inspect a spacing or a hierarchy in a classic design tool than in the browser’s inspector, so an export from the prototype is worth planning for.

So the question isn’t whether the canvas survives, but where it lives and what it’s for. Now that it’s less where we build, I see it as the place to document the work and to see it as it stands at a given moment. That’s for another article.

## Taking the step

All of this leaves me with a direction, not a plan. There’s a long way between the idea of a prototype space that fully plays its role without adding friction, and a designer actually working in one at Thales. Prototyping with agents is very new for us in the core team, and newer still for designers and developers further from the system. So what follows is what we’re going to try, in order, and what would tell me it works.

Every step below, the playground included, rests on one condition that comes before all the others: a real and AI-operable design system in place, shared by both roles as a contract, with the code as its reference. That means design tokens, component specs with their documentation, API and guidelines, and the business rules and choices around them. Aaron Sagray is a design leader who writes about AI-native design. As Sagray puts it, inconsistent AI output “is a harness problem”, and for a design organisation, the design system is the most important part of that harness.[53](#note-sagray) The harness is everything the agent is given to work with. By AI-operable, I mean a system that provides that harness, the same for every designer. It includes the list of what the system sanctions, generated from the code or the contracts, along with the rules, the skills and the checks the agent runs. Pitre adds one before anyone reviews: asking the agent where it deviated from the system, and what it’s least confident about.[11](#note-pitre) Without such a system, an agent has nothing to pick from but what it sees most often,[54](#note-kavcic-shadcn) and a prototype space is only as faithful as the system it starts from.

[54](#user-content-fnref-kavcic-shadcn)

Romina Kavcic, [Craft first, AI second](https://learn.thedesignsystem.guide/p/craft-first-ai-second), 23 November 2026. A designer told her custom components no longer made sense, since agents favour shadcn, a widely used open-source component library.

### First, exploring

The first step isn’t a space at all. It’s showing designers how to take up the agentic tools developers already use. We start with the first level, exploring: asking an agent about the real code, and experiencing the real coded product, without changing anything. Even at that level, before anyone builds anything, designers will need a lot of support and teaching. It’s work we can’t skip, given how fast our jobs are changing.

### Second, a playground

The second step is ours, in the core team, and it’s lighter than a space in each project. It’s a playground for our design system, in code, delivered as a template repository that a designer downloads and sets up with their agent. There, they prototype with our library in plain code, the reference implementation, outside any specific project’s stack. It might include an infinite canvas, or an export to design tools, so screens and flows can be laid out flat for the whole team. It isn’t meant to produce pull requests into a product’s code. That would walk straight into the review risk, and turn designers into engineers on the side. It’s meant to speed up designers’ work, and to give them a place that frees them from a view too shaped by classic design tools.

The playground is the quick win. We, the core team, keep it up to date with the library and the contracts, so projects have no sync to build or wait for. A developer receives a working prototype built on our reference implementation, not on their own stack. They still have to carry it into their code, with the spec to say what was decided. It’s less fluid than a space inside the project, but still well ahead of a Figma mock-up. And it’s a first step towards a space closer to each project’s environment.

In the core team, we need to build interfaces with the playground ourselves first, so we can write the rules, skills and guardrails the agent needs. They keep it from drifting, or from quietly making decisions that go against the practices we want. We could hardly define them without that experience. That’s where Chen’s questions about an agent’s behaviour become ours. Alongside the playground, we’ll test our contracts by generating from them in several stacks and design tools.

### Third, a space per project

The third step, if the first two hold, is the one I find most interesting as a design system lead. It means offering projects a system that sets up a prototype space in their own environment, instead of asking each project to build its own. It would give back the fidelity the playground gives up. That’s also where scale comes in: each project would set the space up in its own technology, with the tools it’s allowed. The choice between a branch and a mirror repository comes back here, and the project can’t make it alone. It has to be settled at the organisational, operational and technical levels, with consequences for collaboration and security. That’s why this step comes last.

### What would tell me it works

What would tell me it works isn’t a demo. It would be an agent that measurably picks from the system instead of inventing, as in Southleft’s test. It would be a prototype that a developer reintegrates without reverse-engineering it, and designers who ask the agent before they interrupt a developer. Each step asks something of each side. Of us designers, it asks the step itself. Of developers, access to their code, a place for us in their workflow, and time to reintegrate what we hand over, with their pipeline unchanged. Of leaders, room to try, and the infrastructure counted as work.

### Two jobs, one aim

Which brings me back to the question I left open earlier: do designers and developers really want this collaboration? I think it will remain a collaboration between two different jobs with one aim, an interface people use. The designer’s job and the front-end developer’s are getting closer, and some already ask whether they’ll collapse into one. With AI, the easy bet is on which of the two jobs will replace the other, and I don’t think it’s the right bet. Each side’s expertise moves, and AI can cover part of it, but the two don’t merge. A developer and a designer don’t ask an agent the same questions, and they don’t look at what it makes with the same intentions. Each keeps its own eye and its own sensitivity for what makes a digital experience work. Those different interests and ways of thinking make us approach problems differently, and that’s what makes us complementary. Used between us, the agent is a go-between more than a replacement. It translates each side’s work for the other, and in doing so, it shows what neither side can hand over. The prototype space is where the two old wishes can meet: designers who consider the medium more closely, developers who receive something alive with little left to interpret.

Meeting where the gap is narrower won’t remove every problem, and it will surely create new ones. But it moves in the right direction: it brings us designers closer to the living material that ends up in people’s hands.

The rules have changed. We have no choice but to leave our comfort zone for an environment that has frightened many of us. I see it as an opportunity, and I say so from inside the change, not from a distance: it amplifies the core of the job, which is solving problems. The craft of Figma was never the heart of the job. It often pulled us away from the work that brings value to the person who uses the product, and tomorrow to the agent that uses it too. The craft of production code won’t become the heart of the job either. To me, the craft is in the decisions about structure, form and content, all resting on a user-centred approach, and in saying them precisely enough for an agent to act on. Those decisions stay ours, before the agent and after it. There’s something exhilarating about going further on things that once looked insurmountable. It’s unsettling at first, because it questions the value I bring. Then that feeling fades as I take on harder problems. I get more time for the structure, the form and the content, less time building each block by hand, and the pleasure of inspecting what the agent made, to understand it. I keep control, and I often learn something along the way.

I started from a colleague asking, out of survival, how to get closer to the source of truth. I wrote this for them, and for the designers who ask the same thing without saying it out loud. My answer isn’t a tool or a workflow. It’s a place to stand, and a step to take towards it.

We don’t need the keys to the repository. We need a seat close enough to the source of truth to stop designing a picture of it.

Some questions I haven’t settled. Does the prototype space work best as a branch or as a mirror repository, and how can it stay in step with dev without drifting itself? Can a spec held to the code’s standard keep pace without becoming one more copy to chase? And where will the canvas live, and what will it be for?

Sources· 54

1.  Devographics, [State of AI 2026](https://2026.stateofai.dev/en-US/), a survey of 7,258 web developers, results released 12 May 2026. An open survey; its authors warn that a survey about AI draws those who already use it.
    
    Run from 8 April to 8 May 2026, with commentary by Sacha Greif; the figures are on the [usage page](https://2026.stateofai.dev/en-US/usage/#ai_generated_code_balance) (“What proportion of the code you produce is AI-generated?”; median 63%). [↩](#user-content-fnref-stateofai)
    
2.  Designer Fund, [When code is no longer the constraint: inside Anthropic’s design team](https://designerfund.substack.com/p/ai-design-anthropic), 6 October 2026, and its [video](https://www.youtube.com/watch?v=5E8n3CItlHM). [↩](#user-content-fnref-anthropic) [↩2](#user-content-fnref-anthropic-2) [↩3](#user-content-fnref-anthropic-3)
    
3.  Karl Koch, [Design should make it easier to ship](https://karlkoch.me/writing/design-should-make-it-easier-to-ship), 12 November 2026. [↩](#user-content-fnref-koch-ship)
    
4.  Department of Product, [This Week in AI](https://www.youtube.com/watch?v=TK_dAxMaABA), 29 October 2026, relaying Ramp’s head of engineering. Second-hand figures. [↩](#user-content-fnref-ramp)
    
5.  Tanner Kohler, Nielsen Norman Group, [The Role of UX in Agentic Software Factories](https://www.nngroup.com/articles/ux-agentic-software-factories/), 30 October 2026.
    
    “UX does not own a stage or approval gate in Anthropic’s playbook.” It adds that “avoiding AI is not the answer”. [↩](#user-content-fnref-nng-factories)
    
6.  Christine Vallaure, [Building an AI-ready design system library: Code → Figma with MCP](https://christinevallaure.substack.com/p/building-an-ai-ready-design-system), 27 October 2026. The 17% is her own informal count.
    
    The first of three parts. The count is on a sample system she built for teaching. [↩](#user-content-fnref-vallaure) [↩2](#user-content-fnref-vallaure-2)
    
7.  [Agents, a proxy to almost anything?](https://elchdl.com/notes/articles/proxy-to-almost-anything/), 7 November 2026. [↩](#user-content-fnref-proxy)
    
8.  Jon Sabutis, [Design in the material you ship](https://uxdesign.cc/design-in-the-material-you-ship-7adf198388ee), UX Collective, 18 October 2026.
    
    What he does is taken from the article; it gives no role or employer. [↩](#user-content-fnref-sabutis)
    
9.  Adrian Roselli, [Do Not Publish Your Designs on the Web with Figma Sites…](https://adrianroselli.com/2025/05/do-not-publish-your-designs-on-the-web-with-figma-sites.html), 7 May 2025, updated 10 June 2026.
    
    About Figma Sites, launched at Config 2025 to publish designs straight to the web. It quotes Figma’s help page (“Some tags—like button—are not yet available in Figma Sites”) and Figma’s update of 21 May 2025 (“We now use more semantic tags, such as `<button>` and `<a>`, for interactive elements”), and collects the reactions, among them Heydon Pickering’s parody video _Webbed Sites_. [↩](#user-content-fnref-roselli)
    
10.  Christine Vallaure, [AI prototyping inside your design system](https://christinevallaure.substack.com/p/ai-prototyping-inside-your-design), 3 November 2026, the second part. [↩](#user-content-fnref-vallaure-prototyping) [↩2](#user-content-fnref-vallaure-prototyping-2) [↩3](#user-content-fnref-vallaure-prototyping-3)
     
11.  TJ Pitre, [Life after the prototype](https://southleft.substack.com/p/life-after-the-prototype), Slot Machine, 22 June 2026. For paying subscribers only.
     
     Figma’s MCP server is in the workflow. He handed Southleft to a new CEO when he joined Figma in June 2026 ([Better, together](https://southleft.com/insights/business/better-together-southleft-x-baseline-and-a-new-ceo), 10 June 2026). [↩](#user-content-fnref-pitre) [↩2](#user-content-fnref-pitre-2) [↩3](#user-content-fnref-pitre-3)
     
12.  Andy Budd, [The bull and bear case for digital design](https://www.smashingmagazine.com/2026/07/bull-and-bear-case-digital-design-age-ai), Smashing Magazine, 29 July 2026. [↩](#user-content-fnref-budd)
     
13.  Yann-Edern Gillet, [The Rosetta Stone of Design Engineering](https://yannglt.com/writing/the-rosetta-stone-of-design-engineering), 20 November 2025. [↩](#user-content-fnref-linear)
     
14.  Margarita Skiada, [The prototype was a beautiful lie](https://medium.com/workable-design/the-prototype-was-a-beautiful-lie-f78a206e0887), 3 August 2026. [↩](#user-content-fnref-workable)
     
15.  Karim Atiyeh, Ramp, [Inspect](https://ramp.com/blog/introducing-inspect), 27 October 2026. [↩](#user-content-fnref-inspect)
     
16.  Anton Zaides, [When non-devs open PRs](https://www.manager.dev/newsletter/when-non-devs-open-prs), 25 August 2026. [↩](#user-content-fnref-zaides)
     
17.  TJ Pitre, [Design engineering has a handoff problem](https://southleft.substack.com/p/design-engineering-has-a-handoff), Slot Machine, 14 November 2026. [↩](#user-content-fnref-pitre-handoff) [↩2](#user-content-fnref-pitre-handoff-2)
     
18.  Dylan Field, Figma, [Config 2026 recap](https://www.figma.com/blog/config-2026-recap/), 24 June 2026. [↩](#user-content-fnref-config)
     
19.  Into Design Systems, [How Zalando built its own AI prototyping tool](https://intodesignsystems.substack.com/p/how-zalando-built-its-own-ai-prototyping), 9 November 2026, notes on a talk by Dana Baddad and Gonzalo Vásquez Correa. [↩](#user-content-fnref-zalando)
     
20.  TJ Pitre, [Designers, you’re not at the kids’ table anymore](https://southleft.com/insights/design-systems/designers-youre-not-at-the-kids-table-anymore), Southleft, 30 March 2026. [↩](#user-content-fnref-pitre-kids)
     
21.  Christine Vallaure, [In-System Design: from code to Figma and back](https://christinevallaure.substack.com/p/in-system-design-from-code-prototype), 10 November 2026, the third part. [↩](#user-content-fnref-vallaure-round-trip)
     
22.  Lauren LoPrete, Mercury, [The internal tool that helped one designer build Agent Controls in three weeks](https://x.com/laurenloprete/status/2122746422680506761), 17 November 2026. [↩](#user-content-fnref-mercury) [↩2](#user-content-fnref-mercury-2)
     
23.  Anh-Minh Vu, Youtrust, [Design Mirror Zone](https://www.linkedin.com/posts/anh-minhvu_productdesign-productops-ai-ugcPost-7528361431461752833-lP1V/), LinkedIn, 17 November 2026, in French. [↩](#user-content-fnref-youtrust)
     
24.  Jack Steele, Knak, [How Knak’s Designers Prototype Directly in the Codebase](https://knak.com/blog/claude-code-streamlining-at-knak/), 7 May 2026. Written by its director of engineering. [↩](#user-content-fnref-knak)
     
25.  John Moriarty, [How we design when the code writes itself](https://ideas.fin.ai/p/how-we-design-when-the-code-writes), Fin Ideas (Intercom), 20 March 2026. [↩](#user-content-fnref-fin)
     
26.  Claire Vo, How I AI, [How Notion designers ship live prototypes in minutes](https://www.youtube.com/watch?v=s4HGbIhUgVo), with Brian Lovin, a designer at Notion, 23 February 2026, video.
     
     Taken from the episode’s description and its [written walkthrough](https://www.chatprd.ai/how-i-ai/how-notion-designs-with-ai-brian-lovins-prototype-playground-and-claude-code-workflows); the video’s captions couldn’t be loaded. [↩](#user-content-fnref-notion)
     
27.  Jenny Lanier Wolski, [Designing product simplicity for the AI era](https://commandline.microsoft.com/design-product-simplicity-seamless-ux-ui-agentic-ai-azure-developer-services-foundry/), Microsoft, 31 August 2026.
     
     By a design manager in CoreAI; Mini Foundry is “a prototyping sandbox” built by its UX engineers “while avoiding the complexities of Foundry’s production codebase”, and its server for agents was “currently experimental”. [↩](#user-content-fnref-coreai) [↩2](#user-content-fnref-coreai-2)
     
28.  Will Newton, [Designers: you need a prototype playground. Here’s the prompt…](https://x.com/willdjthrill/status/2123088045155242111), 18 November 2026. He has set one up personally, at Amplitude and at Ramp. [↩](#user-content-fnref-newton)
     
29.  Onlook, [website](https://www.onlook.com/), [documentation](https://docs.onlook.com/) and [repository](https://github.com/onlook-dev/onlook). “Onlook is early”, in its own words.
     
     Open source (Apache 2.0). [↩](#user-content-fnref-onlook)
     
30.  Dessn, [landing page](https://www.dessn.com/). Described by its makers only. [↩](#user-content-fnref-dessn)
     
31.  Paper, [website](https://paper.design/) and [MCP documentation](https://paper.design/docs/mcp). [↩](#user-content-fnref-paper)
     
32.  Subframe, [documentation](https://docs.subframe.com/introduction). [↩](#user-content-fnref-subframe)
     
33.  AlternativeTo, [MagicPath 2.0 debuts a multiplayer AI canvas](https://alternativeto.net/news/2026/5/magicpath-2-0-debuts-multiplayer-ai-canvas-and-rebuilt-agent-system/), May 2026. [↩](#user-content-fnref-magicpath)
     
34.  Magic Patterns, [documentation](https://magicpatterns.com/docs). [↩](#user-content-fnref-magic-patterns)
     
35.  Wonder, [landing page](https://wonder.design/). Described by its makers only. [↩](#user-content-fnref-wonder)
     
36.  Pencil, [documentation of its .pen files](https://docs.pencil.dev/core-concepts/pen-files), and Thoughtworks, [Technology Radar](https://www.thoughtworks.com/en-es/radar/tools/pencil). [↩](#user-content-fnref-pencil)
     
37.  Elyx, [landing page](https://elyx.design/), [documentation](https://publish.obsidian.md/elyx/Elyx+Docs) and [roadmap](https://publish.obsidian.md/elyx/Roadmap). In private beta. [↩](#user-content-fnref-elyx)
     
38.  Xiang ‘Anthony’ Chen, [HCII Seminar](https://scs.hosted.panopto.com/Panopto/Pages/Viewer.aspx?id=f2425176-da00-46e6-83ec-b4ef00e8a5b0), Human-Computer Interaction Institute, Carnegie Mellon University, 6 November 2026, video.
     
     Quoted from its slides. [↩](#user-content-fnref-chen)
     
39.  Natalie Tischler, Veracode, [AI-Generated Code: A Double-Edged Sword for Developers](https://www.veracode.com/blog/ai-generated-code-security-risks/), 9 September 2025, and the [2026 report’s page](https://www.veracode.com/resources/analyst-reports/2026-genai-code-security-report/).
     
     The article is on the [2025 GenAI Code Security Report](https://www.veracode.com/resources/analyst-reports/2025-genai-code-security-report/) (over 100 models, 80 tasks, four languages). The 2026 report’s full figures sit behind a download. [↩](#user-content-fnref-veracode)
     
40.  Ron Goldin, [9 designers open up about AI-assisted coding](https://rongoldin.substack.com/p/9-designers-open-up-about-ai-assisted), Formative, 20 July 2026.
     
     Designers from big tech to early startups, on pushing code to customer-facing products; some “worry it drags design toward operational execution”. [↩](#user-content-fnref-goldin)
     
41.  Nathan Curtis, [Component contracts and schemas](https://nathanacurtis.substack.com/p/component-contracts-and-schemas), 28 July 2026.
     
     Specs delivered “from Figma with a single, repeatable command”, then “an agentic pass to compose the behaviors and accessibility Figma can’t”; he also argues that “grounding contracts in Figma-only types is wrong”. [↩](#user-content-fnref-curtis)
     
42.  TJ Pitre, [The source of truth is a ping-pong ball](https://southleft.substack.com/p/the-source-of-truth-is-a-ping-pong), Slot Machine, 24 September 2026. [↩](#user-content-fnref-pitre-pingpong)
     
43.  TJ Pitre, [Why a button takes a month](https://southleft.substack.com/p/why-a-button-takes-a-month), Slot Machine, 12 November 2026. [↩](#user-content-fnref-pitre-button)
     
44.  TJ Pitre, [Use AI to need less AI](https://southleft.substack.com/p/use-ai-to-need-less-ai), Slot Machine, 26 July 2026. He asks readers to read the test sceptically. [↩](#user-content-fnref-pitre-less-ai)
     
45.  Christine Vallaure, [Design system contracts: the component lives in neither Figma nor code](https://christinevallaure.substack.com/p/design-system-contracts-the-component), 16 July 2026. She reads Southleft’s results without having run them, as she says. [↩](#user-content-fnref-vallaure-contracts)
     
46.  Southleft, [Design System Contracts](https://github.com/southleft/ds-contracts-poc), repository. In development; V1 covers React and Figma.
     
     “The design surface is a first-class conformance target of this spec” (_docs/02-contract-spec.md_). [↩](#user-content-fnref-southleft-repo)
     
47.  Karl Koch, [On knowing enough to read the code](https://karlkoch.me/writing/on-knowing-enough-to-read-the-code), 8 October 2026. [↩](#user-content-fnref-koch-read)
     
48.  Romina Kavcic, [Craft first, AI second](https://learn.thedesignsystem.guide/p/craft-first-ai-second), The Design System Guide, 23 November 2026. She doesn’t want to become a “design administrator” who only reviews tickets and pull requests.
     
     The piece comes from a talk she gave at a local meetup: her own practice, not a study. [↩](#user-content-fnref-kavcic)
     
49.  Steven P. Dow and colleagues, [Parallel prototyping leads to better design results, more divergence, and increased self-efficacy](https://hci.stanford.edu/publications/2010/parallel-prototyping/ParallelPrototyping2010.pdf), 2010. Novice designers making web ads.
     
     By Steven P. Dow, Alana Glassco, Jonathan Kass, Melissa Schwarz, Daniel L. Schwartz and Scott R. Klemmer, in ACM Transactions on Computer-Human Interaction. [↩](#user-content-fnref-dow)
     
50.  Anthropic, [Claude Design](https://claude.com/product/design) and [Get started with Claude Design](https://support.claude.com/en/articles/14604416-get-started-with-claude-design). Launched in research preview on 17 April 2026, and available inside Claude Code since September 2026. [↩](#user-content-fnref-claude-design)
     
51.  Romina Kavcic, [Craft first, AI second](https://learn.thedesignsystem.guide/p/craft-first-ai-second), 23 November 2026. Sketch and decide the look first, then let the agent build; ideas taken from the agent and recoloured leave a brand without a personality of its own. [↩](#user-content-fnref-kavcic-craft)
     
52.  TJ Pitre, [Code prototypes are fast. Feedback on them is not.](https://southleft.substack.com/p/code-prototypes-are-fast-feedback), Slot Machine, 16 June 2026, on a skill by Amy Lima that he helped refine. [↩](#user-content-fnref-pitre-feedback)
     
53.  Aaron Sagray, [A Design Stack That Produces Repeatable Results](https://sagray.com/articles/a-design-stack-that-produces-repeatable-results), 10 November 2026.
     
     The sentence is the article’s standfirst; Sagray leads the shift to AI-native design in his own words, and the piece draws mostly on other teams’ public work (Atlassian, GitHub’s Primer, Meta’s Astryx). [↩](#user-content-fnref-sagray)
     
54.  Romina Kavcic, [Craft first, AI second](https://learn.thedesignsystem.guide/p/craft-first-ai-second), 23 November 2026. A designer told her custom components no longer made sense, since agents favour shadcn, a widely used open-source component library. [↩](#user-content-fnref-kavcic-shadcn)