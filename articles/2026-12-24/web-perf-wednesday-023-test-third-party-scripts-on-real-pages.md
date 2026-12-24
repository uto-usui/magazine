---
title: "Web-Perf Wednesday 023 – Test Third-Party Scripts on Real Pages"
source: "https://csswizardry.com/2026/12/web-perf-wednesday-023-test-third-party-scripts-on-real-pages/"
publishedDate: "2026-12-23"
category: "css"
feedName: "CSS Wizardry"
---

23 [December](https://csswizardry.com/2026/12/), [2026](https://csswizardry.com/2026/) in [Web Performance](https://csswizardry.com/blog/category/web-performance/)

Written by **Harry Roberts** on **CSS Wizardry**.

[View this page as Markdown.](https://raw.githubusercontent.com/csswizardry/csswizardry.github.com/refs/heads/master/_posts/2026-12-23-web-perf-wednesday-023-test-third-party-scripts-on-real-pages.md)

Table of Contents

Independent writing is brought to you via my wonderful [Supporters](https://csswizardry.com/supporters/).

1.  [Test Third-Party Scripts on Real Pages](#test-third-party-scripts-on-real-pages)
2.  [Prebid Keeps Yielded Auctions in Order](#prebid-keeps-yielded-auctions-in-order)
3.  [Audio and Video Gain Native Lazy Loading](#audio-and-video-gain-native-lazy-loading)
4.  [Safari Stops One Tab Evicting Another](#safari-stops-one-tab-evicting-another)
5.  [Need Help Testing Third-Party JavaScript?](#need-help-testing-third-party-javascript)
    1.  [More Web-Perf Wednesdays](#more-web-perf-wednesdays)

This week has been busy enough to offer one unusually useful third-party performance result and several practical follow-ups. TalksMedia has shown how it tests candidate advertising scripts on the publisher pages where they’ll actually run, then backed the work with lab and field data. Prebid has already followed its earlier yielding work with another fix, while WebKit is bringing native lazy loading to media and correcting a cross-tab back/forward cache failure. The common thread is context: an improvement needs to survive the page, browser, and competing work around it.

## Test Third-Party Scripts on Real Pages

TalksMedia supplies publishers with a third-party script that coordinates Prebid.js, Google Publisher Tag, and a video player. Its difficult testing problem will be familiar to anyone who owns code that runs on other people’s sites: a clean demo can’t reproduce every publisher’s CSS, scripts, device mix, or auction setup, while releasing each experiment to production is a rather expensive way to find out what it breaks.

The team’s [new case study](https://developer.chrome.com/blog/talksmedia-devtools-agents-script-yield/) describes using Chrome DevTools for agents to replace its production script with a local candidate build inside the test browser. The publisher page and its other resources remain real, but ordinary visitors continue to receive the published script. The team could then repeat an interaction, record a trace, inspect layout shifts, and compare the two builds on several sites.

This isn’t a magic clean room. Enabling the network mock disables the page’s HTTP cache, intercepts every request, and may be bypassed by service workers. Both sides of a comparison therefore need the same setup, and the browser must confirm which script it received before anyone trusts the result. That discipline is more important than the agent: the useful method is substituting one controlled component while keeping the host page realistic.

One investigation found that Prebid called every bid adapter in one uninterrupted task. In a narrow test with 17 bidders, desktop Chrome at 4× CPU throttling, and about six auctions per configuration, yielding between adapters cut the median loop from 65.0 ms to 24.1 ms. The test showed that the work could be split into shorter tasks; it did not claim a field INP result. TalksMedia took the evidence to [Prebid’s public issue](https://github.com/prebid/Prebid.js/issues/15625), and [Prebid 11.41](https://github.com/prebid/Prebid.js/releases/tag/11.41.0) added the opt-in `auctionOptions.yield` setting.

Across a matched group of publisher origins, the later results are encouraging. HTTP Archive data comparing August and December showed TalksMedia’s script stack using 45.3% less main-thread time on mobile and 58.2% less on desktop. Median page Total Blocking Time fell by 33.2% and 70.7%, respectively. CrUX windows ending 19 September and 14 November showed median INP improving by 12.0% on mobile and 8.5% on desktop. Those periods include several releases and natural traffic changes, so they support the overall direction rather than attributing every improvement to yielding.

For teams buying or supplying third-party JavaScript, the practical lesson is to test the integration, not only the bundle. Pick representative host pages, devices, and user journeys; keep the baseline and candidate conditions equal; then check responsiveness, layout, network behaviour, and the commercial signals the script exists to produce. A [third-party performance review](https://csswizardry.com/consultancy/) can turn that comparison into evidence both suppliers and site owners can act on.

## Prebid Keeps Yielded Auctions in Order

[Prebid 11.61](https://github.com/prebid/Prebid.js/releases/tag/11.61.0) corrects a consequence of yielding when two auctions start together. While the first auction paused between adapters, the second could begin without seeing the network capacity that the first was about to use.

The [merged fix](https://github.com/prebid/Prebid.js/pull/16630) holds the second auction until the first has queued all of its network requests, restoring the ordering used when yielding is disabled. Publishers using `auctionOptions.yield` should include overlapping initial and refresh auctions in their upgrade test, then compare request timing, timeouts, and revenue as well as main-thread tasks. Giving the browser room to respond still has to leave the auction machinery internally consistent.

## Audio and Video Gain Native Lazy Loading

[Safari Technology Preview 259](https://webkit.org/blog/18688/release-notes-for-safari-technology-preview-259/) adds `loading="lazy"` support to `<audio>` and `<video>`. Chromium introduced the same feature in [Chrome 148](https://developer.chrome.com/blog/chrome-148-beta), and WebKit’s work is a welcome step towards using one declarative hint instead of maintaining an `IntersectionObserver` loader for each browser.

For off-screen media, lazy loading can defer the poster and media request until the element approaches the viewport; `preload` still controls how much media the browser then fetches. Don’t apply it to an above-the-fold video whose poster is the Largest Contentful Paint candidate. Start below the fold, retain the existing fallback while support is incomplete, and check the waterfall on a slow connection before removing custom code.

## Safari Stops One Tab Evicting Another

The same Safari Technology Preview release fixes a case where navigating back in one tab could evict another tab’s page from the back/forward cache. Returning to that second tab then caused a full reload instead of the near-instant restore the user should have received.

Cross-tab behaviour is easy to miss in a single-page test script, yet it can change return-navigation speed, network traffic, and application state. If a support report describes an unexpected reload after moving between tabs, reproduce that sequence in the preview and compare it with the current Safari release. The fix is preview evidence, not a promise that every user already has it, but it can separate browser work from an application regression.

## Need Help Testing Third-Party JavaScript?

Third-party performance work gets difficult when the code behaves perfectly in isolation and poorly on the page that pays for it. I can help build a repeatable comparison around representative integrations, trace the work that blocks input or shifts content, and keep consent, auction, and commercial behaviour in view while the script changes.

You don’t need a polished test harness before we begin. A slow publisher page, an awkward integration, or a trace that points at someone else’s script is enough for a [performance audit](https://csswizardry.com/performance-audits/) to start from. If you’d like a second pair of eyes, [get in touch](https://csswizardry.com/contact/).

### More Web-Perf Wednesdays

1.  [Web-Perf Wednesday 023 – Test Third-Party Scripts on Real Pages](https://csswizardry.com/2026/12/web-perf-wednesday-023-test-third-party-scripts-on-real-pages/)
2.  [Web-Perf Wednesday 022 – Safari Moves More Animations off the Main Thread](https://csswizardry.com/2026/12/web-perf-wednesday-022-safari-moves-more-animations-off-the-main-thread/)
3.  [Web-Perf Wednesday 021 – CrUX’s LCP Improvement Needs an Explanation](https://csswizardry.com/2026/12/web-perf-wednesday-021-cruxs-lcp-improvement-needs-an-explanation/)
4.  [Web-Perf Wednesday 020 – Prebid Cuts Repeated Auction Work](https://csswizardry.com/2026/12/web-perf-wednesday-020-prebid-cuts-repeated-auction-work/)
5.  [Web-Perf Wednesday 019 – Firefox Ships Dictionary Compression](https://csswizardry.com/2026/11/web-perf-wednesday-019-firefox-ships-dictionary-compression/)
6.  [Web-Perf Wednesday 018 – Soft Navigations Lift the CrUX Pass Rate](https://csswizardry.com/2026/11/web-perf-wednesday-018-soft-navigations-lift-the-crux-pass-rate/)
7.  [Web-Perf Wednesday 017 – Prebid Stops Re-downloading Its Manifest](https://csswizardry.com/2026/11/web-perf-wednesday-017-prebid-stops-redownloading-its-manifest/)
8.  [Web-Perf Wednesday 016 – Lighthouse 13.6 Can Lift Scores Without a Faster Site](https://csswizardry.com/2026/11/web-perf-wednesday-016-lighthouse-13-6-can-lift-scores-without-a-faster-site/)
9.  [Web-Perf Wednesday 015 – Failed Modulepreloads Need to Recover](https://csswizardry.com/2026/10/web-perf-wednesday-015-failed-modulepreloads-need-to-recover/)
10.  [Web-Perf Wednesday 014 – Performance Budgets Need a Representative Worst](https://csswizardry.com/2026/10/web-perf-wednesday-014-performance-budgets-need-a-representative-worst/)
11.  [Web-Perf Wednesday 013 – CrUX Adds Soft-Navigation Core Web Vitals](https://csswizardry.com/2026/10/web-perf-wednesday-013-crux-adds-soft-navigation-core-web-vitals/)
12.  [Web-Perf Wednesday 012 – Return to the Unresolved Trace](https://csswizardry.com/2026/10/web-perf-wednesday-012-return-to-the-unresolved-trace/)
13.  [Web-Perf Wednesday 011 – SpeedCurve’s INP Observer Missed Its Threshold](https://csswizardry.com/2026/09/web-perf-wednesday-011-speedcurves-inp-observer-missed-its-threshold/)
14.  [Web-Perf Wednesday 010 – Safari Keeps Scrolled Content in Place](https://csswizardry.com/2026/09/web-perf-wednesday-010-safari-keeps-scrolled-content-in-place/)
15.  [Web-Perf Wednesday 009 – CrUX Makes Ad Weight Public](https://csswizardry.com/2026/09/web-perf-wednesday-009-crux-makes-ad-weight-public/)
16.  [Web-Perf Wednesday 008 – Good INP Rates Keep Falling](https://csswizardry.com/2026/09/web-perf-wednesday-008-good-inp-rates-keep-falling/)
17.  [Web-Perf Wednesday 007 – Chrome Makes Busy Workers Measurable](https://csswizardry.com/2026/09/web-perf-wednesday-007-chrome-makes-busy-workers-measurable/)
18.  [Web-Perf Wednesday 006 – Faster Browser Releases Change Your RUM Population](https://csswizardry.com/2026/08/web-perf-wednesday-006-faster-browser-releases-change-your-rum-population/)
19.  [Web-Perf Wednesday 005 – RUM Needs More Than a Percentile](https://csswizardry.com/2026/08/web-perf-wednesday-005-rum-needs-more-than-a-percentile/)
20.  [Web-Perf Wednesday 004 – A Quiet Week Is Time to Investigate](https://csswizardry.com/2026/08/web-perf-wednesday-004-a-quiet-week-is-time-to-investigate/)
21.  [Web-Perf Wednesday 003 – Native SPA Metrics Have Arrived](https://csswizardry.com/2026/08/web-perf-wednesday-003-native-spa-metrics-have-arrived/)
22.  [Web-Perf Wednesday 002 – The Metrics Don’t Tell the Whole Story](https://csswizardry.com/2026/07/web-perf-wednesday-002-the-metrics-dont-tell-the-whole-story/)
23.  [Web-Perf Wednesday 001 – SPAs Are Finally Becoming Measurable](https://csswizardry.com/2026/07/web-perf-wednesday-001-spas-are-finally-becoming-measurable/)

* * *

### This Web Performance post is tagged with: