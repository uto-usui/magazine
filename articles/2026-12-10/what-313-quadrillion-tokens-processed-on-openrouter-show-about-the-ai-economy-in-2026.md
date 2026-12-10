---
title: "What 3.13 quadrillion tokens processed on OpenRouter show about the AI economy in 2026"
source: "https://stripe.com/blog/analyzing-quadrillions-of-tokens-processed-on-openrouter-2026"
publishedDate: "2026-12-08"
category: "engineering"
feedName: "Stripe Blog"
---

The economic potential for AI will depend on how efficiently businesses can use limited computing resources. As with financial capital, companies have to weigh the cost and return of every unit. How valuable is this task? Which model can best handle it? Who will pay, and when? New models and price changes mean businesses keep revisiting these decisions.

To help businesses navigate the cost-and-value trade-offs, today OpenRouter (which was [acquired by Stripe](https://lnkd.in/p/gqP-fHBq) in November) released a new report on [the state of AI in 2026](https://openrouter.ai/state-of-ai/2026). We analyzed 3.13 quadrillion tokens used across 209 billion requests from December 2025 through November 30, 2026 to track which models people used, what they used them for, and how token prices changed.

Here are three of the biggest trends from the report. 

## Agentic share of token use more than quadrupled 

OpenRouter processed 250 trillion tokens in the last full week of November 2026, up from 5.4 trillion in the first week of December 2025. As usage grew, patterns changed. Agentic API keys accounted for 19% of tokens in December 2025. On February 6, 2026, agentic API keys overtook human API keys in token use for the first time. In November 2026, agentic API keys were sending 79% of tokens used on OpenRouter.

 ![Blog > OpenRouter learnings 2026 > Inline image 1](https://images.stripeassets.com/fzn2n1nzq965/5CcuPvESpzVLMUNR3xUQa3/e63c6ff78635d024448e93ed1b53d2d4/agentic-tokens-2.png?w=1616&q=80)

We distinguish agent and human traffic by how an API key is used. We give every API key with classified traffic a score from zero to one across a weighted seven-signal classifier. These signals include tool-call rate, time gap between requests, turns per request, and average input tools. Keys that score 0.5 or higher are agentic, keys below 0.25 are human, and the rest are mixed. It’s worth noting these labels describe how a key behaves, not specifically who or what is behind it. A person could be closely supervising an agentic key, for example.

Agents are using more tokens in part because developers can now hand them more work. As models get better at planning and using tools, a developer can ask a coding agent to fix a bug rather than just explain how to fix it. The agent can inspect the relevant files, make a change, and run tests before reporting back to the human.

Agents also call a model many times to finish one task, using a number of different tools along the way. In doing so, they end up rereading their own work dozens or even hundreds of times. In October 2026, the average agentic request carried 86,200 tokens, compared with about 3,500 for API keys that we classify as human. 

## The average price per million paid tokens decreased from $0.88 to $0.14

From the first full week of January 2026 to the week of November 23, 2026, the average price per million paid tokens on OpenRouter fell 84%, from $0.88 to $0.14.

 ![Blog > OpenRouter learnings 2026 > Inline image 2](https://images.stripeassets.com/fzn2n1nzq965/64PH5GxDeVFljOjqF4ay8Z/71c277469386bfab34cb663fe1298983/updated-price-image.png?w=1616&q=80)

While some AI labs did release cheaper successor models—Haiku 4.5 to Haiku 5.5 decreased 85% at a constant token mix, for example—lower prices explain only a small part of the decline on OpenRouter. The biggest drivers were how models were used: 

-   **More paid input tokens were served from cache.** When an agent sends the same instructions across multiple requests, the token provider can reuse work it’s already done via caching instead of processing those instructions from scratch each time. The share of paid input tokens served from cache rose from 28% to 85%. Because cached input costs significantly less than a novel prompt, this shift was the single biggest reason why token price decreased.
-   **More traffic went to cheaper open-weight models.** Between early January 2026 and late November 2026, paid open-weight tokens increased 123x, compared to 15x growth for closed-weight models. Paid spend followed the same direction on a smaller scale, growing 26x for open-weight models and more than 6x for closed-weight. Open-weight models started at a lower price and grew about 8x faster in volume than closed-weight models, so the shift of traffic toward them pulled the platform average down faster.
-   **Agent traffic shifted the mix toward input tokens.** Across all paid traffic on OpenRouter, the ratio of input to output tokens roughly quadrupled, from 11.5 in early January 2026 to 45.7 by late November 2026. Agentic keys drove nearly the entirety of this change. Because the tokens that models generate (output tokens) cost several times more than the tokens they receive (input tokens), a smaller share of output helped decrease the customers’ blended price.

## Model mix grew 27% among the most multi-model AI startups 

Using models from several labs is typical on OpenRouter, for startups and enterprises alike. In October 2026, the median startup used four models from three labs, while the median enterprise used three models from two labs.

For the top 10th of AI startups and enterprises (the 90th percentile) based on the number of models used, this pattern is more pronounced. By November 2026, the top 10th of AI startups were routing across 19 models and eight labs in a single month, up from 15 models and seven labs in January 2026. The top 10th of enterprises saw a similar increase, from 14 models to 18.

 ![Blog > OpenRouter learnings 2026 > Inline image 3](https://images.stripeassets.com/fzn2n1nzq965/010jDlWGyoajBWopAMnqoP/006f69638bfd9ec110fd18db6ee17336/multi-model.png?w=1616&q=80)

One possibility is that businesses are testing new models on a task-by-task basis. OpenRouter gives them access to models from different labs through a single API, so companies try a cheaper model for a basic task or a more expensive one for a harder problem—without changing the model that handles most of their traffic.

This hub-and-spoke approach, where one model serves as the “daily driver” and others are used for specific workloads, applies to about 60% of the organizations on OpenRouter today.

For more trends shaping agentic workloads, token pricing, and model adoption, read [OpenRouter’s full report](https://openrouter.ai/state-of-ai/2026). And if you need a model gateway, [contact us](https://openrouter.ai/enterprise/form?ref=nav).