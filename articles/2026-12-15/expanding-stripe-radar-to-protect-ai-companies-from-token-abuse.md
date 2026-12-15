---
title: "Expanding Stripe Radar to protect AI companies from token abuse "
source: "https://stripe.com/blog/expanding-stripe-radar-to-protect-ai-companies-from-token-abuse"
publishedDate: "2026-12-14"
category: "engineering"
feedName: "Stripe Blog"
---

AI companies are increasingly facing more sophisticated types of fraud and abuse. In particular, the resale market for compute has matured and become more organized. Fraudulent actors collect free AI credits across multiple accounts or leave usage charges unpaid, then sell access to buyers looking for lower prices, the ability to use models unavailable in their countries, or outputs to train competing models.

AI companies can’t prevent this type of token abuse by evaluating payments alone. They also need to identify suspicious activity at sign-up, recognize repeat abusers across accounts, and identify customers who don’t intend to pay as usage grows. 

We expanded [Stripe Radar](https://stripe.com/radar), our AI-powered fraud prevention product, to help you detect and prevent token abuse across the customer lifecycle. You can now more easily add abuse checks to your sign-up and login flows and block abuse across more payment methods and checkout surfaces. You can also evaluate a [customer’s overall risk](https://docs.stripe.com/radar/customer-risk) of fraud and abuse for the first time rather than assessing risk at the payment level alone. 

## Proactively assess the risk of a customer, not just a payment

Fraudulent actors can change email addresses or create new accounts while continuing to use the same devices or payment methods. To detect fraud in these cases, you need to look for patterns across accounts and payments that might otherwise look legitimate on their own.

Historically, Radar has assessed fraud at the transaction level. Now, for the first time, you can evaluate a [customer’s overall risk](https://docs.stripe.com/radar/customer-risk) of fraud and abuse. Radar uses payment methods, devices, and email addresses to bring customer activity together, then assesses risk using signals from sign-ups, logins, payments, refunds, and disputes. 

The customer assessment updates as new information arrives. You can receive a webhook when a customer’s risk level changes and take the appropriate action, such as blocking or allowing the customer.

## Block fraudulent sign-ups and logins

To help you identify potential customer abuse earlier in the lifecycle, we introduced the [Account Evaluations API](https://docs.stripe.com/radar/customer-account-evaluations). At sign-up, Radar assesses whether someone is creating multiple accounts to abuse your service, and at login, it checks for account sharing patterns, like multiple customers using your service from different locations. 

You now have more options for using the Account Evaluations API, including the ability to: 

-   **Get started right away:** The Account Evaluations API is now self-serve, so you can test how Radar checks sign-ups and logins for abuse without requesting access.
-   **Integrate with Better Auth**: If your application uses Better Auth, you can use the new [Radar Better Auth plugin](https://github.com/stripe/radar-better-auth-plugin) to evaluate email and password sign-ups as well as logins for account sharing abuse. 

To [request an evaluation](https://docs.stripe.com/radar/customer-account-evaluations), send Radar the sign-up or login attempt and customer information. Radar returns a score and risk level through the API. An AI application offering free credits, for example, could identify repeated registrations from the same device. Based on Radar’s assessment and its own policies, the application could require additional verification, reduce the credit allowance, or block access. 

## Monitor token abuse as customers pay and usage grows

AI companies incur compute costs as soon as customers start using their products and often before collecting payment. Fraudulent actors exploit this gap by signing up for free trials or incurring usage charges they never intend to pay. We’re expanding Radar’s risk controls to help you prevent this abuse across more payment methods, checkout surfaces, and fraud types.

-   **Prevent account farming**: We’re rolling out [account farming prevention](https://docs.stripe.com/radar/account-farming) to detect coordinated accounts using shared payment methods, browsers, and devices. For fraudulent accounts not blocked during sign-up, this control automatically blocks them when you collect a payment method. 
-   **Block free trial abuse across more payment methods:** [Free trial abuse prevention](https://docs.stripe.com/radar/free-trial-abuse) now supports all eligible payment methods, so you can automatically block high-risk trials before fraudulent actors use compute they don’t intend to pay for.
-   **Prevent bot payments across all Stripe-hosted surfaces:** [Bot abuse prevention](https://docs.stripe.com/radar/bot-abuse) is now available across Stripe Checkout integrations and Radar Sessions. You can automatically block payments that exceed your chosen bot-risk threshold or use bot scores in custom Radar rules.
-   **Manage fraud exposure as subscription usage increases:** [Pay-as-you-go evaluations](https://docs.stripe.com/radar/pay-as-you-go-abuse) are now self-serve for payments processed on and off Stripe, helping you assess nonpayment abuse risk as a customer’s expected invoice grows. You can limit usage, request prepayment, or issue an early invoice before more unpaid charges accumulate.

## Protecting the entire customer lifecycle

These updates are part of a broader set of protections in Radar. You can also use Radar to block fraudulent payments across supported payment methods, identify risky accounts on your platform or marketplace, and prevent and respond to disputes.

Read our [customer abuse prevention documentation](https://docs.stripe.com/radar/customer-abuse-prevention) to get started and find the controls that best fit your business.