---
title: "Securing internet commerce with post-quantum cryptography (PQC)"
source: "https://stripe.com/blog/pqc"
publishedDate: "2026-12-03"
category: "engineering"
feedName: "Stripe Blog"
---

Experts have long expected quantum computers to eventually weaken some widely used cryptography, including the algorithms that protect most internet traffic. Yesterday, the National Security Agency (NSA) urged organizations to [immediately accelerate their transition](https://www.nsa.gov/Press-Room/Press-Releases-Statements/Press-Release-View/Article/4662430/nsa-advises-immediate-transition-to-post-quantum-cryptography-to-protect-nation/) to post-quantum cryptography (PQC), which is designed to resist attacks by quantum computers.

These advisories reflect forward-looking cryptographic research findings, not an active attack. We have no indication of any impact on Stripe’s systems or user data. This is consistent with [another announcement](https://www.cisa.gov/news-events/news/joint-statement-recent-advances-cryptographic-and-cybersecurity-capabilities) by the US government regarding risks to cryptography, which said that “recent SI \[super intelligence\] advances do not present an immediate and widespread threat.”

Many of Stripe’s internal systems already use PQC, and we are working to expand PQC adoption across our services and partners. This applies across our products and services, including payments, treasury management, AI, and crypto. To balance the urgency of PQC migration with the reliability Stripe users expect, we’re accelerating our rollout of PQC support over the coming weeks. Stripe expects to support post-quantum key exchange algorithms for compatible clients across our customer-facing dashboard and API by December 31, 2026.

Most modern operating systems, browsers, and cryptographic libraries automatically use PQC, so these protections will apply for many users, with no changes to Stripe integrations. Integrations that rely on older or out-of-date software might need updates to support PQC.

## What you can do today

The most important action you can take is to keep your Stripe integration—including software dependencies and operating systems—current with routine software and hardware updates, and to make sure you’ve enabled automatic updates where possible. You should also make sure you are managing Stripe API keys safely, following [Stripe’s recommendations](https://docs.stripe.com/keys-best-practices).

To improve PQC readiness for your business, you can start by following [NIST’s framework](https://www.nist.gov/blogs/taking-measure/quantum-computers-may-put-internet-traffic-risk-nist-safeguarding-computers-new).

-   Take inventory of your systems, vendors, and partners. Identify what kind of cryptography they use.
-   Make sure you know how to change the systems you’ve inventoried.
-   Complete low-effort or automatic migrations as soon as you can.
-   For more challenging migrations, such as legacy systems, give yourself more time to understand and fix dependencies.
-   In general, focus on the most valuable systems first. If a system handles proprietary data or moves money, prioritize it. Ask yourself, “If this data fell into the wrong hands, how much would we care?”

We’ll track ongoing developments and keep you updated on important actions you should take to protect your business.