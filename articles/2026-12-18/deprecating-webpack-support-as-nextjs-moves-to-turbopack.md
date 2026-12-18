---
title: "Deprecating webpack support as Next.js moves to Turbopack"
source: "https://nextjs.org/blog/deprecating-webpack-support-as-nextjs-moves-to-turbopack"
publishedDate: "2026-12-16"
category: "frontend"
feedName: "Next.js Blog"
---

Over 90% of Next.js 16 production builds and development sessions now run on Turbopack.

**In early 2027, Next.js 17 will make Turbopack the only bundler in Next.js and remove support for webpack.**

We're announcing this ahead of Next.js 17 so teams can plan on a predictable timeline. We're also extending Next.js 16 LTS beyond our usual support window, providing critical bug fixes and security updates for at least 18 months after Next.js 17 ships (through late 2028), and we've published a [Turbopack migration guide](https://nextjs.org/docs/app/guides/migrating/turbopack) to help teams still on webpack make the switch.

## [](#turbopack-adoption)Turbopack adoption

Across Next.js 16 workloads over the past month, Turbopack powered 90.4% of production builds and 91.0% of development sessions:

Production builds, 90.4% Turbopack

Development sessions, 91.0% Turbopack

Turbopack

webpack

Bundler share across Next.js 16 workloads over the past month.

Among the 9.0% of Next.js 16 development sessions still using webpack, more than half (4.6% of all sessions) have no custom webpack configuration. That tells us many teams still on webpack may not be blocked on custom plugins or loaders at all.

## [](#faster-builds-and-everyday-development)Faster builds and everyday development

Across Next.js 16 projects over the past month that ran both bundlers on matching CPU count, Turbopack cut median total `next build` time by 70% on 4-core machines and up to 85% on 30-core machines:

4-core build machine, 70% less time

webpack

Turbopack

8-core build machine, 75% less time

webpack

Turbopack

30-core build machine, 85% less time

webpack

Turbopack

Relative total `next build` time for Next.js 16 projects that ran both bundlers on matching CPU count (lower is better).

Because Turbopack parallelizes compilation across CPU cores instead of processing the module graph on a single thread, larger build machines actually pay off. Paired with [persistent file system caching for builds](https://nextjs.org/blog/next-16-3-turbopack#file-system-cache-for-builds), unchanged modules don't need to be recompiled on every deploy.

We also spent much of the Next.js 16 cycle improving day-to-day local development. [Persistent disk caching for `next dev`](https://nextjs.org/blog/next-16-1#turbopack-file-system-caching-for-next-dev) makes restarts much faster, while [Fast Refresh](https://nextjs.org/blog/next-16#turbopack-stable) and [Server Fast Refresh](https://nextjs.org/blog/next-16-2-turbopack#server-fast-refresh) keep edits fast across client and server code. For long sessions, [automatic memory eviction](https://nextjs.org/blog/next-16-3-turbopack#reducing-memory-usage-in-dev-mode) keeps the dev server from steadily eating your machine's RAM.

On the production side, we focused on closing the remaining bundle size gaps with webpack. Improvements to [tree shaking](https://nextjs.org/blog/next-16-2-turbopack#tree-shaking-of-dynamic-imports), [chunking](https://nextjs.org/blog/turbopack-chunking), and [export mangling](https://nextjs.org/blog/next-16-4#smaller-production-bundles) brought production bundles to parity.

We also built tooling to inspect production output directly. The [Turbopack Bundle Analyzer](https://nextjs.org/docs/app/guides/package-bundling) (`next build --analyze`) and the [`next-bundle-optimizer` agent skill](https://nextjs.org/blog/ship-less-javascript-with-ai) let you inspect browser and server bundles per route.

## [](#why-were-moving-to-one-bundler)Why we're moving to one bundler

With webpack, Next.js has to spin up and coordinate multiple compiler instances to build server, browser, and edge targets separately. Building Turbopack around a single multi-runtime module graph removes that coordination layer, making Server Components, Server Actions, and dev-to-production parity faster and simpler to reason about.

Keeping both bundlers around also carries a growing cost for every Next.js user. Shipping alternate webpack-compatible builds increases the `next` package install size. Turbopack and webpack use different [Fast Refresh](https://nextjs.org/docs/architecture/fast-refresh) protocols, and we regularly find stale-state bugs hidden in the branching codepaths needed to support both. Our Babel integration for webpack also duplicates transforms we already maintain in SWC for Turbopack, which risks subtle differences between the two.

More of what we're building next depends on the framework and bundler understanding each other directly. Recent features like [cross-deployment `"use cache: remote"` caching](https://nextjs.org/blog/next-16-5#cross-deployment-caching), [immutable static assets](https://nextjs.org/docs/app/api-reference/adapters/immutable-static-assets), [experimental Go support](https://nextjs.org/blog/native-languages-in-nextjs) (`route.go` and `proxy.go`), and the [experimental Rust React Compiler](https://nextjs.org/blog/next-16-3-turbopack#experimental-rust-react-compiler) all rely on deep integration with Turbopack. Maintaining a second implementation in webpack slows down everything else we want to improve across the dev and production servers. Owning one compiler also gives us built-in profiling so we can diagnose performance and memory issues directly and ship fixes in Next.js.

## [](#migrating-from-webpack)Migrating from webpack

If your project doesn't have a custom webpack configuration, upgrading to Next.js 16.5 and removing `--webpack` from your scripts is usually all it takes to switch over.

If you rely on custom loaders, plugins, or aliases, Turbopack already supports [most webpack loaders](https://nextjs.org/docs/app/api-reference/config/next-config-js/turbopack#configuring-webpack-loaders) and [loader APIs](https://webpack.js.org/api/loaders/) (`utils`, `fs`, and build dependencies) while handling many common loaders out of the box. Start with our [Turbopack migration guide](https://nextjs.org/docs/app/guides/migrating/turbopack), written from our experience helping hundreds of teams migrate, which maps common webpack patterns to built-in features and loader equivalents for both developers and coding agents.

We know some projects will still run into edge cases. If a missing loader API or incompatibility is blocking your migration, [report it in our migration discussion](https://github.com/vercel/next.js/discussions/103420). We're actively closing remaining gaps ahead of Next.js 17 and will use those reports to prioritize what to fix next.

## [](#extended-support-for-nextjs-16-lts)Extended support for Next.js 16 LTS

We know many teams, including large enterprises with heavily customized build pipelines, still run webpack in production today and can't rearrange their roadmap overnight.

To give those teams a real runway, we're amending our support policy for Next.js 16. **Next.js 16 LTS will receive critical bug fixes and security updates for at least 18 months after Next.js 17 releases in early 2027, extending support through late 2028.**

In Next.js 16.5, we also added support for [using custom versions of webpack with Next.js](https://nextjs.org/docs/app/guides/custom-webpack), so teams staying on Next.js 16 LTS can keep adopting newer webpack releases through the end of that support window.

## [](#thank-you-to-the-broader-ecosystem)Thank you to the broader ecosystem

Turbopack is only possible because we've been able to learn from and build on the ideas of the broader JavaScript tooling community. We're grateful for our years of collaboration with both the webpack and Rspack teams, and we look forward to continuing to work alongside them and other maintainers across the ecosystem as we build what comes next for Next.js.