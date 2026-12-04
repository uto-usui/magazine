---
title: "Vercel’s response to the NSA guidance on post-quantum cryptography"
source: "https://vercel.com/blog/vercels-response-to-the-nsa-guidance-on-post-quantum-cryptography"
publishedDate: "2026-12-03"
category: "frontend"
feedName: "Vercel"
author: "Malte Ubl"
---

On December 2, the NSA [issued guidance](https://media.defense.gov/2026/Dec/01/2004039413/-1/-1/0/CSA_Immediate_Actions_Push_Toward_PQC.PDF) to accelerate industry-wide movement to post-quantum cryptography.

The notice was published in response to recent advances in AI’s mathematical and cryptographic capabilities. U.S. agencies emphasized that there is no immediate, widespread threat today, and Vercel has already deployed protections that follow NSA best practices:

-   Domains hosted on Vercel already follow current TLS best practices using post-quantum cryptography by default
    
-   Current Vercel runtimes already support post-quantum TLS for outgoing connections
    

Still, preparation for a post-quantum future is a priority, and we are already taking steps to ensure our customers’ workloads stay safe. We are moving digitally signed OIDC tokens to post-quantum algorithms and are ready to roll out post-quantum TLS certificates automatically as certificate authorities adopt new standards and browsers implement them with no customer action required.

Here are the layers of protection on Vercel across incoming traffic, outgoing traffic, and authentication.

## [Copy link to heading](#incoming-tls-connections)Incoming TLS connections

Users access agents and applications running on Vercel through browsers, API clients, and other agents. The communication between those systems happens over [Transport Layer Security (TLS) connections](https://vercel.com/docs/cdn-security/encryption), which encrypt traffic in transit and verify that the servers clients connect to are who they claim to be.

Vercel already prefers TLS 1.3 (the latest standard), requires TLS 1.2+, and has enabled [`X25519MLKEM768`](https://www.rfc-editor.org/info/rfc10024/) by default since [November 7, 2025](https://vercel.com/changelog/post-quantum-crypto).

`X25519MLKEM768` is a hybrid algorithm that pairs classical and post-quantum encryption, so an attacker would have to break both. Modern browsers including Chrome, Firefox, and Safari use it automatically today.

### [Copy link to heading](#tls-certificates)TLS certificates

Vercel also [manages and renews TLS certificates automatically](https://vercel.com/docs/domains/working-with-ssl).

Today those certificates use RSA-2048 signing keys, which the NSA guidance treats as an acceptable interim state, and we are moving them to ECDSA P-384 keys as certificates renew, with no action required.

P-384 is a stronger classical algorithm. No publicly trusted post-quantum certificates exist yet (broader availability is expected in 2027), and Vercel will roll them out automatically as certificate authorities and browsers adopt them with no customer action required.

## [Copy link to heading](#outgoing-tls-connections)Outgoing TLS connections

Workloads on Vercel also make outgoing connections to external APIs, services, and private endpoints. Because both sides of a connection negotiate TLS together, post-quantum protection depends on both your runtime and the destination you are calling.

All supported versions of Node.js on Vercel already support `X25519MLKEM768`, and we are updating the Python runtime to use post-quantum ciphers (no customer action will be required).

Earlier releases of Node.js 22 and 24 required an update for this, which Vercel has already applied for our customers. For applications still running Node.js 20 or older, we recommend [upgrading to Node.js 24 or later](https://vercel.com/docs/functions/runtimes/node-js/node-js-versions), both for automatic post-quantum protection and for broader runtime security updates (many of which are critical).

If your workloads connect to destinations hosted outside Vercel, check that those services support post-quantum TLS so those connections are protected as well.

## [Copy link to heading](#authentication-tokens-\(oidc-and-jwts\))Authentication tokens (OIDC and JWTs)

Beyond encrypting traffic, applications and agents on Vercel also need to verify the identity of a user or service making a request before granting access.

For example, to confirm a logged-in user’s session or authorize access to an external API or database, systems exchange a signed token so the receiving side can trust that the request wasn’t forged.

#### [Copy link to heading](#oidc-tokens)OIDC tokens

Vercel is migrating [OIDC tokens](https://vercel.com/docs/oidc) issued by [Vercel KMS](https://vercel.com/docs/kms) to post-quantum algorithms such as ML-DSA. Validation support across the ecosystem is already strong, and we will roll out the change carefully to ensure no disruption since post-quantum signatures are significantly larger than classical signatures.

#### [Copy link to heading](#jwts)JWTs

Many JSON Web Tokens (JWTs) that applications use internally are signed with shared-key (symmetric) algorithms, which are not affected by the NSA guidance and do not need to change.

We will share more specific guidance on authentication tokens as post-quantum support matures.

## [Copy link to heading](#protecting-workloads-in-a-post-quantum-web)Protecting workloads in a post-quantum web

Moving to a post-quantum web will require coordinated work across browsers, certificate authorities, and cloud platforms.

Workloads on Vercel follow best practices recommended by the NSA today. We deployed post-quantum key exchange in 2025 for 100% of our customers, and we will continue to handle platform upgrades automatically as further standards mature.

For your agents and applications, it is still more important than ever to keep your runtimes current and check the external endpoints you depend on. Vercel is committed to transparently upgrading our platform and managed runtimes with little or no action required from you.

Learn more about how Vercel protects your workloads in our [security documentation](https://vercel.com/docs/security).