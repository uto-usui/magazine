---
title: "How ResearchOps teams should govern synthetic and AI-Assisted research"
source: "https://medium.com/researchops-community/how-researchops-teams-should-govern-synthetic-and-ai-assisted-research-9b94f64f3181"
publishedDate: "2026-12-16"
category: "ux-research"
feedName: "ResearchOps Community"
author: "Venkat R Chandra"
---

> **Note:** Full content could not be retrieved. [Read the original article](https://medium.com/researchops-community/how-researchops-teams-should-govern-synthetic-and-ai-assisted-research-9b94f64f3181)

AI is moving into research the way it is moving into every other function. Most of the debate is about whether the tools work. Less attention goes to who decides how they are used, and that is where ResearchOps comes in.

Research teams are already experimenting with AI in three areas. In a 2026 [User Interviews](https://www.userinterviews.com/state-of-synthetic-users-report) survey of 150 researchers, about 80% said they use AI tools regularly in their research, and 8% already use synthetic users, with another 21% having tried them. Some use synthetic respondents, which means a language model answers survey or interview questions as if it were a real customer. Others let an AI moderate interviews. Still others use AI to code transcripts and to summarize findings. These tools often appear through researchers or vendor trials before anyone in research operations has written rules about them.

That gap belongs to ResearchOps. Deciding which methods are allowed, who approves them, what gets disclosed and how participant data is handled are operational questions.

### Where I am coming from

I should say up front that I have a stake in this. I’m Chairman of PulseLake, where we build the kinds of research tools this article asks ResearchOps teams to govern. Building them puts the governance questions in front of me early: what a synthetic result can honestly claim, what a buyer needs to know about how it was produced and when it should not be used at all. I have tried to write this from the buyer’s side of the table. The recommendations do not depend on any particular product.

### What the evidence says

The research on synthetic respondents points in two directions. Early work by [Argyle and colleagues](https://arxiv.org/abs/2209.06899) was optimistic: GPT‑3, conditioned on real US survey backstories, produced “silicon samples” that tracked human responses closely.

Later studies found serious limits. In a 3,200-participant study published in _Nature Machine Intelligence_, [Wang, Morgenstern and Dickerson](https://doi.org/10.1038/s42256-025-00986-z) found that models misrepresent and flatten demographic groups. Other researchers found that models [stay misaligned with US groups even when explicitly steered toward them](https://arxiv.org/abs/2303.17548), and that [their answers shift with the order and labels of the response options](https://arxiv.org/abs/2306.07951).

Newer models may not close the gap. A July 2026 benchmark by [Chen, Zhu and Zheng](https://arxiv.org/html/2607.26348v1), still under peer review, found that no model beat a simple demographic baseline at predicting individuals, and that models exaggerate differences between groups, the opposite of flattening. Its authors add that “neither failure is remedied by a larger, more capable model.”

AI moderation and AI-assisted analysis have more support, within limits. A small study by [Wuttke and colleagues](https://arxiv.org/abs/2410.01824), run only with university students, found AI interviewers produced data of comparable quality to human interviewers. For analysis, [Chew and colleagues](https://arxiv.org/abs/2306.14924) found GPT‑3.5 often matched human coders on deductive coding, and [Ziems and colleagues](https://arxiv.org/abs/2305.03514) concluded that LLMs can work as annotators alongside human teams.

The professional bodies have started writing rules. ESOMAR’s [revised 2025 Code](https://community.esomar.org/uploads/public/knowledge-and-standards/codes-and-guidelines/ICCESOMAR-International-Code_English.pdf) adds definitions and responsibilities for AI, synthetic data and synthetic personas, according to its [June 2025 announcement](https://www.mrweb.com/drno/news38456.htm). MRS updated its [AI guidance](https://www.mrs.org.uk/standards/guidance-on-using-ai-and-related-technologies) in April 2025. A 2024 Insights Association [Code in Action article](https://www.insightsassociation.org/News/Articles/ArticleID/1430/IA-39-s-Code-In-Action-Synthetic-Participants-in-Market-Research) called synthetic participants experimental, and an [MRS council paper](https://www.mrs.org.uk/pdf/MRS_AISyntheticData_AIACouncil.pdf) notes that “no widely accepted benchmarks exist for evaluating synthetic data accuracy.”

Put together, a ResearchOps team cannot treat these three uses as one category. They carry different levels of risk, and the rules should reflect that.

### Policy: classify by what the output’s used for

The simplest workable policy sorts AI use by what the output will support. One tier covers exploration, such as drafting discussion guides, generating hypotheses or stress‑testing a questionnaire before fieldwork. A second tier covers decision support, where AI‑produced material informs a choice with human evidence. A third tier covers any use that presents AI output as evidence about what real people think or do.

![Three stacked tiers with stricter rules as the stakes rise: exploration at the bottom, decision support in the middle, and evidence about real people at the top.](https://cdn-images-1.medium.com/max/1024/1*VMXqEix2DD2scIx2b1nd2g.png)

_Three tiers of AI use, sorted by what the output supports._

The third tier needs the strictest rules. The [Insights Association’s guidance](https://www.insightsassociation.org/News-Updates/Articles/ArticleID/2614/Code-in-Action-Synthetic-Data-Revisited) is an anchor here:

> synthetic data “should not be presented as equivalent to observed human responses without appropriate validation.”

### Approval steps

Someone has to approve an AI method before it reaches a stakeholder deck and the approval should cover more than cost and speed. Ask the provider how outputs are generated, what data they are based on and what validation exists. Ask whether results stay stable across model versions. The [](https://www.insightsassociation.org/News/Articles/ArticleID/1430/IA-39-s-Code-In-Action-Synthetic-Participants-in-Market-Research)[Insights Association Code](https://www.insightsassociation.org/About-Us/Code-of-Standards) puts this responsibility on the researcher: “When using new and emerging research practices, researchers must ensure that the underlying principles are methodologically sound.” A ResearchOps team can turn that sentence into a short intake form. Every new AI method then gets the same questions before anyone uses it.

The same principle applies inside a study. One option is to block a synthetic study until the person commissioning it has approved every persona or cohort filter and every question with its response options. That is the rule I chose for my own platform. Approval at the start is cheaper than arguing about a result at the end. It leaves a record of who agreed to what.

Other teams draw the line elsewhere. Some vet the provider once, at procurement, using ESOMAR’s [20 Questions for buyers of AI-based services](https://aithority.com/machine-learning/esomar-launches-20-questions-to-help-buyers-of-ai-based-services-for-market-research/). Others treat synthetic output as hypotheses to test with real people, as [Nielsen Norman Group recommends](https://www.nngroup.com/articles/synthetic-users/), rather than approving each study. Many have no rule at all: in the same [User Interviews survey](https://www.userinterviews.com/state-of-synthetic-users-report), nearly 63% of researchers said their organization had no stance on synthetic users. Approving each study suits the third tier. It may be too heavy for exploration.

### Disclosure to stakeholders

Disclosure has two audiences. The first audience is the people who use findings. A [2026 Insights Association Code in Action article](https://www.insightsassociation.org/News-Updates/Articles/ArticleID/2614/Code-in-Action-Synthetic-Data-Revisited) says synthetic participants “should be fully disclosed to research buyers and stakeholders.” It also says findings should state whether findings are based on “Human participants,” “Synthetic participants or digital twins,” or “A combination of both.” The [MRS AIA Council](https://www.mrs.org.uk/pdf/MRS_AISyntheticData_AIACouncil.pdf) adds that organizations “should disclose how synthetic data is created, what real-world data it is based on.” [MRS guidance](https://www.mrs.org.uk/pdf/AI+RelatedTechnologies_MRSGuidance.pdf) goes further for its members: practitioners “must record and communicate to clients, which research outputs are generated by AI and related technologies (including synthetic data) and those due to human insight.” A ResearchOps team can make this a required label on every report and repository entry.

The second audience is participants. Where an AI moderates an interview, participants should know that an AI is moderating. The current [Insights Association Code](https://www.insightsassociation.org/About-Us/Code-of-Standards) requires researchers to tell participants at the start of the research when an AI avatar or chatbot that could be mistaken for a human is collecting their data. In the EU, [Article 50 of the AI Act](https://artificialintelligenceact.eu/article/50/) requires providers to design AI systems that interact with people so that “the natural persons concerned are informed that they are interacting with an AI system.” That obligation has applied since August 2, 2026. The EU’s AI Omnibus [postponed only a different part of Article 50](https://fpf.org/blog/the-ai-act-implementation-timeline-what-changes-under-the-ai-omnibus/), the rules on marking AI-generated content. Check with your legal team how this applies to your setup. Disclosing anyway is a sound default.

The wording of results matters as much as the label. When we built simulation features we decided that the output of simulation features should be described as “a plausible trajectory, not a certain forecast.” We also decided that audience-response lenses should never be described as measured brains or survey respondents.

### Validation against human data

MRS guidance says practitioners “[must be able to demonstrate the validity](https://www.mrs.org.uk/pdf/AI+RelatedTechnologies_MRSGuidance.pdf) of research insights, conclusions and recommendations generated using AI and related technologies.” The AIA Council paper is more specific about behavioural models: synthetic data is “[useful for preliminary testing but should always be validated against real-world data](https://www.mrs.org.uk/pdf/MRS_AISyntheticData_AIACouncil.pdf).” In practice that means running a synthetic study alongside a human study on a question where human answers already exist. Then compare the distributions and more importantly compare the subgroups. Subgroups are where several of the studies above found problems. Repeat the check whenever the provider changes models and test whether answer order or question wording shifts the results.

On the build side we chose to ground personas in real datasets wherever possible. Before anyone approves a study, the person approving the synthetic study sees how many real records match each synthetic persona, how the sample is split and any warnings. A buyer should ask any provider for the same information.

For AI-assisted analysis hold back a sample of transcripts that human researchers code independently and compare. Codes where the model and the humans disagree need human coding until the gap closes.

### Consent and data handling

Using participant data to build synthetic personas or sending recordings to an AI service for analysis can count as a new use of that data. The [Insights Association Code](https://www.insightsassociation.org/About-Us/Code-of-Standards) requires researchers to “obtain consent from the research subject before using his/her data in a manner that is materially different from what the research subject has agreed.” MRS guidance is explicit that practitioners “[must obtain participant consent for any personal data used to enhance AI and related technologies, including in the creation of synthetic data models](https://www.mrs.org.uk/pdf/AI+RelatedTechnologies_MRSGuidance.pdf).”

ResearchOps teams own the consent templates, so this is where the change happens:

> review whether current consent covers AI processing and treat any AI service that receives participant data like any other data processor, with the same privacy and security review.

### Documenting AI use in each study

I used to work in enterprise resource planning (ERP) transformation consulting at a Big Four firm. I also handled data infrastructure. In ERP systems every change is versioned, approved and auditable because a finance process that cannot show who changed what cannot be trusted during an audit. AI-assisted research needs the same record. For each study, record the model and its version, the prompts or persona specifications, the validation results and who approved the method. Without that record nobody can explain a result six months later after the model has changed and the original setup is gone.

We applied the same thinking to AI-assisted analysis. In our process assessment work the AI will never fabricate, summarize in place of or silently rewrite what a respondent said. AI interpretations stay marked as proposed until an administrator approves them and rejected interpretations stay on record. Reopening a completed session keeps the original version. That is change control applied to research evidence.

**Where to start**

Perhaps your team does not use synthetic users. Do you know whether other researchers in your organization do? Ask every researcher which AI tools they used in the last quarter, on which studies and for which of the three uses. You may find AI already in use in places nobody approved. That list is the scope for the first version of the policy.

[_Venkat Chandra_](https://www.linkedin.com/in/venkatrchandra/) _is a former EY and Deloitte executive with more than two decades of experience in consulting and business transformation. He has worked extensively with private equity firms and their portfolio companies to identify opportunities for growth, improve operations, and put those plans into practice. He is Chairman of_ [_PulseLake_](https://www.pulselake.co/)_, a research platform built to rethink how teams design studies, gather evidence, and make sense of what they learn._

![](https://medium.com/_/stat?event=post.clientViewed&referrerSource=full_rss&postId=9b94f64f3181)

* * *

[How ResearchOps teams should govern synthetic and AI-Assisted research](https://medium.com/researchops-community/how-researchops-teams-should-govern-synthetic-and-ai-assisted-research-9b94f64f3181) was originally published in [ResearchOps Community](https://medium.com/researchops-community) on Medium, where people are continuing the conversation by highlighting and responding to this story.