---
title: "Pixels of the Week – December 6, 2026"
source: "https://stephaniewalter.design/blog/pixels-of-the-week-december-6-2026/"
publishedDate: "2026-12-06"
category: "design"
feedName: "Stephanie Walter"
author: "Stéphanie Walter"
---

Accessible LLM chats, old GTA in the browser, cool sounds for UI buttons and a fun rotating sandwiches site.

**Pixels of the Week** is my weekly-ish curated newsletter for designers, UX folks, devs, and anyone building accessible, inclusive, usable (and let’s be honest, awesome) digital products. This week we are interested in how people use AI chat in software, if we can trust AI-written accessible code, and how to make LLM chats accessible. Also don’t miss cool UI loaders, rotating sandwiches, awesome button sounds, and a fun browser old school GTA game.  [Subscribe to my newsletter](https://stephaniewalter.design/subscribe-to-the-blog-updates/) to get this directly in your mailbox!

_Also: the newsletter is taking 2 weeks of holidays at least. See you end of December, or maybe beginning of 2027, depending, on my end of the year time / mood._

## New podcast episode (in French!)

Last week**,** I was a guest on “Hexagon UX – Le podcast” to talk about accessibility and inclusive design: survivorship bias, the needs we don’t always see, myths about accessibility killing creativity, and how teams can get past the usual blockers. My main takeaway: accessibility is a marathon, not a sprint. If you speak French (or want to practise), give it a listen on [Spotify](https://open.spotify.com/episode/1zmYcuIvAnKkJkWYsKKUDB) or [Deezer](https://www.deezer.com/us/episode/972567691). [The transcript is also available](https://stump-gatsby-90f.notion.site/Transcription-Hexagone-UX-le-podcast-l-accessibilit-et-le-design-inclusif-42a3aaeb98e980ddba2dfbc1618a82df) (if you don’t speak French you can get it translated if you wish).

## Most popular content this week

[AI chat makes software easier, but not faster to use](https://www.tannerchristensen.com/blog/ai-chat-software-easier-not-faster/) (5min) “Don’t make AI delegation the default in software. Optimize for handoff between user and agent rather than building for conversation.” Nice summary by Tanner Christensen of a full study on the usage of AI [\[2608.19551\] Delegating or Doing? Understanding User Behavior in Hybrid Human-Agent Interfaces](https://arxiv.org/abs/2608.19551).

## Articles

[AI Can Write Accessible Code. Can You Trust It?](https://nicolas-steenhout.com/ai-makes-mistakes-even-when-it-knows-better/) (10min). Short answer: nope. Long answer from Nicolas Steenhout: even when you instruct it to produce accessible code, it sometimes ignores it while claiming it did. Don’t trust it, double check it, use automated testing and manual testing to test the code. And then usability testing with disabled people to test if your technically accessible website is also usable.

[What is a researcher’s worth?](https://uxdesign.cc/what-is-a-researchers-worth-ea14c95c6d12) (12min) AI, and “research” using synthetic data is like a mirror that rarely talks back. Models are trained on data from the past: this means that they can’t help you innovate and discover new needs. And models are built on today’s biases and prejudices. Meanwhile humans don’t follow linear product models. The worth of a UX researcher lies in “our training and our lens to the messy, plural, inconvenient realities of human life, even when institutions are tempted by easy mirrors that boil experience down to a lone metric”. Yes to this great quote and article from Matt Rafalow.

[Who Speaks Up for the User?](https://uxpsychology.substack.com/p/who-speaks-up-for-the-user) (10min) Dr Maria Panagiotidi Caring explains that layoffs and AI fears push UX researchers into silence. Feeling insecure makes people hold back concerns, and those compromises end up in the product. Disabled people are hit harder by job losses. The last sentence hits hard: “Caring about users means making it safe for your people to tell you the truth, and to think out loud. Without that, “we care about our users” is just a line in a deck.”

## Curiosity cabinet

[Isopod Site](https://isopod.site/) what do you mean by “isopods are actually quite cute”, huh? Well, yup.

## Interesting websites

[Rotating Sandwiches](https://rotatingsandwiches.com/) yup a website that is just rotating GIFs of sandwiches, because, why not? I shall not elaborate further, I hope you are hungry.

[GTA.js](https://gtajs.wtf/) if you are nostalgic for 1997 GTA you can play it in the browser, built by [Bramus](https://www.bram.us/).

## Useful tools & resources

[Generative Loaders](https://generativeloaders.com/) a library with many examples of text loaders, inline loaders (for buttons) and image loaders. Quite nice. Created by Kasturi.

[Button Sounds](https://buttons.joshwcomeau.com/) Josh W. Comeau created a free collection of more than 50 button sounds for your interfaces. Will I use this on a project? Maybe not (I mostly work in finance), but, honestly, I just enjoy creating multiple versions of the click click sound, very satisfying.

And for more little UI sounds check out [Cuelume](https://cuelume.dev/), 14 interaction sounds for your interfaces. The sound when you type is really fun.

[DESIGN.md VS Code Extension](https://christianoliff.com/blog/design-md-vs-code-extension/) oh this is a really cool extension by Christian Oliff: it lets you use and preview a [design.md](http://design.md/) file (which usually contains your colors, typography, rounded colors, spacing rules and more things like usage rules).

## Tutorials

[Making Immersive LLM Chat Experiences More Accessible](https://www.smashingmagazine.com/2026/11/making-immersive-llm-chat-experiences-more-accessible/) (20min) “Is there any specific accessibility criteria for LLMs?” is a question I get often in my accessibility for designers workshops. Short answer: WCAG is agnostic from the type of website you build, while there is nothing specific for chat-based UIs, they are experiences using the web technology so the same barriers exist and the same criteria apply. You will need ARIA live region announcements, but also to have clear headings so that users understand theirs vs the LLM’s content. Landmarks are still important but don’t overuse them. Skip links and composite widgets will help people quickly navigate around the content. Also don’t forget about testing that your UI works when users zoom in. And provide and follow user preferences for announcements, animations, sounds, keyboard shortcuts, etc. And then define how you announce tables and blocks of code in a user-friendly way, etc.

[A web font strategy](https://adactio.com/journal/22450) Jeremy Keith explains how you can tweak the fallback font to avoid some flash of unstyled content, and this blew my mind haha.

## Latest news in the industry

[Revisiting Buttons and Cursors](https://www.abeautifulsite.net/posts/revisiting-buttons-and-cursors/) The CSS Working Group decided that buttons and clickable form controls should get the hand (pointer) cursor by default. This applies to the new appearance: base styles, which browsers have not shipped yet though. But this brought back a century-old debate: should non-link interactive elements like buttons or inputs, get the little hand cursor, when hovered. By Cory LaViska.