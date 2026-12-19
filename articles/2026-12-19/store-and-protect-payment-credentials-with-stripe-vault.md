---
title: "Store and protect payment credentials with Stripe Vault"
source: "https://stripe.com/blog/introducing-stripe-vault"
publishedDate: "2026-12-18"
category: "engineering"
feedName: "Stripe Blog"
---

Every transaction involves a payment credential that needs to be collected, stored, provisioned, and protected. Building systems to securely manage a customer’s raw card number widens your exposure and increases your security and compliance overhead. Agentic commerce makes vaulting harder: agents need a specific credential for card transactions, an agentic token, that lets them pay on a buyer’s behalf and tells the network that an agent is initiating the purchase.

Today, we’re introducing [Stripe Vault](https://docs.stripe.com/payments/vault), which extends our payments infrastructure to every transaction—human or agentic—whether you process them on Stripe or another processor. Stripe has more than a decade of experience operating a vault, which lets you reduce the PCI burden by keeping sensitive card credentials in Stripe. We’ve vaulted more than 12 billion card network tokens as a PCI Level 1 service provider.

Stripe Vault has built-in support for network tokens for the largest networks, such as Visa and Mastercard, and automatically keeps card credentials up-to-date to help increase acceptance rates. It works with other Stripe products to help you collect, store, and optimize payments with one provider. You can use [Stripe Checkout](https://stripe.com/checkout) to securely collect payment credentials, Vault to store them, and [Stripe Authorization Boost](https://stripe.com/authorization-boost) to help increase acceptance rates by 3.8% on average and lower costs by up to 3.3% for businesses on custom interchange pricing.

Storing cards with Vault doesn’t lock you into Stripe processing: if you want to add processors or migrate your payments, Stripe can [transfer eligible saved card data](https://docs.stripe.com/get-started/data-migrations/pan-export) to another PCI DSS Level 1 provider.

## Enable agents to store and use payment credentials 

If you’re an agent developer, Vault lets you build your own payment experience for agents while Stripe handles sensitive card credentials and connects to the card networks by [provisioning agentic tokens and single-use cryptograms](https://docs.stripe.com/agentic-commerce/concepts/agentic-tokens). With one set of API calls, your agent can provision agentic tokens across Visa and Mastercard, with more networks coming soon. Stripe fully supports the connections to Visa Intelligent Commerce and Mastercard Agent Pay.

You can build a custom payment experience for your agent on top of Vault by adding [Link’s wallet for agents](https://link.com/agents), [card issuing](https://docs.stripe.com/issuing/agents), and [balances](https://support.link.com/topics/link-balance). The agent can complete a purchase on behalf of your customer without ever handling the raw card number. The agent passes the token and associated cryptogram to the seller, the card network recognizes the purchase as agent-initiated, and the seller processes the transaction. 

## Increase payments flexibility by using cards stored on Stripe with any payment processor 

If your business uses multiple payment processors, your customers’ cards are typically stored across multiple vaults. That means each copy of the customer’s card has to be vaulted and updated separately when a card expires or is reissued. 

Stripe Vault streamlines this by allowing you to send your stored credentials in Stripe to third-party payment processors. Stripe keeps the credentials current with card updates and can forward them to the third parties you use, so you only need to update each card once, in one place, minimizing operations and costs.

To learn more about how to store and protect payment credentials with Vault, [read our docs](https://docs.stripe.com/payments/vault).