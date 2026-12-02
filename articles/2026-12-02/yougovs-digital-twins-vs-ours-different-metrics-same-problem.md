---
title: "YouGov’s Digital Twins vs. Ours: Different Metrics, Same Problem"
source: "https://measuringu.com/yougov-digital-twins-same-metrics-same-problem/"
publishedDate: "2026-12-01"
category: "ux-research"
feedName: "MeasuringU"
author: "Jeff Sauro, PhD • Lucas Plabst, PhD • Jim Lewis, PhD"
---

[![Feature image](data:image/svg+xml;base64,PHN2ZyB4bWxucz0naHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmcnIHZpZXdCb3g9JzAgMCAzMDAgMTY5Jz48L3N2Zz4=)](https://measuringu.com/wp-content/uploads/2026/11/120126-FeatureImage-1-scaled.jpg)Who wants to take the U out of UX? Or take the public out of public opinion polling? Sounds like an odd thing to do.

But we get it. Recruiting participants for market and UX research is expensive and time-consuming. For hard-to-find audiences (think surgeons, IT decision makers, C-Suite executives, or niche product owners), it can be close to impossible. If AI could stand in for those people, studies that currently take weeks could take only hours.

Vendors are making the same pitch to market researchers and pollsters: synthetic respondents that answer in minutes at a fraction of the cost.

But a substitute is only as good as how closely it matches the real thing. For decades, margarine made with partially hydrogenated oils was promoted as a heart-healthy replacement for butter. It looked like butter, spread like butter, and cost less than butter. It also turned out to be loaded with trans fats, which raised the risk of the very heart disease it was supposed to help prevent. A substitute that looks right but systematically distorts what it replaces can leave you worse off than no substitute at all.

That’s why we’ve been testing digital twins against the real people they’re modeled on.

In our [two digital twin studies](https://measuringu.com/digital-twins-systematically-overestimated-business-software-sus-scores/), twins overestimated [SUS](https://measuringu.com/10-things-sus/) scores by 4 to 11 points. Pew Research Center [found an average error of 12 percentage points](https://www.pewresearch.org/wp-content/uploads/sites/20/2026/09/pl_2026.09.30_silicon-samples_report.pdf). So, when a new white paper from YouGov came out, we were interested in their findings ([Dan, Rivers, & Costello, 2025](https://commercial.yougov.com/rs/464-VHH-988/images/2026-11-Global-Digital-Twins-Report.pdf)). YouGov is one of the largest polling and online panel companies, with [more than 30 million registered panel members](https://yougov.com/en-us/business/panel) whose answers feed its polls, brand tracking, and client research. Its white paper reported that **its digital twins came within one point of their human’s rating 90% of the time.**

That sounds a lot better than our results. An accuracy of 90% is good, right? Are YouGov’s twins really better than ours, or do they measure accuracy differently? We read YouGov’s 59-page white paper and then applied its metrics to our own data. Before we get into it, we want to applaud YouGov for publishing its methods, questions, and results in enough detail for others to check them. Most vendors selling synthetic users don’t.

## YouGov’s Digital Twins: Lots of Input

YouGov built their digital twins using the AI simulation company OriginalVoices with data from YouGov panelists. For its second validation study, YouGov built twins for 1,008 ID-verified, highly engaged panelists. Each twin was built from 200+ profiling questions plus the person’s ratings of more than 4,000 entities (brands, celebrities, TV shows, places, and books) collected over 20 days. Of the 1,008 panelists, 693 (69%) completed the validation within 48 hours. The [white paper](https://commercial.yougov.com/rs/464-VHH-988/images/2026-11-Global-Digital-Twins-Report.pdf) has the full details.

YouGov used the same holdout approach we used with the SUS: keep some answers out of what the twins see, then have the twins predict them. We held out a questionnaire (the ten SUS items). YouGov held out 122 of the entities (including all fiction books) and had the twins predict how each person would rate them. The difference is subtle but important. Every entity was rated with the same question and five-point scale (“Strongly negative” to “Strongly positive”), so YouGov’s twins were predicting new answers to a question they had seen thousands of times. Our twins never saw anyone’s SUS responses.

YouGov also tried an interesting approach for open-ended questions. Rather than compare the twin’s text with the person’s, YouGov showed each panelist their twin’s answer as coming from “someone else” and asked how well it represented their own opinion (very well, somewhat well, a little, or not at all).

## YouGov’s Findings: About the Same Output

The headline results came from the held-out ratings, on a five-point scale from “Strongly negative” to “Strongly positive” (Table 1).

Held-out ratings

Twins with ratings data

Twins with profiling only

Exact match with their human

58%

38%

Within ±1 point

90%

78%

Mean absolute error (scale points)

0.51

0.85

**Table 1:** YouGov’s twin accuracy on 122 held-out entities (excluding “Have not heard of”).

The other results were more modest. Exact agreement on 16 closed-ended technology questions ranged from 32% to 91%. For the open-ended questions, between 64% and 87% of panelists said their twin’s answer described them “very” or “somewhat” well, and agreement tracked the twin’s confidence (81% for high-confidence answers vs. 67% for low).

We like the open-ended approach, but two things are needed to interpret it. First, a control: YouGov didn’t show panelists answers from other people’s twins, so we can’t tell how much of the agreement reflects the individual and how much reflects plausible, generic answers. (YouGov’s example of a twin’s answer about what frustrates people with technology was “When it changes things without asking.” Who wouldn’t agree with that?) Second, a human benchmark: YouGov hasn’t yet measured how consistently people give the same answers twice (test-retest), though it plans to. And as with other vendor studies, YouGov sells the product, and OriginalVoices assisted with the research.

## Why 90% Within One Point Isn’t as Good as It Sounds

When we looked closely at the headline number, two issues stood out.

**Within one point is generous.** If two people picked answers at random on a five-point scale, there would be 25 equally likely pairs of answers (5 × 5). Five of those pairs are exact matches, and eight are one point apart (1 and 2, 2 and 1, 2 and 3, and so on). So, 13 of 25, or 52%, are within one point. Random answers start at 52%, not 0%.

The percentage gets even higher than random with carefully chosen constant guesses (i.e., [constant model](https://ds100.org/fa23-course-notes/constant_model_loss_transformations/loss_transformations.html)). We know that responses to rating scales [tend to be skewed](https://measuringu.com/do-people-use-all-response-options/). For positive-tone SUS items, ratings of 3–5 are much more common than 1–2; for negative-tone SUS items, ratings of 1–3 are more likely than 4–5. If we ignored all other data and always gave a positive-tone item a 4 and a negative-tone item a 2 (constant guesses), then most human responses would be within one point of the chosen constant. For example, when we examined the distributions of the UX-Lite Ease rating (which is the same as the third SUS item) across three surveys with _n_ = 975, 31 of the responses were 1–2 while 944 were 3–5. Always selecting 4 would be within one point of 97% of responses.

Furthermore, a one-point difference on a five-point scale is 25% of the scale’s length. Applied to the SUS, this is equivalent to checking if scores are within 25 SUS points, a very low bar for accuracy. In our studies of the [variability of five-point scales in our UX data](https://measuringu.com/how-variable-are-ux-rating-scales-data-from-100000-responses/), this is a typical standard deviation, so although this is framed in a way that minimizes the difference in correspondence, being one point away on a five-point scale is not trivial.

**Responses bunch up.** Real ratings aren’t random. Only 9% of YouGov’s ratings were negative. A “twin” that ignored the person and always answered “Slightly positive” would be within one point 91% of the time, slightly better than the twins’ 90%. Exact match is where the twins did better (58% versus about 26%).

UX ratings tend to cluster even more. In three of our SUPR-Q studies, [86% of participants chose 4 or 5](https://measuringu.com/do-people-use-all-response-options/) on the five-point UX-Lite Ease item. In our two digital twin studies, 81% of chatbot SUS item responses and 65% of business software responses fell in the two most favorable options. When most people pick the same two options, landing within one point is easy.

**Different scoring rules flattered different results.** For distributions, YouGov averaged each twin’s probabilities across response options, which naturally spreads answers out. When YouGov used each twin’s single most likely answer (its Figure 2), the twins were off by 10 to 25 points on attitudes such as concern about AI taking jobs. Those are Pew-sized errors.

## Applying YouGov’s Metrics to Our Data

We were intrigued by YouGov’s results but weren’t sure how to compare them with ours. Our articles reported errors as differences in SUS scores on a 0–100 scale, while YouGov reported agreement on individual five-point items. Yet YouGov’s per-item error (a mean absolute error of 0.51 points) wasn’t far from ours (0.57 to 0.69 points).

So, as shown in Table 2, we went back to the item-level data from both of our studies and computed YouGov’s metrics on each twin’s answers to the ten SUS items: 420 participants who rated AI chatbots (ChatGPT, Claude, Gemini, Grok) and 289 who rated business software (GitHub to Slack). We built our twins with much less detail than YouGov used. Claude Sonnet 5 wrote a persona of up to 700 words from each person’s answers to one survey (27 to 68 questions). No proprietary platform with a fancy name, no 4,000 ratings. Our constant guesses were 4 for positive-tone SUS items and 2 for negative-tone SUS items.

Metric

YouGov

MU AI chatbots

MU business software

Pew

Twins: exact match

58%

54% to 56%

48%

55%

Twins: within ±1

90%

91%

87% to 88%

Not reported

Twins: mean absolute error (scale points)

0.51

0.57 to 0.58

0.68 to 0.69

Not reported

Twins: distribution error (points per option)

5

8

8

12

Constant guess: exact match

about 26%

35%

34%

Not tested

Constant guess: within ±1

about 91%

93%

86%

Not tested

Someone else’s twin: exact match

Not tested

41% to 42%

35%

Not tested

**Table 2:** YouGov’s metrics applied to our twins’ SUS item responses, with Pew’s study for comparison (ranges are summary and full twins). Distribution error = the average difference between twins and humans in the percentage choosing each response option. Constant guess = “Slightly positive” for YouGov; agree (4) with positive SUS items and disagree (2) with negative items for ours. Pew reported a person-level exact match rate of about 55% in its methodology for an early GPT-5.1 test configuration with two- and three-option questions (easier to match, _n_ = 237), but it did not report person-level agreement for its final twins.

By YouGov’s metric, our twins look just as good: 91% within one point for chatbots and 87% to 88% for business software. If we had led with that, our articles would have sounded a lot more optimistic.

But in all three datasets, a guess that ignores the person entirely did as well or better. For our chatbots, the constant guess beat the twins (93% vs. 91%, a statistically significant difference). Within one point mostly measures how bunched up the responses are, not how well the twins know their humans. Exact match is more revealing: our twins beat the constant guess by 14 to 20 points and someone else’s twin by about 13 points. That’s the part that comes from knowing the individual, and it’s modest.

Pew didn’t report person-level agreement, but all three studies can be compared on distribution error. Our twins were off by about 8 points per option, close to Pew’s 12. YouGov’s lower error of 5 points benefits from averaging each twin’s probabilities across response options; ours used each twin’s actual answers, as Pew did.

### Our twins passed the YouGov test but still produced unacceptable SUS errors

Table 3 shows how our twins matched the YouGov headline of having about 90% of ratings within one point of the matching human rating. When our twins missed an item, they usually missed by one point, but mostly in the favorable direction (60% to 79% of misses). Those small, consistent misses added up across the ten items. The business software twins that were within one point on 88% of items were within ten SUS points of their human only about half the time. These same twins misleadingly moved GitHub’s grade from a human grade of D to an AI-estimated grade of B ([curved grading scale for the SUS](https://measuringu.com/interpret-sus-score/)).

Same twins, scored on the SUS

AI chatbots

Business software

Item-level within ±1

91%

87% to 88%

Mean SUS error (twin − human)

+4.4 to +6.8

+10.8 to +10.7

Twin within ±10 SUS points of human

63%

50% to 53%

Twin higher than human

59% to 65%

76% to 80%

**Table 3:** The same twins at the SUS level. When there are two numbers, the first refers to our summary twin and the second to our full twin. When there is one number, the value is the same for both twin types.

What stands out is how little the extra data and branding bought. YouGov’s twins had thousands of ratings per person on a proprietary platform. Ours had a short persona built on some standard LLM prompting and APIs. Yet YouGov’s exact match was only a few points higher (58% vs. 54% to 56% for our chatbots), and all three studies found systematic, not random, errors.

## Summary and Discussion

**YouGov’s numbers sound good, and so do ours when using their metric. However…** On YouGov’s headline metric, our twins were within one point 87% to 91% of the time (YouGov: 90%). Yet those same twins inflated SUS scores by up to 11 points and shifted grades by up to two letters. A metric that can’t distinguish those results from accurate ones won’t tell stakeholders what they need to know.

**“Within one point” measures the scale more than the twin.** On five-point scales where responses bunch up, a constant guess matched or beat the twins in both YouGov’s data and ours. Any claim of twin accuracy needs a baseline.

**The branded twins aren’t doing much better than LLM prompting.** Twins built from 4,000+ ratings performed only slightly better than ours, built from one survey and a persona. At least YouGov was transparent enough for us to check.

**Small, systematic misses add up.** Being off by one point on most five-point items isn’t that great to begin with, and it’s problematic when the misses all go the same way. For example, across ten items in our research on the UX of business software products, digital twin SUS ratings misrepresented a D product as a B (on the curved SUS grading scale).

**We still need a human benchmark.** We haven’t found reports on how consistently the same people give the same ratings over time. If people match their own earlier answers only 60% of the time, 58% exact agreement looks good; if they match 85% of the time, it doesn’t. We’ve collected test-retest data in several MeasuringU studies and will report it in an upcoming article.

**Bottom line:** YouGov’s 90% sounds far better than the ten-point errors we reported. But applied to our data, YouGov’s metric gives our twins the same score for being within one point, and our twins still made unacceptable errors. The accuracy wasn’t different; the metric was. For now, digital twins, branded or not, still aren’t accurate enough to replace the people they’re modeled on.