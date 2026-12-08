---
title: "How we want to make WCAG better"
source: "https://hidde.blog/wcag3-better/"
publishedDate: "2026-12-08"
category: "accessibility"
feedName: "Hidde de Vries"
---

[WCAG](https://www.w3.org/WAI/standards-guidelines/wcag/) has been the most commonly used standard for digital accessibility for years. Worldwide, regulation that requires accessibility is often regulation that points to WCAG, even if technically voluntary or indirect. Because it's used so often, many want to improve it. As part of my day job at [Logius](https://logius.nl/), I am a co-editor of [WCAG 3](https://www.w3.org/TR/wcag-3.0/), and in this post I want to share a bit about what we're trying to improve.

_This is a writeup of my talk [How we want to make WCAG better](https://www.youtube.com/watch?v=tDvdzcbo_tU), that I gave at Inclusive Design 24. A [blog post version in Dutch is available](https://developer.overheid.nl/blog/2026/11/19/wcag-beter-maken)._

![screenshot of WCAG 3 working draft September 2026](https://hidde.blog/_images/wcag3-screenshot.png)

## What's WCAG?

Most web designers and developers will be familiar with WCAG, which has been a requirement for many governments and businesses for years. Often, teams that work on websites consider it during development (which is, in my experience, the smartest way to go about it: the earlier you think about it, the better).

WCAG describes how to make web content accessible to people with disabilities. It has [four principles](https://www.w3.org/WAI/WCAG22/Understanding/intro#understanding-the-four-principles-of-accessibility), commonly referred with the acronym “POUR”. For it to be accessible, web content has to be:

-   Perceivable: content can be used with multiple senses (like a video with sound that people can hear, and subtitles and sign language interpretation that people can see);
-   Operable: the content doesn't make assumptions on how people operate their machines, you don't know if your users will operate their computer with a mouse, touch screen or keyboard, so you optimise for them all;
-   Understandable: error messages are clear and language is indicated;
-   Robust: content can be displayed and interpreted by a wide range of browsers and assistive technologies, like screenreaders.

Within WCAG, requirements are grouped under these principles. Every requirement, a success criterion, can be tested, and one can establish is a web page meets it. In [WCAG 2.2](https://www.w3.org/TR/WCAG22/) there are 55 success criteria on Level A and AA (or 56, depending on how you count).

## What's _wrong_ with WCAG 2?

WCAG 2 works remarkably well: it's 18 years old this year, and can still be applied reasonably well. It tells a lot about the accessibility of websites, what sort of issues there are, and how usable they are for users with disabilities.

At the same time, there's also plenty to improve.

### Representation

Accessibility is all about usability by people with disabilities. There are many disabilities, such as visual, auditory, and cognitive disabilities. One common complaint is that not all disabilities are equally well represented between the requirements of WCAG 2.

For instance, a relatively large proportion of requirements relates to usage of websites with screenreaders, and a relatively small proportion to the needs of users with cognitive disabilities. Testability is one explanation of this discrepancy.

### Innovation

Some say WCAG isn't keeping up with the times well, as technology changes at an immense pace. I am personally not sure about this: innovation is often temporary hype (remember [NFTs](https://en.wikipedia.org/wiki/Non-fungible_token#Issues_and_criticisms)?), and the[18 year old](https://www.w3.org/TR/WCAG20/) WCAG 2 is actually pretty usable today, probably _because_ it was written in a technology-agnostic manner.

### Hard to expand

It's relatively tricky to expand WCAG 2, due to its structure. Success Criteria are under Guidelines, Guidelines are under Principles, and Success Criteria are organised such that they are grouped by levels (A, AA en AAA), and they are numbered.

### Impact from other systems

(In)accessibility isn't only impacted by specific websites or developers, there can be all sorts of systems that impact it. For instance, a CMS often constrains what sort of output can exist, usability can depend on screenreader capabilities, and specific browser features and plug-ins can improve or decrease accessibility. In WCAG 2, these ‘external’ factors are relatively underutilised. CMSes and browsers also have their own standards: [ATAG](https://www.w3.org/WAI/standards-guidelines/atag/) and [UAAG](https://www.w3.org/WAI/standards-guidelines/uaag/).

### User manual

Another point that people make about WCAG is that it lacks a great user manual. There are [Understanding documents](https://www.w3.org/WAI/WCAG22/Understanding/) and [Techniques](https://www.w3.org/WAI/WCAG22/Techniques/), but those are often not sufficiently specific, use complex language, which can particularly affect readers who aren't native English speakers. Many create their own explanations, for instance, in the Netherlands, the NL Design System has [explanations and tests per WCAG criterion](https://nldesignsystem.nl/wcag/) (disclaimer: I worked on this), and in the United Kingdom, there is [GOV.UK's guidance on WCAG](https://www.gov.uk/service-manual/helping-people-to-use-your-service/understanding-wcag).

## How we want to improve WCAG

_Note: this section is about WCAG 3, which is in development and not final in any way: it's ready for feedback, but not for use._

W3C is developing a new version of the guidelines: [WCAG 3](https://www.w3.org/TR/wcag3/). I'm one of the editors, facilitate the subgroup on errors and generally try and contribute to guidance on policy.

There is a [public Working Draft](https://www.w3.org/TR/wcag-3.0/) that you can read and give feedback on. Note, this version is ready for comments, not for real world use (too much will still change).

What are we trying to improve and how are we addressing feedback on WCAG 2?

### Covering more disabilities

One of the central goals of WCAG 3 is to ensure more disabilities (in other words, more user needs) are covered. One way we do that is to use the [Digital Accessibility Framework](https://accessiblecommunity.org/daf/) to categorise requirements, another is to use functional performance statements, that are also in EN 301 549 (Clause 4), [the European Accessibility Act (Section VII)](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32019L0882#:~:text=Section,criteria) and [Section 508](https://digital.va.gov/section-508/checklists/functional-performance/). These help us map out how people use ICT, and what they need, and, then, whether our requirements cover those needs.

### Innovation

WCAG 3 is more compatible with innovation, by doing fewer assumptions. For instance, many requirements in WCAG 2 assume a user is on a web page. Today, many UIs aren't really web pages any more: there are all sorts of web applications, and they could be screens in native apps or kiosks, like ticket machines. In WCAG 3, requirements don't apply to a “web page” (like in WCAG 2), they apply to a “web page / view”. This construct may seem a bit convoluted, but what it helps with is applicability. Views work across more types of content, making WCAG 3 more future proof. Views are already used in [WCAG-EM 2](https://www.w3.org/TR/wcag-em-2/).

### Tools that impact content accessibility

In WCAG 3, requirements no longer describe what you should do, they describe what should be the case. The requirements are described as _outcomes_. This makes it less of an issue whether accessibility is in a website or app itself, or whether it is due to usage with specific browser, CMS, or screenreader that facilitates it. Essential to this is that it happens in a way that is “accessibility supported”: it must be in a tool that actual people are able to use and using.

For instance, imagine a browser that always draws a focus outline around the currently focused element. If such a browser was available, and a reasonable amount of people were using it, it could make sense to say: there is no need for your website or app to draw that focus outline. As focus outlines are already drawn by the tool users are using. The outcome is achieved either way: users can see where they are. _(Note, this is an example, not legal advice etc)_.

### Reorganisation

To make WCAG more extendable and to address some other issues, WCAG 3 is structured differently.

WCAG 3 no longer has Success Criteria or Principles, and the structure is less rigid. The new structure has Guidelines, and under each Guideline there are Requirements (_Core_ and _Supplemental_), _Assertions_ and _Good Practices_ (naming TBD).

![screenshot of requirement error notifications](https://hidde.blog/_images/anatomy-wcag3.webp) _A WCAG 3 requirement in the current draft: it can be “Core” or “Supplemental” , has a status (in this case: “Developing”),and links to related issues._

Requirements are outcomes that are testable, a bit like Success Criteria today. Assertions are a new type of test: they are standardised claims that organisations can publish about their accessibility. For instance, “we test with users daily” or “we use the agile scrum methodology”. If lots of organisations make the same claims in the same way, it will be easier across the industry to compare them. Governments, regulators, corporations, or procurement departments could also start requiring specific assertions to be done.

### Conformance

Another aspect that will change in WCAG 3 is how _conformance_ works: the mechanism through which we can establish whether something meets the requirements in a normative standard: For instance, for WCAG, conformance is what it means to meet WCAG. In the latest Working Draft a [new conformance model](https://www.w3.org/TR/wcag3/#conformance) was introduced, which we're currently soliciting feedback on.

## Your feedback would be appreciated

In this post, I tried to explain what we're trying to improve in WCAG 3. A [working draft](https://www.w3.org/TR/wcag3/) is available that shows what to expect, but note that a lot isn't set in stone yet. We're currently [maturing](https://www.w3.org/TR/wcag-3.0/#section-status-levels) all the content.

Should you have any thoughts of feedback, you can file that in the [`wcag3` repository on GitHub](https://github.com/w3c/wcag3/) (for very specific suggestions or concerns), or reach out to me or others in the group for questions.