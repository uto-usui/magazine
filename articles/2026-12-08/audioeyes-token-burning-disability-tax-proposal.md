---
title: "AudioEye’s Token-Burning Disability Tax Proposal"
source: "https://adrianroselli.com/2026/12/audioeyes-token-burning-disability-tax-proposal.html"
publishedDate: "2026-12-07"
category: "accessibility"
feedName: "Adrian Roselli"
author: "Adrian Roselli"
---

Yes, a hyperbolic title. You’ll see AudioEye is _not_ claiming to be a party to this (even if one of its C-level Officers is), it’s _not_ proposing a new tax code, and it’s not the one burning tokens (that would be on end users). Just getting that out of the way for the lawyers who are instructed to willfully misread this.

## Background

TPAC 2026 hosted a breakout session titled [The Browser as Universal Interpreter: A 30-Year-Old Idea Whose Time Has Come](https://github.com/w3c/tpac2026-breakouts/issues/89) with the following goal:

> Build shared understanding that the browser is a viable accessibility layer now that on-device AI has shipped and the browser already exposes the page it renders; work through, candidly and with the people who would have to build it, the documented concerns the engines and the W3C TAG have already raised about a general AI interface, and how a narrow, user-controlled accessibility capability addresses them; and identify concrete next steps — what the major engines could prototype, and what standards or coordination work at W3C would unblock it. Success is leaving the room with at least one committed follow-up (a community group discussion, an explainer, or a cross-vendor conversation).

The session organizer is the Chief Accessibility Officer at [AudioEye, which you might recall sued me](https://adrianroselli.com/2023/05/audioeye-is-suing-me.html) for demonstrating [AudioEye’s overlay doesn’t work](https://adrianroselli.com/2023/02/audioeye-will-get-you-sued.html).

I was intrigued, but also committed to attending another session at the same time. So I planned to follow along with the minutes in the IRC channel. Sadly, the session organizer had not designated someone in advance to take minutes, and [wasn’t there to take minutes himself](https://www.w3.org/2026/10/28-a11yedge-minutes.html#:~:text=If%20anyone%20else%20is%20on%2C%20let%20me%20know%2E%20I%20can%27t%20drive%20the%20IRC%20for%20the%20Breakout%20session%2C%20but%20you%20should%20be%20able%20to%20connect%20to%20it%20from%20the%20breakout%20room).

If you followed that link, you may notice the IRC channel is “a11yedge”, which is related to the [Edge (née Overlay) Community Group](https://web.archive.org/web/20220527235159/https://www.w3.org/community/overlay/2022/05/26/call-for-participation-in-overlay-community-group/), which I argued is mostly [a UserWay and AudioEye vehicle to use the W3C brand to seek legitimacy](https://adrianroselli.com/2022/09/accessibility-at-the-edge-w3c-cg-is-an-overlay-smoke-screen.html).

Regardless, when I asked about minutes, the session organizer [committed to making his transcript available](https://www.w3.org/2026/10/28-a11yedge-minutes.html#:~:text=Yes%2E%20I%20have%20Zoom%20Transcripts%20turned%20on%20and%20will%20make%20that%20available%20to%20everyone%2E%20Will%20also%20push%20it%20to%20Github). Unfortunately, [that is disallowed by the TPAC transcript policy](https://github.com/w3c/tpac2026-breakouts/issues/89#issuecomment-6751253701). It seems the session organizer was unaware (I apply [Hanlon’s razor](https://en.wikipedia.org/wiki/Hanlon%27s_razor) here).

## Session

I don’t have the benefit of the framing that the session organizer offered for his asserted research paper during the breakout, but the very brief IRC log shows folks seemed wary:

> <Zakim> front-endian-jane, you wanted to talk about auth pages, technical pages, and security concerns
> 
> <Zakim> nigel, you wanted to mention sustainability
> 
> <caribou> if the user experience can't be repeated, I'm very skeptical that it's consistently better
> 
> <caribou> it might be just easier for browser vendors to just code a11y improvements :)
> 
> <front-endian-jane> Even if the UI is consistently better every time a page loads, if the page is better but different every time a page loads, users have to relearn how to use an application and can't rely on muscle memory for an application.

## Paper

The organizer provided this 19,866-word document, [Web Browsers as a Pervasive Accessibility Solution](https://web.archive.org/web/20261109214844/https://mikepaciello.github.io/web-browsers-pervasive-accessibility/), which a kind soul linked in the IRC channel (since it was not in the original session description nor has it been added as of this writing).

Relevant intro bits from the [Microsoft Word version of the paper](https://web.archive.org/web/20261109214844/https://mikepaciello.github.io/web-browsers-pervasive-accessibility/web-browsers-as-a-pervasive-accessibility-solution.docx):

> Version 1.13 (October 2026). Work in progress — a review draft, not for distribution, and subject to peer review for accuracy. Figures and claims are sourced but not yet independently verified by reviewers.
> 
> This paper was prepared with the assistance of AI (Anthropic’s Claude), used to locate and verify sources and to draft text. The author reviewed every statement and source.

And this in the disclosures section:

> The author writes in a personal capacity. He is currently employed by AudioEye, Inc., which sells digital accessibility products and services, including AI-agent-based accessibility auditing and developer tools announced in October 2026. The views in this paper are his own and do not represent his employer. This paper uses no AudioEye data, products, or materials, and AudioEye did not fund it and has not reviewed it. The author is a co-author of the W3C Accessibility at the Edge Community Group Final Report cited in Sections 6 and 7, and of Laux et al. (1996), cited in Section 1.1.

As a C-level / officer of AudioEye, I’m not sure _how_ he can claim complete independence (on either end). While I believe he joined the company with the best intentions, [I’ve documented my opinions](https://adrianroselli.com/2024/01/audioeye-has-dropped-its-suit-against-me.html#Update01) on whether I trust the company, its manipulation machine, or the ethics of its leadership .

I want to be careful providing free peer review to a paper generated from stolen IP (via Claude) by a company with a history of litigation when it doesn’t like what it hears (AudioEye). But there are some assertions in this paper and I worry that anyone who _wants_ to help users would be swayed by the paper’s length and pedigree more than its actual words. To wit, from the abstract:

> Four findings stand out. First, the engines have converged on similar accessibility architectures and agree closely on how they compute roles and accessible names \[…\] . Second, browsers already ship many user-side aids, including automatic image descriptions, live captions, reading modes with read-aloud, and color overrides, but each is vendor-specific, uneven across engines, and not driven by standardized user preferences.

For the first point, I agree because there are specifications for mapping back to platform AAPIs, so yes, on board so far. For the second point, standardized user preferences aren’t a thing because platforms use their implementations as market differentiators — though an enterprising person with decades of history in this space could fire up a standardization proposal within W3C.

> Third, agreement on what browsers compute does not yet mean that people using screen readers hear the same thing in every browser. The W3C ARIA-AT project tests exactly this: it takes correctly built reference examples of common controls, such as tabs, dialogs, and menus, and checks what JAWS, NVDA, and VoiceOver actually convey with specific browsers (at the Candidate stage, JAWS and NVDA with Chrome, and VoiceOver with Safari).

It’s ok that screen readers expose things differently. In fact, it’s _better_ they honor platform OS behaviors, since the user knows those, versus trying to replicate another screen reader’s behavior. At some level, those are also market differentiation features. Further, correctly built reference examples is giving APG a lot more credit than it deserves, considering all the [known problems with its patterns](https://adrianroselli.com/2019/02/uncanny-a11y.html#APG).

> Fourth, no current law or standard requires browsers to provide personalized adaptation.

But, and let me guess here, the a _particular industry_ can step in fill that gap.

## My Take

![The AudioEye Trusted badge, modified to say “AEye Trusted”, against a black background with an orange flame coming from it.](https://adrianroselli.com/wp-content/uploads/2026/12/AudioEye-token-burning.jpg)

“[Burning log](https://www.flickr.com/photos/58431807@N06/5368971460)” by [photochem\_PA](https://www.flickr.com/photos/58431807@N06/), [CC BY 2.0](https://creativecommons.org/licenses/by/2.0/deed.en), no changes made other than adding the modified AudioEye badge. Before some bad-faith take on this in yet another cease-and-desist, the image is meant to represent AudioEye (“AEye” in the image to show its faith in ‘AI’) burning tokens.

This is an effort to legitimize further offloading accessibility work to end users — via overlays. As a value proposition, the overlay company can pitch it as handling _everything_ for users using the current buzz-word “AI” (and not get [fined this time](https://www.ftc.gov/news-events/news/press-releases/2025/01/ftc-order-requires-online-marketer-pay-1-million-deceptive-claims-its-ai-product-could-make-websites)) while controlling the pipeline (and user profiles) to do so. With little cost to them.

I’ve already made the case that “edge computing” it a terrible, user-harming metaphor in my post [‘Accessibility at the Edge’ W3C CG Is an Overlay Smoke Screen](https://adrianroselli.com/2022/09/accessibility-at-the-edge-w3c-cg-is-an-overlay-smoke-screen.html).

The biggest problem with the “edge” model is that all the remediations are performed by _every_ end user for _every_ page load for _every_ visit, putting the compute burden on the end user.

This new proposal looks to scale that end-user cost up _dramatically_ by using end-user device “AI” models to perform the remediation — potentially even the deterministic work. The end user then absorbs all the token cost (never mind the amplified energy cost).

Combine all that, and this proposal is a de facto disability tax on users that also excuses companies from making accessible experiences from the start. While [boiling more lakes](https://adrianroselli.com/2024/04/what-you-can-do-as-a-web-builder-on-earth-day.html#References).

While I wasn’t at the session to hear the paper explained by one of its authors (I don’t believe Claude presented), while I have no access to a transcript, and while the session host had nobody take minutes, the comments that appeared in the IRC logs seem aligned with my take.

## Why So Late

I drafted this after TPAC and sat on it because it seemed the people who attended recognized the session for what it was. But then I saw a post last week that suggested page customization through browsers may be insufficient, but Accessibility at the Edge Community Group on W3C also explores ‘post-source’ modifications as a possible solution.

There are practitioners out there who are still unaware of the overlay-serving community group and its larger agenda. It seems necessary to continue to highlight the practice of overlay companies using the W3C as a vehicle for borrowed legitimacy while continuing to shill using newer technologies and legitimate channels.

-   [OpenAI, ARIA, and SEO: Making the Web Worse](https://adrianroselli.com/2025/10/openai-aria-and-seo-making-the-web-worse.html) by me, 22 October 2025
-   [The Goblin Market of Access: Why Survival Isn’t an Excuse to Impede Others.](https://sightlessscribbles.com/posts/goblin-market-of-access/) by Robert Kingett, 1 December 2026
-   [We Made Room for Disability 35,000 Years Ago. Why Is It So Hard Now?](https://buttondown.com/access-ability/archive/we-made-room-for-disability-35000-years-ago-why-is/) by Sheri Byrne-Haber, 2 December 2026
-   [A Masto thread](https://caneandable.social/@WeirdWriter/117735380678230953), in which [I also participated](https://toot.cafe/@aardrian/117735569670347490), suggesting pushing remediation to users isn’t limited to overlay companies.

My other posts about AudioEye:

-   [My Cease & Desist from AudioEye](https://adrianroselli.com/2022/04/my-cease-desist-from-audioeye.html), April 15, 2022
-   [#AudioEye Will Get You Sued](https://adrianroselli.com/2023/02/audioeye-will-get-you-sued.html), February 26, 2023
-   [#AudioEye Is Suing Me](https://adrianroselli.com/2023/05/audioeye-is-suing-me.html), May 12, 2023
-   [#AudioEye Has Dropped Its Suit Against Me](https://adrianroselli.com/2024/01/audioeye-has-dropped-its-suit-against-me.html), January 3, 2024

Other overlay vendors that I believe misrepresent the truth:

-   [#accessiBe Will Get You Sued](https://adrianroselli.com/2020/06/accessibe-will-get-you-sued.html), 29 June 2020
-   [#UserWay Will Get You Sued](https://adrianroselli.com/2021/09/userway-will-get-you-sued.html), 13 September 2021
-   [#FACILiti Will Get You Sued](https://adrianroselli.com/2022/03/faciliti-will-get-you-sued.html), 9 March 2022
-   [#Accesstive Will Get You Sued](https://adrianroselli.com/2025/07/accesstive-will-get-you-sued.html), 8 July 2025
-   [#ARTY Could Get You Sued](https://adrianroselli.com/2025/07/arty-could-get-you-sued.html), 17 July 2025
-   [#Corpowid and #Skynet Technologies Will Get You Sued](https://adrianroselli.com/2026/09/corpowid-and-skynet-technologies-will-get-you-sued.html), 28 September 2026

Talks I’ve given about overlays:

-   [Overlays Underwhelm: Web Directions AAA 2021](https://adrianroselli.com/2021/11/overlays-underwhelm-web-directions-aaa-2021.html), 4 November 2021
-   [Overlays Underwhelm: a11y NYC](https://adrianroselli.com/2022/03/overlays-underwhelm-a11y-nyc.html), 1 March 2022
-   [Overlays Underwhelm at ID24](https://adrianroselli.com/2022/09/overlays-underwhelm-at-id24.html), 21 September 2022
-   [Overlays Underwhelm at WordPress A11y Day](https://adrianroselli.com/2022/11/overlays-underwhelm-at-wordpress-a11y-day.html), 3 November 2022

Tactics worth knowing:

-   [Sub-$1,000 Web Accessibility Solution](https://adrianroselli.com/2021/01/sub-1000-web-accessibility-solution.html), 12 January 2021
-   [Free Feedback for #accessiBe](https://adrianroselli.com/2021/02/free-feedback-for-accessibe.html), 14 February 2021
-   [FTC, Commercial Surveillance, and Overlays](https://adrianroselli.com/2022/08/ftc-commercial-surveillance-and-overlays.html), 12 August 2022
-   [‘Accessibility at the Edge’ W3C CG Is an Overlay Smoke Screen](https://adrianroselli.com/2022/09/accessibility-at-the-edge-w3c-cg-is-an-overlay-smoke-screen.html), 1 September 2022

Ethics:

-   I have a chapter on overlays in the book [Digital Accessibility Ethics: Disability Inclusion in All Things Tech](http://digitalaccessibilityethics.org/)
-   [Overlay False Claims](https://overlayfalseclaims.com/)
-   [Overlay Fact Sheet](https://overlayfactsheet.com/)