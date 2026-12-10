---
title: "Web-Perf Wednesday 021 – CrUX’s LCP Improvement Needs an Explanation"
source: "https://csswizardry.com/2026/12/web-perf-wednesday-021-cruxs-lcp-improvement-needs-an-explanation/"
publishedDate: "2026-12-09"
category: "css"
feedName: "CSS Wizardry"
---

9 [December](https://csswizardry.com/2026/12/), [2026](https://csswizardry.com/2026/) in [Web Performance](https://csswizardry.com/blog/category/web-performance/)

Written by **Harry Roberts** on **CSS Wizardry**.

[View this page as Markdown.](https://raw.githubusercontent.com/csswizardry/csswizardry.github.com/refs/heads/master/_posts/2026-12-09-web-perf-wednesday-021-cruxs-lcp-improvement-needs-an-explanation.md)

Table of Contents

Independent writing is brought to you via my wonderful [Supporters](https://csswizardry.com/supporters/).

1.  [CrUX’s LCP Improvement Needs an Explanation](#cruxs-lcp-improvement-needs-an-explanation)
2.  [Firefox Makes Navigation Changes Easier to Trust](#firefox-makes-navigation-changes-easier-to-trust)
3.  [Firefox Can Now Block Rendering Explicitly](#firefox-can-now-block-rendering-explicitly)
4.  [DevTools Comments Can Point at a Trace](#devtools-comments-can-point-at-a-trace)
5.  [Need Help Explaining an LCP Improvement?](#need-help-explaining-an-lcp-improvement)
    1.  [More Web-Perf Wednesdays](#more-web-perf-wednesdays)

There’s been a fair amount of useful movement since last Wednesday, although the biggest change comes without a satisfying explanation. The latest Chrome UX Report (CrUX) shows a sharp improvement in Largest Contentful Paint (LCP), particularly on mobile, while Chrome says it hasn’t identified the cause. Firefox has also published a more stable navigation benchmark, shipped explicit render blocking, and Chrome DevTools can now attach an agent comment to a performance trace. The theme this week is better evidence, provided we don’t claim more than it tells us.

## CrUX’s LCP Improvement Needs an Explanation

The [November 2026 CrUX release](https://developer.chrome.com/docs/crux/release-notes/#november_2026) records one of the larger month-to-month improvements we’ve seen recently. The share of origins with good LCP rose from 68.8% to 70.1%, while the share passing all three Core Web Vitals rose from 56.3% to 57.5%. Cumulative Layout Shift improved from 81.6% to 82%, and Interaction to Next Paint was unchanged.

Chrome describes the loading improvement as particularly strong on mobile, but doesn’t have a specific cause to offer. That leaves teams with a useful result and a familiar attribution problem: if your CrUX LCP improved at the same time, the chart alone can’t tell you whether your work made the page faster, the browser or device population changed, or your origin simply moved with the wider web.

The figures are also origin-level pass rates, rather than the size of the LCP improvement experienced by individual users. An origin moving just below the 2.5-second ‘good’ threshold changes the pass-rate count; an already-fast origin getting another half-second faster doesn’t. That makes this release valuable context, but a poor substitute for your own distributions and deployment history.

The eligible population fell 0.6% to 17,965,345 origins, too. That doesn’t mean the smaller population caused the improvement, but it is another reason to be careful with an aggregate pass rate: sites entering or leaving the dataset can change its composition even when no individual page gets faster. If your own origin improved, first prove which visits moved and by how much; the web-wide figure tells you whether you were moving with or against the prevailing trend.

Before taking credit for an uplift, compare the same URLs, device classes, and journeys in your RUM data. Look beyond the 75th percentile to see which part of the distribution moved, then check whether the change begins with a deployment, a browser version, a device mix, or a traffic source. A [field-data review](https://csswizardry.com/consultancy/) can join those views up without pretending that a broad CrUX movement explains a particular product.

The release also adds soft-navigation First Contentful Paint and Navigation Types to the BigQuery dataset, following their arrival in the CrUX APIs last month. With soft navigations included, the reported good-LCP rate would be 75.1%, and the all-vitals pass rate 61.8%. As [last month’s edition showed](https://csswizardry.com/2026/11/web-perf-wednesday-018-soft-navigations-lift-the-crux-pass-rate/), those higher figures describe a different set of page views, not an instant speed-up. Teams analysing single-page apps can now inspect more of that difference in BigQuery, but should keep the existing and soft-navigation series separate until Chrome adopts the latter in May 2027.

## Firefox Makes Navigation Changes Easier to Trust

Mozilla has introduced [a new navigation benchmark](https://blog.mozilla.org/performance/2026/12/07/a-new-navigation-benchmark-for-firefox/) built from recorded multi-page journeys rather than isolated page loads. Its overall score has a coefficient of variation of roughly 1–1.5% on desktop, so a 3% change usually stands out; in Mozilla’s older `tp6` suite, that same change can sit inside the ordinary spread of a noisy test.

That stability has already exposed useful browser work. Enabling Happy Eyeballs v3 produced 5–6% improvements on several site scores by letting queued requests [reuse the first HTTP/2 connection sooner](https://csswizardry.com/2024/09/optimising-for-high-latency-environments/#upgrade-to-http2), and Mozilla says the fix is in Firefox 163. These are controlled replay results, not promised field gains, but the method is worth borrowing: make the journey representative, reduce test noise, and profile the change before declaring victory. A [repeatable performance audit](https://csswizardry.com/performance-audits/) should make a three-per-cent regression look like evidence, not weather.

## Firefox Can Now Block Rendering Explicitly

[Firefox 162](https://developer.mozilla.org/en-US/docs/Mozilla/Firefox/Releases/162) now supports `blocking="render"` on `link`, `script`, and `style`, as well as `<link rel="expect">` for waiting until a named part of the document has been parsed. This gives developers an explicit way to hold the first render when an unstyled or incomplete intermediate state would be worse.

The attribute does exactly what its name promises, so it also makes it easy to delay paint deliberately. Use it for a specific visual requirement, then measure the result in the browsers and devices your users actually have. My earlier look at [why anyone would block rendering](https://csswizardry.com/2024/08/blocking-render-why-whould-you-do-that/) covers the unusual cases where the trade can make sense; a [team workshop](https://csswizardry.com/workshops/) can help turn that judgement into a test rather than another blanket loading rule.

Chrome DevTools now lets a developer [attach an agent context comment](https://developer.chrome.com/blog/devtools-agents-context-comments/) to a DOM node, network request, or event in the Performance panel. The coding agent receives an identifier for the selected item and can retrieve the detail it needs, which is much less ambiguous than describing ‘the long purple block about halfway through’ in chat.

This requires Chrome 159 or later and a supported coding-agent connection. It doesn’t remove the need to check the diagnosis or reproduce the journey, but it can shorten the handover between finding a suspicious request or task and inspecting the code behind it. Keep the trace and test conditions alongside the comment so the eventual change still has something concrete to beat.

## Need Help Explaining an LCP Improvement?

An unexplained improvement deserves almost as much care as a regression. If CrUX, RUM, or a monitoring dashboard suddenly looks better, I can help work out which users and journeys moved, whether a deployment lines up with the change, and how much confidence the evidence supports before the result reaches a report or target.

You don’t need a complete investigation before we begin. A CrUX URL, a chart with an awkward step in it, or a hunch that the wider platform moved underneath your metric is plenty. If you’d like a second pair of eyes on the evidence, [get in touch](https://csswizardry.com/contact/).

### More Web-Perf Wednesdays

1.  [Web-Perf Wednesday 021 – CrUX’s LCP Improvement Needs an Explanation](https://csswizardry.com/2026/12/web-perf-wednesday-021-cruxs-lcp-improvement-needs-an-explanation/)
2.  [Web-Perf Wednesday 020 – Prebid Cuts Repeated Auction Work](https://csswizardry.com/2026/12/web-perf-wednesday-020-prebid-cuts-repeated-auction-work/)
3.  [Web-Perf Wednesday 019 – Firefox Ships Dictionary Compression](https://csswizardry.com/2026/11/web-perf-wednesday-019-firefox-ships-dictionary-compression/)
4.  [Web-Perf Wednesday 018 – Soft Navigations Lift the CrUX Pass Rate](https://csswizardry.com/2026/11/web-perf-wednesday-018-soft-navigations-lift-the-crux-pass-rate/)
5.  [Web-Perf Wednesday 017 – Prebid Stops Re-downloading Its Manifest](https://csswizardry.com/2026/11/web-perf-wednesday-017-prebid-stops-redownloading-its-manifest/)
6.  [Web-Perf Wednesday 016 – Lighthouse 13.6 Can Lift Scores Without a Faster Site](https://csswizardry.com/2026/11/web-perf-wednesday-016-lighthouse-13-6-can-lift-scores-without-a-faster-site/)
7.  [Web-Perf Wednesday 015 – Failed Modulepreloads Need to Recover](https://csswizardry.com/2026/10/web-perf-wednesday-015-failed-modulepreloads-need-to-recover/)
8.  [Web-Perf Wednesday 014 – Performance Budgets Need a Representative Worst](https://csswizardry.com/2026/10/web-perf-wednesday-014-performance-budgets-need-a-representative-worst/)
9.  [Web-Perf Wednesday 013 – CrUX Adds Soft-Navigation Core Web Vitals](https://csswizardry.com/2026/10/web-perf-wednesday-013-crux-adds-soft-navigation-core-web-vitals/)
10.  [Web-Perf Wednesday 012 – Return to the Unresolved Trace](https://csswizardry.com/2026/10/web-perf-wednesday-012-return-to-the-unresolved-trace/)
11.  [Web-Perf Wednesday 011 – SpeedCurve’s INP Observer Missed Its Threshold](https://csswizardry.com/2026/09/web-perf-wednesday-011-speedcurves-inp-observer-missed-its-threshold/)
12.  [Web-Perf Wednesday 010 – Safari Keeps Scrolled Content in Place](https://csswizardry.com/2026/09/web-perf-wednesday-010-safari-keeps-scrolled-content-in-place/)
13.  [Web-Perf Wednesday 009 – CrUX Makes Ad Weight Public](https://csswizardry.com/2026/09/web-perf-wednesday-009-crux-makes-ad-weight-public/)
14.  [Web-Perf Wednesday 008 – Good INP Rates Keep Falling](https://csswizardry.com/2026/09/web-perf-wednesday-008-good-inp-rates-keep-falling/)
15.  [Web-Perf Wednesday 007 – Chrome Makes Busy Workers Measurable](https://csswizardry.com/2026/09/web-perf-wednesday-007-chrome-makes-busy-workers-measurable/)
16.  [Web-Perf Wednesday 006 – Faster Browser Releases Change Your RUM Population](https://csswizardry.com/2026/08/web-perf-wednesday-006-faster-browser-releases-change-your-rum-population/)
17.  [Web-Perf Wednesday 005 – RUM Needs More Than a Percentile](https://csswizardry.com/2026/08/web-perf-wednesday-005-rum-needs-more-than-a-percentile/)
18.  [Web-Perf Wednesday 004 – A Quiet Week Is Time to Investigate](https://csswizardry.com/2026/08/web-perf-wednesday-004-a-quiet-week-is-time-to-investigate/)
19.  [Web-Perf Wednesday 003 – Native SPA Metrics Have Arrived](https://csswizardry.com/2026/08/web-perf-wednesday-003-native-spa-metrics-have-arrived/)
20.  [Web-Perf Wednesday 002 – The Metrics Don’t Tell the Whole Story](https://csswizardry.com/2026/07/web-perf-wednesday-002-the-metrics-dont-tell-the-whole-story/)
21.  [Web-Perf Wednesday 001 – SPAs Are Finally Becoming Measurable](https://csswizardry.com/2026/07/web-perf-wednesday-001-spas-are-finally-becoming-measurable/)

* * *

### This Web Performance post is tagged with: