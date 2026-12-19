---
title: "Does accessibility reduce the cost of AI?"
source: "https://karlgroves.com/does-accessibility-reduce-the-cost-of-ai/"
publishedDate: "2026-12-18"
category: "design"
feedName: "Sidebar"
---

An AI agent can appear remarkably efficient by abandoning a transaction almost immediately.

That observation, made on page 22 of [_Accessibility and the efficiency of Artificial Intelligence_](https://accessible-eu-centre.ec.europa.eu/document/download/130e48c5-b460-475d-8a59-56524147ba16_en?filename=Accessibility+and+the+efficiency+of+Artificial+Intelligence.pdf), poses a considerable problem for the argument advanced on page 6. There, the authors estimate that an organization receiving a million automated queries a year could save €90,000 by making its web pages accessible. By the time they turn to the subject of abandonment, they have given the reader good reason to wonder what a reduction in processing costs would actually signify.

An abandoned transaction costs the agent very little. It may cost the merchant a sale. An improvement that allows the agent to finish the purchase could increase the amount of processing required and leave the merchant considerably better off.

Who, then, stands to save the €90,000? And what did the agent accomplish in the course of spending it?

These questions go to the heart of a longstanding difficulty with the business case for accessibility. The person who encounters a barrier, the party who bears the cost of overcoming it and the organization in a position to remove it can have quite different accounts of what happened.

A business records a completed purchase as a sale. That record reveals little about how much additional time a customer with a disability spent completing it, whether someone else had to help or how likely the customer is to return. Yet arguments about the revenue lost to inaccessible websites sometimes begin with the prevalence of disability in the population and treat the corresponding share of the market as an unrealized opportunity. Among the people counted as potential customers are those whose purchases the business has already recorded.

The result can be a substantial overstatement of the immediate financial loss to the business and an equally substantial understatement of the burden on the customer.

The arrival of AI agents offers an unusual opportunity to study at least one part of this problem. Software can keep a detailed account of the extra work it performs. It can record every attempt to locate a field, every request for an image and every unsuccessful submission. In many cases, the service provider can supply an itemized account of what that work cost.

That prospect makes the November 2026 report by Fundación ONCE, AMETIC and the eVIA Technology Platform, with the collaboration of Microsoft, particularly interesting. It also makes the origin of its headline figure worth examining.

## The price of a second attempt

The €90,000 begins with a question about how an AI agent reads a web page.

A browser already does much of the work of describing a page to software. It maintains an accessibility tree through which a screen reader can identify a control, announce its name and determine whether it is expanded, selected or unavailable. An AI agent can use the same information. The better the description, the less the agent may have to infer from the appearance of the page.

There is a cost to supplying that description. In [a June 2026 benchmark](https://www.johnmcalpin.com/insights/accessibility-tree-seo-agentic-web/), John McAlpin compared several ways of presenting a page from his website to Claude Sonnet 4. He estimated that the HTML occupied about 8,000 tokens, the units commonly used to bill for the information a model processes. A filtered version of the accessibility tree occupied about 15,300.

The richer description therefore had to save the agent some work before it could save anyone money. In the Fundación ONCE report, it saves the agent a second attempt at finding the information.

The authors assign the accessible page to an agent that reads the accessibility tree and finds the answer immediately. On the inaccessible page, the agent reads the HTML, fails to locate the information reliably and resorts to examining pictures of the page. The authors allow 2,000 tokens for instructions each time the agent makes an attempt.

The two routes used to calculate the web page savings in Table 11 of the report.

Work assigned to the agent

Accessible page

Inaccessible page

First attempt, including instructions

17,000

10,000

Second attempt, including instructions

—

52,000

**Total tokens per query**

**17,000**

**62,000**

The second attempt accounts for the entire economic advantage attributed to accessibility. It is also where the authors ran into trouble with their source.

McAlpin had put the cost of a single screenshot at approximately 50,000 tokens. He described one of its shortcomings as the limited coverage of content below the fold. The report’s authors consulted [Anthropic’s documentation](https://platform.claude.com/docs/en/build-with-claude/vision) and found that, under one documented configuration, a 1920 by 1080 screenshot cost about 1,560 tokens.

On page 13, they explain how they reconciled the two figures. They interpreted McAlpin’s estimate as the cost of reading a long page in its entirety, across roughly 32 screens.

The direction of that calculation matters. The number of screens came from dividing the cost the authors were trying to explain by the documented cost of one screenshot. Neither source records an agent examining 32 screens because missing headings, landmarks or accessible names prevented it from finding an answer.

From there the arithmetic is straightforward. The difference between the two routes is 45,000 tokens, a reduction of 72.6%. At the report’s assumed price of €2 per million tokens, that works out to nine cents.

The most consequential decision in the analysis comes when the authors multiply those nine cents by a million.

## How often does the agent need a second attempt?

A million queries to a website and a million occasions on which an agent has to inspect 32 screens because the website is inaccessible are very different quantities. The calculation treats them as interchangeable.

The report itself supplies a reason to expect some first attempts to succeed. Section 2.5 describes a poorly constructed page as returning an empty accessibility tree. On page 40, the authors acknowledge that the text usually remains available even when the structure is missing. A screen reader user can lose the ability to navigate by headings while every word in the section remains available to software searching for information.

The published figures make it possible to calculate how much this distinction matters. The first attempt costs 7,000 tokens less than the route assigned to the accessible page. Each visual inspection costs an additional 52,000. Dividing 7,000 by 52,000 gives the point at which the extra work cancels out the initial advantage.

**The two routes break even when about 13.5% of queries require visual inspection.** Below that frequency, the route assigned to the inaccessible page consumes fewer tokens. The full 72.6% saving requires visual inspection every time.

That threshold has no special significance outside the authors’ model. It holds the other assumptions fixed and presumes equally correct answers. Its importance is that a quantity the report never measures can reverse the conclusion.

The authors devote considerable attention to uncertainty. They vary the price of the visual inspection from 30,000 to 70,000 tokens. Even the lower figure allows for about 20 screens. Throughout the exercise, the first attempt still fails every time. The resulting claim that savings across the principal comparisons range from 59.5% to 86.3% tells readers how far the authors varied their assumptions. It gives them no reliable minimum saving.

The uncertainty travels with the €90,000 into the environmental argument. The projected savings of 9,000 kilowatt-hours of electricity and 84,600 litres of water come from that same 45,000-token difference. The authors halve the assumed electricity consumption per token and show that the percentage saved remains constant. Any factor applied equally to both sides of the calculation cancels in the percentage. Whether reading text, interpreting images and generating a transcription deserve the same factor remains an open question.

Even the conversion from electricity to water depends on where the work takes place. The report assigns 7.6 litres per kilowatt-hour to electricity generation. [Lawrence Berkeley National Laboratory](https://eta-publications.lbl.gov/sites/default/files/2024-12/lbnl-2024-united-states-data-center-energy-usage-report_1.pdf#page=57) estimated 4.52 litres for the US data center electricity mix in 2023 and documented substantial regional differences. The location of the organization publishing a website tells a reader little about the electricity supply of the facility processing an agent’s request.

## What would the publisher have to change?

The practical attraction of the report is that it offers publishers a way to reduce these costs through work they can undertake themselves. Yet much of the evidence it cites concerns decisions made by the developers of the software visiting their sites.

McAlpin’s benchmark illustrates how much control those developers have. His estimate of 15,300 tokens applied to a filtered accessibility tree. The full tree occupied about 124,500 tokens. A Markdown conversion occupied about 5,800. All three estimates came from the same page, using approximations based on characters and words. The difference between the two versions of the tree alone was more than twice the entire saving the report attributes to remediating the page.

The report also cites a 93% reduction associated with Vercel’s agent-browser. The [technical account it cites](https://blog.logrocket.com/exploring-agent-browser-ai-agents-web/) describes a tool that condenses information from the browser into compact references. A developer can improve that tool without changing a single website. A publisher deciding whether to fund accessibility work needs to know what the same tool would do before and after the work.

That distinction becomes especially important when the report turns to documents. Its 80.1% saving on processing a 100-page PDF depends on assigning the expense of visual transcription to an untagged document as well as to an image-only scan. A digitally generated PDF can lack the tags that identify its headings, tables and reading order while retaining directly extractable text. Conversely, [OpenAI’s documentation for PDF inputs](https://developers.openai.com/api/docs/guides/file-inputs) describes a workflow that supplies both text and page images to compatible models. Adding tags alone gives the publisher little assurance that the charge for processing images will disappear.

The authors’ pricing assumptions actually understate one aspect of the advantage they have modeled. Chapter 13 suggests that charging different rates for reading and writing tokens would leave the percentage saving intact. Only the expensive route includes a generated transcription. Raising the rate for those output tokens while holding the input rate fixed increases the percentage saved.

For a publisher weighing the expense of tagging a document, the more revealing calculation is the one the authors have already supplied. At their prices, the cost falls from €0.603 to €0.120. An 80.1% reduction amounts to **less than half a euro cent per page**. That saving applies when the document enters the retrieval system. Counting it again each time someone asks a question would require evidence that the system repeats the transcription.

There may be far greater value in getting the answer right. The report cites a rise in accuracy from 50% to 87% when a retrieval system changed how it divided clinical documents into passages. Following [the citation](https://arxiv.org/abs/2604.17677) back to [the original study by Gomez-Cabello and colleagues](https://pmc.ncbi.nlm.nih.gov/articles/PMC12649634/) reveals that the number of answers judged at least somewhat accurate rose from 15 to 26 out of 30. The number judged completely accurate rose from four to 15.

That is a substantial improvement by either measure. The researchers changed the software, using semantic analysis, variable passage lengths and automatically generated headings. The publisher’s question remains unanswered. How much would accuracy improve if the software stayed the same and the source documents received better markup?

## The cost of finishing the transaction

The distinction between what a publisher supplies and what an agent actually uses runs through the report’s advice on where to spend an accessibility budget.

[WebAIM’s 2025 Million study](https://webaim.org/projects/million/2025/) found about eleven images per home page missing alternative text, excluding explicitly empty alternatives. The report prices eleven separate visual analyses at 1,400 tokens apiece and eleven short descriptions at 20 tokens apiece. The difference produces the largest saving in the executive summary, 98.6%.

A description that answers an agent’s question can spare it the cost of inspecting an image. WebAIM had no occasion to count how many of those eleven images an agent would need to inspect. Nor can the [2026 finding](https://webaim.org/projects/million/) that 95.9% of home pages had detectable accessibility failures establish how many visits incur additional costs. The most prevalent failure was insufficient contrast, to which the authors assign no processing cost at all.

That categorical judgment is difficult to reconcile with the importance the report places on reading screenshots. It also illustrates the risk of the recommendation on page 16 that organizations concentrate limited budgets on seven [WCAG success criteria](https://www.w3.org/TR/WCAG22/). The authors attribute all the economic benefit to those seven and rank Name, Role, Value first. They supply no comparative measurements of individual criteria.

The omission of Error Suggestion and Redundant Entry is particularly striking in a report whose central concern is the cost of repeated attempts. Both bear directly on how much work someone may have to do to finish a form. And it is the form, the authors suggest on page 28, that offers the most persuasive case to take to a board meeting.

The case rests on an estimated 81.7% reduction in tokens and a 66.7% reduction in time. The agent using the accessible form identifies the fields, fills them in and submits the form in one step. It checks the confirmation in a second. The other agent takes six steps, including a separate visual check after each field. The authors assign six seconds to every step. The time saving follows directly from the assigned step counts. The report provides no observed completion times.

Even the allowances for reading the form deserve scrutiny. The authors reduce the size of the accessibility tree from 15,000 tokens for a content-heavy page to 400 for a simple form. They retain the full 8,000-token estimate for inspecting the code of that same form. With instructions included, this one step accounts for 38% of the cost assigned to the inaccessible transaction. The report supplies neither a measurement of the form’s code nor a record of how often missing labels forced the agent to check its work after each field.

The figure a board would have most reason to ask for appears in Table 2, where the authors describe what the report measures. It is the percentage of tasks completed successfully. The transaction comparison supplies no such figure.

That omission brings the analysis back to the abandoned transaction. For the merchant, the commercial value of a correction may lie in the orders that customers can now place. The processing charges may belong entirely to the operator of an outside agent. Even where the merchant pays both bills, the useful comparison is the total cost of all attempts divided by the number of orders completed correctly, accompanied by the completion rate. Together those measures distinguish an improvement in efficiency from a decline in the number of customers who reach the end of checkout.

Chapter 12 offers a practical way to begin. The authors recommend holding content and appearance constant, correcting the markup and repeating the same tasks. That experiment could document how often a correction prevents a visual inspection, how often it changes the outcome and what the organization actually pays. The distribution of those tasks in ordinary use would then give the annual projection a basis in observed demand. The report currently describes five million queries as a conservative estimate for a medium-sized portal, yielding €450,000 in savings, without supplying traffic data to support that choice.

The November report deserves credit for making its reasoning unusually easy to examine. It also warrants **major revision**. The €90,000 forecast should be withdrawn from the executive summary. The calculations are useful illustrations of the price of particular processing strategies. A forecast for publishers requires evidence that accessibility work changes those strategies often enough to reduce their expenditure. A return on investment requires an accounting of what the work costs.

The accessibility profession already applies a demanding standard of evidence to claims that a problem has been fixed. Practitioners reproduce the difficulty, identify its cause, make a correction and verify that the person affected can complete the task. The financial claims made on behalf of that work deserve the same care.

A completed sale can conceal the effort a customer expended to overcome a barrier. An inexpensive visit can conceal a sale lost to that barrier. In both cases, the figure in the accounts acquires meaning only after someone establishes what happened to the customer.