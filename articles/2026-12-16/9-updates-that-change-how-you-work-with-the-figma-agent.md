---
title: "9 updates that change how you work with the Figma agent"
source: "https://www.figma.com/blog/9-figma-agent-updates/"
publishedDate: "2026-12-15"
category: "design"
feedName: "Figma Blog"
---

We built the Figma agent for designers who need to move fast without giving up precision. Since we made the agent [generally available in October](https://www.figma.com/blog/3-ways-product-designers-use-the-figma-agent/)

, we’ve shipped quality improvements,

[3D transforms

### How 3D transforms and Figma’s agent brought a launch video to life

See how Figma’s Brand Studio team combined 3D design, agent-built plugins, shaders, and motion to create a video together on the canvas.



](https://www.figma.com/blog/how-3d-transforms-and-figmas-agent-brought-a-launch-video-to-life/)

, and improved vector illustration editing. Now, we’re rolling out nine features that make the Figma agent a more proactive, ergonomic, and powerful collaborator.

## [1\. Carry your goals and preferences across chats](#_1-carry-your-goals-and-preferences-across-chats)

[Memory](https://help.figma.com/hc/en-us/articles/37998629035799-Work-with-the-Figma-agent-in-design-files) is rolling out now and will be available to all agent users in the coming weeks. Memory is currently limited to a single file.

AI tools deliver better results when you provide context about your design preferences and constraints, but it can be tedious to repeat yourself over and over. The Figma agent now remembers your preferences for each file so you can pick up where you left off. When you start a new chat, you can build on decisions you’ve already made without having to explain them again, making it a more effective collaborator during long-running sessions in large, multi-page design files.

Start by sharing details the agent can carry into later chats, such as:

-   Detailed preferences about which design system patterns to follow (or diverge from), like: `Use our new Button component for every toast in this file.`
-   Previous learnings to keep in mind, like: `Remember that our research indicates very few users change default settings, so actions should be easy to complete without customization.`
-   Creative directions you’ve chosen, with a prompt like: `Always use a grayscale palette with violet as the only saturated accent.`

## [2\. Attach videos as context](#_2-attach-videos-as-context)

Now, the agent is able to watch and listen to videos, so you can communicate how something looks or moves without having to spell it out in a prompt. The agent can parse both frames and audio, using the clip as a reference when updating a design or recreating an animation in Figma Motion.

To give the agent a video reference, attach an MP4 file to a chat or embed it on the canvas, select it, and prompt the agent.

Here are a few ways to use video attachments:

-   **Attach video briefs:** If your product team records video walkthroughs for new features, attach them to a chat and ask the agent to watch the video and update your designs.
-   **Attach meeting recordings for synthesized feedback:** Add video clips from design crits and ask the agent to summarize feedback and leave it on the canvas.
-   **Use video as a Motion reference:** Record animation styles as references and ask the agent to recreate them in [Figma Motion
    
    ### Introducing Figma Motion: Your canvas now has a timeline
    
    Motion now lives on the canvas—in the same file as your components, your variables, and your team—so your designs can come to life from day one.
    
    
    
    ](https://www.figma.com/blog/introducing-figma-motion/). Edit and polish the results to make them yours.

Put your team’s feedback to work sooner. If you’re parsing through a long back-and-forth conversation with your team, you can type `@Figma` in the thread, and the agent will take the next steps. For example, if your team is discussing multiple design directions in the comments, type: `@Figma try both` in the comment thread, and the agent will read the conversation and lay out all the directions on the canvas for you.

You can also use the agent in comments to:

-   **Automatically take the next step.** If the conversation makes it clear what needs to change, tag the agent in the thread. It can read the discussion and make the edit.
-   **Follow up on feedback.** Ask the agent to review your design and leave comments. If you want to try one of its suggestions, reply to that comment and ask @Figma to make the change. You can also give it more direction in the same reply.
-   **Annotate your own work in comments.** Drop a comment on your design, tag Figma, and tell it what you’d like to change. This is an efficient way to spin up parallel agent threads quickly.

This feature is rolling out to all Professional, Organization, and Enterprise users over the coming weeks.

## [4\. Match the model to the task](#_4-match-the-model-to-the-task)

With the new model picker, you can choose which model the Figma agent uses and how much effort it puts into a task, giving you more control over AI credit consumption. Use a faster model at a lower effort level for straightforward edits like renaming layers in bulk or changing the typeface across several screens. Choose a more capable model and a higher effort level when you want to explore several design directions or check whether a multi-screen flow follows your design system. You can select from OpenAI and Anthropic models today, with more on the way.

We’ve just begun rolling out the model picker, which will be available to all agent users over the next few weeks.

## [5\. Search for community skills and plugins](#_5-search-for-community-skills-and-plugins)

###### Use a connector to bring in context:

You can now search the community to find connectors that bring in context from other tools, like a project brief in Notion or research notes in Google Drive.

When you’re working on a design, there may already be a skill that gives you a process to follow or a plugin that handles a tedious step. The Figma Community has [hundreds of skills](https://www.figma.com/blog/got-skills-make-the-figma-agent-a-better-collaborator/)

and thousands of plugins to help you automate work. Tell the Figma agent what you’re trying to do, and it can help you find something that fits. Here’s what you can ask the agent to find:

-   **A skill for a task you repeat:** Ask the agent to search the hundreds of [skills in Figma Community](https://www.figma.com/community/ai-skills?resource_type=skills) when you’re documenting components, organizing feedback from a design crit, or exploring ways to add motion.
-   **A plugin to automate a step:** Ask the agent to recommend a plugin like [converting a CSV](https://www.figma.com/community/plugin/1393474833691967196/csv-to-table-in-figma) into a table or [preparing designs for print](https://www.figma.com/community/plugin/874441781480244375/print-for-figma-cmyk-bleed-crop-marks-dpi).

## [6\. Convert your design frames to a prototype](#_6-convert-your-design-frames-to-a-prototype)

The Figma agent can now turn your design frames into a prototype faster than ever, allowing you to see the full, working picture in just a few clicks. Once the prototype is ready, here’s what the agent can help you fine-tune:

-   **Connect screens:** Have a prototype with lots of screens and branching paths? The agent can read and understand the content in your screens, infer your intention from context, and connect them automatically.
-   **Adjust easing and timing:** Ask the agent for help adjusting transition animations so that everything feels just right. The agent can also create and apply motion variables to control the duration, easing, and delay between interactions.

## [7\. Apply and adjust glass effects](#_7-apply-and-adjust-glass-effects)

You can now ask the Figma agent to add glass to a design you’re already working on. Try it on everything from interface controls to custom shapes, then ask the agent to make the glass more or less frosted or adjust how much it bends the image underneath.

Looking for inspiration? Our [glass effect playground](https://www.figma.com/community/file/1522715486231239473/glass-effect-playground) has interface examples and visual experiments you can try in your own designs.

![A translucent toolbar with three white icons floats over a photo of red poppies against a blue sky. The image bends where it shows through the toolbar.](https://cdn.sanity.io/images/599r6htc/regionalized/5e0e8be300adcd777b4191ae53aaff5d0be3c90a-1920x1256.png?w=804&h=526&q=75&fit=max&auto=format)

Ask the Figma agent to apply Glass to a floating toolbar so the photo shows through and the icons stay readable.

## [8\. Add your next task to the queue](#_8-add-your-next-task-to-the-queue)

You don’t have to wait for the Figma agent to finish one task before giving it the next. Queue several prompts while it’s working, then turn your attention to something else. The agent works through the queue in order, so you can come back to progress on several tasks instead of sending each follow-up one at a time. You can also drag prompts in the queue to reorder them if your plans change.

For example, if you’re working across multiple screens and replacing legacy buttons as you go, you could ask the agent: `Once the replacement is complete, audit the screens for inconsistent button sizes and spacing.` You can then queue a final prompt to add a migration summary listing all the changes made and any unresolved issues. Or, while the agent builds a desktop screen, you can queue a prompt to create a mobile version that preserves the content hierarchy.

## [9\. Import skills from other agents](#_9-import-skills-from-other-agents)

If you’ve created a skill in Codex, you can bring it into Figma and keep using the same workflow as you design. If your agent is connected through [the Figma MCP server](https://www.figma.com/blog/workflow-lab-mcp/)

, ask it to move the skills for you and tell it which Figma plan to move them to.

Figma currently has a 65K size limit for skills, but third-party agents can help you compress skills to meet that limit.

Here’s how to bring your skills into Figma and keep them up to date:

-   **Start with your skills repo:** If you manage your skills folder with GitHub, ask Claude Code or Codex to read through your folders and migrate all of your skills to Figma. Try prompting: `Look through my skills folder and add all relevant design skills to Figma.`
-   **Set up automations:** To make sure your Figma skills are always up to date, set up a scheduled prompt in Claude Code or Codex to check for new versions of skills and move them to Figma. This helps ensure you always have the latest version across all platforms. Give this prompt a shot: `Every day at 9:30am, check my skills folder for updates to existing skills or brand new skills that might be relevant to my design work. Move them to Figma.`

Memory, the model picker, video attachments, searching the community, and tagging the agent in comments will be rolling out in the coming weeks. The rest of the features are available today in Figma Design, to all users with Figma agent access. Check out the [help center](https://help.figma.com/hc/en-us/articles/37998629035799-Work-with-the-Figma-agent-in-design-files) to learn more.