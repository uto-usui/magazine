---
title: "December 2026 Security Release"
source: "https://nextjs.org/blog/december-2026-security-release"
publishedDate: "2026-12-15"
category: "frontend"
feedName: "Next.js Blog"
author: "Andrew Imm"
---

[Two weeks ago](https://nextjs.org/blog/upcoming-nextjs-security-release-december-2026) we announced an upcoming security release for Next.js.

Updates are now available in v16.5.2 (Active LTS) and v15.5.31 (Maintenance LTS) to address these issues. Please patch your Next.js dependencies to maintain the security of your applications.

## [Copy link to heading](#classification-of-proxy-middleware-bypasses)Classification of Proxy (middleware) bypasses

Starting with this release, we no longer classify Proxy (middleware) bypasses as vulnerabilities. We will treat them as bugs and fix them through our regular release process.

Proxy is not an authorization boundary. Over the past year, we have recommended performing authorization checks close to the data, in Server Components, Server Actions, Route Handlers, or a data access layer, rather than in Proxy. Applications that follow this guidance are not exposed when a request bypasses Proxy. We expect applications that previously relied on Proxy for authorization have since moved to these patterns.

Because of this change, we have reclassified two issues counted in the [teaser announcement](https://nextjs.org/blog/upcoming-nextjs-security-release-december-2026) as bugs. They are not included in this release.

## [Copy link to heading](#impact)Impact

### [Copy link to heading](#platform-credential-disclosure-via-server-action-redirect-chains-in-nextjs-app-router-high-severity)Platform credential disclosure via Server Action redirect chains in Next.js App Router (High Severity)

[**GHSA-4f2j-f7g9-g3gf**](https://github.com/vercel/next.js/security/advisories/GHSA-4f2j-f7g9-g3gf)

A Server Action redirect chain can disclose platform credentials to an attacker-controlled origin.

This issue requires a Server Action to redirect to an app-local route that subsequently redirects to an attacker-controlled origin. Impact depends on the sensitive custom headers available to the server and their credential scope.

### [Copy link to heading](#unsafe-distdir-exposes-private-build-artifacts-and-server-action-encryption-keys-high-severity)Unsafe `distDir` exposes private build artifacts and Server Action encryption keys (High Severity)

[**GHSA-rq6j-fh97-5944**](https://github.com/vercel/next.js/security/advisories/GHSA-rq6j-fh97-5944)

An unsafe `distDir` configuration can expose private build artifacts, including Server Action encryption keys.

This issue requires an operator-configured build-output directory that overlaps a served static root. Default `.next` output is not affected by this configuration issue. Recovering closure secrets additionally requires the corresponding encrypted bound-action value.

### [Copy link to heading](#unauthenticated-denial-of-service-in-nextjs-automatic-head-handling-of-streaming-route-handlers-high-severity)Unauthenticated denial of service in Next.js automatic HEAD handling of streaming Route Handlers (High Severity)

[**GHSA-88fg-wmqf-r2vf**](https://github.com/vercel/next.js/security/advisories/GHSA-88fg-wmqf-r2vf)

An unauthenticated `HEAD` request to a streaming Route Handler can cause unbounded memory allocation.

This issue requires a streaming `GET` Route Handler without an explicit bodyless `HEAD` handler and a producer that continues work without consumption. A strictly demand-driven producer does not have the same unbounded allocation behavior.

### [Copy link to heading](#denial-of-service-in-nextjs-image-optimization-via-crafted-tiff-image-high-severity)Denial of service in Next.js Image Optimization via crafted TIFF image (High Severity)

[**GHSA-8887-pcm3-cj28**](https://github.com/vercel/next.js/security/advisories/GHSA-8887-pcm3-cj28)

A crafted TIFF image can cause a denial of service in Image Optimization.

This issue requires attacker-controlled image bytes at a source permitted by the optimizer. Same-origin user content is sufficient; a remote-image allowlist is not required.

### [Copy link to heading](#denial-of-service-in-nextjs-image-optimization-via-extreme-aspect-ratio-png-images-high-severity)Denial of service in Next.js Image Optimization via extreme-aspect-ratio PNG images (High Severity)

[**GHSA-7v27-pfr2-q832**](https://github.com/vercel/next.js/security/advisories/GHSA-7v27-pfr2-q832)

A PNG image with an extreme aspect ratio can cause a denial of service in Image Optimization.

This issue also requires attacker-controlled image bytes at an allowed source. Small compressed inputs can cause large intermediate resize allocations despite satisfying the total-pixel limit.

### [Copy link to heading](#cross-site-scripting-via-cross-origin-link-prefetch-in-nextjs-app-router-medium-severity)Cross-site scripting via cross-origin link prefetch in Next.js App Router (Medium Severity)

[**GHSA-v7pf-f7p7-pj9g**](https://github.com/vercel/next.js/security/advisories/GHSA-v7pf-f7p7-pj9g)

Prefetching a cross-origin `Link` target in the App Router can lead to cross-site scripting.

This issue requires an application to render attacker-influenced `Link` targets with segment-cache prefetch enabled. A victim need only view the page; no click is required. CORS and content security policies can affect exploitability.

### [Copy link to heading](#authorization-bypass-in-nextjs-middleware-proxy-via-duplicate-query-parameters-medium-severity)Authorization bypass in Next.js middleware (proxy) via duplicate query parameters (Medium Severity)

[**GHSA-v3w4-h9c5-whmh**](https://github.com/vercel/next.js/security/advisories/GHSA-v3w4-h9c5-whmh)

Duplicate query parameters can bypass authorization enforced in middleware (proxy).

This issue requires query-dependent authorization matching and a destination that independently reads the first duplicate value. Effective authorization in the destination prevents this disclosure.

### [Copy link to heading](#turbopack-font-fetching-trusts-compromised-certificate-authorities-medium-severity)Turbopack font fetching trusts compromised certificate authorities (Medium Severity)

[**GHSA-ccxq-p9j9-rxm5**](https://github.com/vercel/next.js/security/advisories/GHSA-ccxq-p9j9-rxm5)

Turbopack's font fetching trusts compromised certificate authorities, which can allow an attacker to intercept font fetches.

Exploitation requires the certificate capability and network position needed to intercept an affected font fetch. This is not an unauthenticated runtime request attack against the deployed app.

## [Copy link to heading](#our-security-program)Our security program

We work with security researchers to secure Next.js and other open source frameworks through [Vercel's Open Source Bug Bounty](https://hackerone.com/vercel). Anyone interested in contributing to the security of eligible frameworks is encouraged to participate there.

Any questions or concerns regarding our security programs or vulnerability management can be sent to [security@vercel.com](mailto:security@vercel.com).