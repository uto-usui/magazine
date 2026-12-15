---
title: "How we brought code to the Figma platform"
source: "https://www.figma.com/blog/how-we-brought-code-to-the-figma-platform/"
publishedDate: "2026-12-15"
category: "design"
feedName: "Figma Blog"
---

Our first foray into code started with a request we’d heard for years: If you’ve already designed a website in Figma, you should be able to publish it from Figma, too. When we [launched Figma Sites at Config 2025](https://www.figma.com/blog/introducing-figma-sites/)

, designers could lay out a page on the canvas, set breakpoints, and preview it as a real web page before publishing. The Sites renderer turned their Figma frames into HTML and CSS, sometimes using several DOM elements to reproduce the appearance of a single frame. Visual fidelity was only one part of it. A row of links can look exactly like the design and still need a `<nav>` element to tell a screen reader what it is. We added controls for authors to supply semantics the renderer couldn’t infer.

We added an early version of code layers to Sites to give designers a way to add behavior the canvas didn’t already support. In our launch demo, the built-in drag interaction could move a flower around the page. With a React-backed code layer, a visitor could drag as many copies as they wanted into a vase and arrange a bouquet. The designer could prompt for the behavior, edit the code directly, and still move or resize the result like any other layer.

The boundary around a code layer was easy to see on the canvas, but harder to maintain in the browser. A calculator fits neatly inside one layer. A shopping cart has to coordinate product buttons, a count in the header, and a checkout flow. CSS could cross that boundary by accident, too. The site loaded the styles from its code layers together, so a broad selector written for one layer could change how the rest of the page looked. We built those React layers with esbuild in a browser worker, which let designers see changes as they worked. A layer could call an existing API, and any server code the experience needed had to run elsewhere.

When we started building Figma Sites in the second half of 2023, GPT-4 and Claude 2 were state of the art, and coding agents hadn’t been invented yet. When the first coding agents came out in late February 2025—a few months before we shipped Figma Sites—we saw an opportunity to go beyond websites and enable teams to build working prototypes with just a prompt.

## [Building working prototypes with Figma Make](#building-working-prototypes-with-figma-make)

Our first offering that let designers work directly with code was [Figma Make](https://www.figma.com/blog/figma-make-general-availability/)

, which enabled designers to go from a prompt and a design to a fully functional prototype, and then try it in the browser. We built on the code platform we’d created for Sites, using esbuild in the browser and preconfiguring the same TypeScript, React, and Tailwind CSS stack for every project.

![A shared Figma scenegraph syncs source files between two browser editors that use esbuild and public npm packages.](https://cdn.sanity.io/images/599r6htc/regionalized/ea08e36e862c5f286d7731493ad04a0396eb1851-3264x1398.jpg?rect=2,0,3261,1398&w=1080&h=463&q=75&fit=max&auto=format)

Even as we launched Make, the industry continued to move forward rapidly. Prototypes were fine for conveying new ideas, but didn’t help designers at established companies envision new features and updates to existing products. So, we embarked on a journey to extend Make from a prototyping tool to a tool for working on any kind of code, from prototypes to full production applications. To do that, we revisited many of the assumptions we had made for Figma Sites, and we evolved or rebuilt every aspect of the code platform: where the code was built, how it was stored, and how we set up a live preview and other Figma features.

## [A containerized execution environment for code](#a-containerized-execution-environment-for-code)

We knew from the start that designers would expect to prototype with their design system, so they could create prototypes that looked like their product.

[CSS-in-JS](https://en.wikipedia.org/wiki/CSS-in-JS) is a common styling technique for embedding styles right alongside the implementation of a UI component.

To enable that, we made an early bet that some designers would want to pull in a _code_ version of the design system, rather than the Figma library. But, we quickly hit a roadblock: In Figma Sites and the first version of Figma Make, code was authored in the browser, built using esbuild running in the browser, and pulled dependencies from a proxy that served only the subset of npm packages whose code ran in the browser. This left most design system packages off-limits, as many of them used CSS-in-JS and needed post-processors we could only run in a server-side execution environment.

That made it clear that we needed a proper code execution environment: a real container where we could install dependencies and run development tools. We created **Make Sandbox**, which moved Figma Make builds out of the browser into hosted Linux sandboxes. With Make Sandbox, we could install packages directly from the npm registry, execute code that needed a server-side environment, and run a Vite dev server rather than esbuild. We picked Vite as our new default because it was lightweight and gave us hot module replacement, so designers could see their prototypes change as the coding agent was making changes, rather than waiting until all the code was written.

![Agent edits sync between browser editors through Figma’s shared scenegraph, while Vite builds in the sandbox using public and private npm packages.](https://cdn.sanity.io/images/599r6htc/regionalized/c23059b2f618aa06092053d3a238e79c25b964e8-3264x2176.jpg?w=1080&h=720&q=75&fit=max&auto=format)

An edit crosses both browsers and the scenegraph on its way to the other sandbox.

As the name implies, we built Make Sandbox specifically for Make. The controller program inside each sandbox knew how to run a Make, handled syncing source files from the scenegraph (the data structure that stores the contents of a Figma file), and served the live preview. When you clicked ‘Publish,’ that same controller built the production JavaScript and CSS and uploaded the files for Figma to serve at your site’s URL.

There are some prominent design systems on npm, like GitHub Primer and IBM Carbon. But, most Figma customers keep their code, including their design system code, on a private registry for just their organization. Because these are often behind corporate firewalls, we built a per-organization npm registry inside Figma, using AWS CodeArtifact. It offered each Figma organization a private place to store their design system packages.

As soon as we’d built it, other teams needed the same kind of isolated environment for different jobs, like model evals and design system guidelines generation. So, we refactored Make Sandbox into **Agent Sandbox**, a service that any team at Figma could use to run agents and operate on untrusted code. We extracted common operations like workspace setup, file operations, command execution, and support for running coding agents into a shared runtime. Then, teams created “workloads” that supplied the specific work to be done in the sandbox. Make could start a dev server and serve a preview, the Figma agent could run tools for a canvas edit, and an eval could run a coding agent and collect its results. Under the hood, both Make and Agent Sandbox use Nimbus, which provisions and manages sandboxes across cloud providers.

[![Illustrated sandbox factory with workers inside glass spheres moving along conveyor belts as an operator manages the system.](https://cdn.sanity.io/images/599r6htc/regionalized/627ca67dd0df982028de471772cb97dfdf338fca-1632x918.png?w=1632&h=918&q=75&fit=max&auto=format)](https://www.figma.com/blog/how-figma-manages-sandboxes-at-scale/)

## [Code storage in our own git server](#code-storage-in-our-own-git-server)

It quickly became clear that just pulling in the design system was not enough; designers increasingly expected to be able to build prototypes directly on top of the existing production codebase. These codebases are larger than prototyping codebases and required us to rethink how we stored source code.

When we launched Make, each source file was a node in the Figma scenegraph. That let us reuse Figma’s persistence and multiplayer sync. Once builds moved into sandboxes, each editor’s sandbox needed its own copy of the project’s files. If an agent edited a file, Make had to sync the change back through the editor’s browser into the scenegraph, then through a collaborator’s browser into their sandbox. We wanted each sandbox to be able to load and save source code directly.

![Browser editors read and edit sandbox files through a virtual file system, and the sandbox clones and saves source in a shared μgit repository linked from the Figma scenegraph.](https://cdn.sanity.io/images/599r6htc/regionalized/2739bea505a3da89370335482ea69eb223e08d54-3264x2176.jpg?w=1080&h=720&q=75&fit=max&auto=format)

To enable this, we built **µgit**, a stateless Git server backed by Amazon S3, and migrated code out of the Figma file and into an external git repository that each sandbox can clone. µgit stores Git objects in standard packfiles alongside a small record for each repository that tracks its refs and active packs. Any µgit replica can use that record to answer a branch listing or find the packs it needs for a fetch. For a shallow clone, µgit walks the requested slice of commit history and assembles the objects the client needs from those packs.

That repository record also coordinates concurrent pushes. Suppose two sandboxes both start from the same branch tip and try to advance it. µgit uploads each push’s packfile first, then uses a single conditional write in S3 to publish the updated refs and the metadata that makes the pack discoverable. S3 only accepts the write if the repository record is still the same version µgit read. If another writer updated it first, µgit reloads the record and checks the push again. If the branch the client is updating has moved, µgit rejects the stale push so the client can fetch and reconcile the changes before trying again.

A final challenge we faced was using the same underlying µgit storage for two purposes: saving in Figma and versioning the code in the upstream repository. The first Git-backed Makes used Git as an implementation detail, saving each change made by the designer or the coding agent as commits directly on the working branch. But, working with production code requires pushing changes back to the code, so we needed to separate Make’s internal version tracking from commits that would be pushed to external SCMs like GitHub. To enable that, Make uses a temporary Git index to capture the working tree in a private checkpoint which records the source commit the edit started from; Make can restore the saved files from it if the sandbox goes away. Designers can pick up where they left off and still see those edits as uncommitted in git status, and also see a clean logical commit history uncluttered with Figma’s internal versioning.

## [From prototypes to production](#from-prototypes-to-production)

With Agent Sandbox and µgit, we had all of the infrastructure needed to enable designers to build directly in production; the last step was to remove Make’s dependencies on Vite, React, and Tailwind and instead let each project tell Make which tools it needed and how to run them.

### [Running the project](#running-the-project)

Teams already had commands for installing dependencies, starting a dev server, and building for deployment, so we gave them a way to use those same commands in Make. A handful of executable scripts under `.figma/make` tell Make what to run at each step. For example, the `dev` script can choose which app to start in a monorepo and use a preview port that Make passes in as an environment variable. Make uses `mise` to install the tool versions the project declares, and when the scripts are missing, the agent can write them and check that the preview loads.

At first, we expected teams to check those scripts into Git so everyone could reuse them. In practice, that could put a designer in the position of asking engineering to merge Figma-specific files before they could share a prototype. So, we’re working on a way to save the setup in Figma and reuse it the next time someone imports the repository.

### [Getting to a working preview](#getting-to-a-working-preview)

Once projects could start their own dev servers, Make had to figure out when the iframe could actually show the app. Previously, we controlled the Vite server and knew how it started. Now, `.figma/make/dev` can launch a process that spends time loading configuration before it opens a port. Even once the port accepts connections, the server might still need to compile the first page.

So we made the sandbox responsible for tracking startup. It supervises the process and, once the server is listening, tells the reverse proxy where to send requests from the iframe. When Make verifies a new setup, it also requests the app’s root page over HTTP, which lets it catch cases where the port is open and the app still can’t serve a page. As this happens, the sandbox sends status updates to the editor so it can show whether the server is still starting or needs attention.

### [Editing the running app](#editing-the-running-app)

Once the preview is up, changes you make in the code editor and changes the agent makes both land in the checkout the dev server is watching. As customers brought in larger repositories, we virtualized the file tree so that we only loaded folders as users needed them, and so that the editor could use filesystem notifications to refresh only the parts of the tree that were changed.

Our Point & Edit feature works in the other direction. When you change a button’s padding in the preview, Make has to find the source behind that button. In early Makes, we could do that using React’s debugging hooks and the source locations our bundler added. As projects brought their own build tools, we moved to inspecting the rendered page through a script the proxy inserts into the HTML. That introduced a failure mode we hadn’t had before: A dev server could send compressed HTML that the browser rendered just fine, while the proxy skipped the script and left Point & Edit unavailable. The proxy now asks the server to send uncompressed HTML so it can insert the script.

With that in place, Make could show a change immediately in the preview, then send the HTML diff and details about the selected element to the agent to update the source. That worked across frameworks, but we heard from customers who missed making small changes without spending AI credits. So we brought back a direct path for supported React and Tailwind edits. Now, Make can locate the JSX and update a spacing utility itself, with the agent available for edits that need it.

[![Three side-by-side views of the Trail Run Meetup event show the page preview, source code, and content editor, each with its corresponding icon highlighted.](https://cdn.sanity.io/images/599r6htc/regionalized/62b7686026df3f15e436197c2325182af8d2500e-1608x904.png?w=1608&h=904&q=75&fit=max&auto=format)](https://www.figma.com/blog/websites-with-payload-in-figma/)

## [An unexpected challenge: Upgrading old Makes to new infra](#an-unexpected-challenge-upgrading-old-makes-to)

With Agent Sandbox and µgit complete, and with the dependencies on Vite, React, and Tailwind removed, designers could start prototyping and building directly in their production code. But, existing Make files were still on the older infrastructure, with all of its limitations. These Make files represented valuable and ongoing work for many designers, so we wanted to bring them forward to use the new infrastructure.

We moved off browser-based esbuild in two steps. The first step kept the old file layout but started using Make Sandbox to build the code. The original file layout had no `package.json`, so the sandbox scanned the code files for imports and generated a hidden one; this preserved our optionality to fall back if we discovered issues with Make Sandbox. Then, a second step made `package.json` and `vite.config.ts` editable project files. A compatibility plugin let old `@/`\-style imports from the npm proxy we used early on keep resolving after the move to pull full packages from npm.

The move to µgit made version history a migration project in its own right. A single Make could contain saved versions from several generations of the platform. We rebuilt each version as a Git commit, applying the conversion its snapshot needed, and then we generated the .`figma` scripts to run that version. Some old snapshots even had a file and a folder at the same path because of how we’d built the original scenegraph-based file system. To put both on disk, we renamed the file and kept an alias so existing imports still worked. Some Makes had tens of thousands of versions, so we capped the migration at the 100 most recent saved versions.

A key lesson: design the migration alongside the platform change. When we change how a Make stores or runs code, we have to account for the person opening it months later, including what it takes to run the app and which versions they can still go back to.

## [Looking ahead: Connecting to existing development environments](#looking-ahead-connecting-to-existing-development)

While Make can now build any type of web codebase, it’s still not able to build mobile codebases. It also doesn’t yet work with codebases so complex that they require their own custom development environment, like Figma’s own monorepo.

To change this, we’re again evolving Make to bring the worker that currently runs in our sandboxes and allow it to be run on customers’ compute—their laptops or VMs within their infrastructure. This worker reads and edits the code files, runs commands, starts the dev server, and opens an outbound connection to Figma so the editor can show an authorized live preview.

Figma Sites started with people who wanted to publish a website they’d already designed in Figma. Now, as we extend Make and our code platform, we’re enabling designers to work directly in their production website and apps, using the same development environment their teammates use.