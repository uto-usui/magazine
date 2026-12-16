---
title: "How we make Vercel Flags fast"
source: "https://vercel.com/blog/how-we-make-vercel-flags-fast"
publishedDate: "2026-12-15"
category: "frontend"
feedName: "Vercel"
author: "Luis Meyer"
---

Over 25 billion flag evaluations run on [Vercel Flags](https://vercel.com/docs/flags/vercel-flags) every day. Each one happens in your application's memory and resolves in under a millisecond, and flag updates reach every region globally in about a second.

Evaluations stay fast because they don't touch the network. Your application still needs the current rules before its first evaluation, though, and it needs to know when those rules change. Checking with the Flags service on every evaluation would make each request wait on the network, even when nothing has changed.

Because Vercel Flags is built into Vercel, we can work on both sides of that problem. We fetch flag rules during builds, reuse incoming requests to tell your application when those rules change, and distribute updates close to where your applications are already running.

## [Copy link to heading](#from-your-dashboard-to-your-application)From your dashboard to your application

[Vercel Flags](https://vercel.com/blog/vercel-flags-platform-native-feature-flags) is the preferred feature flag provider built into Vercel. You can manage flags and targeting rules from your Vercel dashboard while your application reads them with [Flags SDK](https://flags-sdk.dev/), a library that works with multiple flag providers.

Here's how you could connect a `new-checkout` flag to Vercel Flags:

flags.ts

```
import { flag } from 'flags/next';import { vercelAdapter } from '@flags-sdk/vercel';export const newCheckout = flag({  key: 'new-checkout',  adapter: vercelAdapter,});
```

Connecting the new-checkout flag to Vercel Flags

Vercel Flags sends your application its flag definitions and targeting rules in a JSON document we call the **datafile**. With the Vercel adapter, Flags SDK keeps these rules in memory so your application can evaluate flags without making a network call. Here's what the `new-checkout` flag would look like in a production datafile:

datafile.json

```
{  "projectId": "prj_...",  "environment": "production",  "revision": 42,  "configUpdatedAt": 1792430460000,  "definitions": {    "new-checkout": {      "variants": [false, true],      "environments": {        "production": {          "rules": [            {              "conditions": [[["user", "email"], "endsWith", "@vercel.com"]],              "outcome": 1            }          ],          "fallthrough": 0        }      }    }  }}
```

The datafile's rules, revision, and update timestamp

Rules refer to variants by index, so `new-checkout` is `true` if the email address you pass to Flags SDK ends in `@vercel.com` and `false` otherwise.

Because the datafile holds every flag in a project, one read can serve all the evaluations in a request. For those 25 billion evaluations, applications read a datafile about 75 million times a day, either from memory or from the Flags service.

For your application to evaluate flags this way, Flags SDK needs an initial datafile and a way to replace it when you make changes in the Vercel dashboard.

## [Copy link to heading](#preparing-flags-ahead-of-time)Preparing flags ahead of time

Our first approach was for each [Vercel Function](https://vercel.com/docs/functions) instance to open a stream to the Flags service and wait for a datafile before it could evaluate a flag. That long-lived connection stayed open to receive later updates.

Instead, we moved that initial fetch into the build that prepares your application for deployment. With [build-time embedding](https://vercel.com/docs/flags/vercel-flags/sdks/core#embedded-definitions), Vercel includes the datafile in your application bundle so each function instance starts with a copy it can load immediately. This lets your application start with the flag state configured in Vercel at build time, rather than reverting to defaults defined in code.

Since flags can change after the build, Flags SDK still needs to check whether or not its bundled datafile is up to date.

To make that check cheaper, Flags SDK sends the revision of its existing datafile in an `X-Revision` header when it opens a stream. If the versions match, the Flags service responds with a small `primed` confirmation instead of the full file. In the last week of November, 86% of streams started with a `primed` response, letting Flags SDK keep the datafile it already had.

But even a small response still means a network round trip before a new instance can evaluate a flag.

### [Copy link to heading](#checking-for-changes-without-making-another-request)Checking for changes without making another request

To remove that round trip, we reused requests that Vercel was already routing to your application. [Global Config](https://vercel.com/docs/global-config) uses the Vercel proxy to add configuration versions to incoming requests, so we extended that mechanism to flags.

After the Flags service stores a new datafile, the Flags API records when it changed in a global DynamoDB table. Then, as the Vercel proxy routes an incoming request to your function, it reads that timestamp from the regional replica or an in-memory cache and adds it to the request as a header:

request-headers.txt

```
x-vercel-flags-config-versions: flags_<projectId>=1792430460000
```

The project ID and configuration update timestamp

Flags SDK compares the timestamp in the header with `configUpdatedAt` in its local datafile. In this example, they match, so even a new function instance can evaluate `new-checkout` from the bundled rules without contacting the Flags service.

We also started parsing the bundled JSON as soon as the Flags SDK client is created, so the first flag read can use rules that are already loaded. Together, these changes [cut p75 Flags SDK initialization from over 70 ms to 10 ms](https://vercel.com/changelog/vercel-flags-starts-7x-faster-and-no-longer-extends-function-duration) for new function instances whose bundled datafile was already current.

p75 Flags SDK initialization

Before

\>70 ms

After

10 ms

Internal testing. New instance with a current bundled datafile.

p75 Flags SDK initialization in internal testing, with a current embedded datafile

Since we released the version header in October, the Flags service has handled about 7.5 million HTTP requests a day across all projects, including requests to open streams from older SDK versions and backends outside Vercel.

### [Copy link to heading](#when-the-versions-differ)When the versions differ

When a request carries a newer timestamp, Flags SDK asks the Flags service for an updated datafile. Until that timestamp reaches the regional DynamoDB replica, requests can still carry the previous one, so the SDK keeps using its existing rules.

To avoid making reads wait for every refresh, Flags SDK uses stale-while-revalidate when its local copy was confirmed current within the last few seconds. The application keeps evaluating flags with that copy while the updated file loads in the background for subsequent requests. If it's been longer, or if a new function instance starts with an outdated bundled datafile, the read waits for the refresh to finish.

For applications without the version header, such as a backend running outside Vercel, a stream lets the Flags service deliver updates directly. If that connection drops, Flags SDK tries to reconnect, then falls back to HTTP polling after repeated failures so it can keep checking for changes. The last datafile remains available throughout recovery, although a read may wait for a refresh attempt before using that copy.

## [Copy link to heading](#making-the-fetch-faster)Making the fetch faster

To keep those fetches fast, we run the Flags service in 19 regions around the world, close to where your applications are already running.

The Flags API stores flags individually in DynamoDB, then assembles the project's rules into a single datafile after each edit so applications can fetch them together. These files contain configuration across environments and can grow to 10 MB, beyond DynamoDB's 400 KB item limit, so the Flags service stores them in S3. Each application receives only the rules for its environment.

Each region could then cache the datafile and fetch it from S3 again once the copy expires. If you turn off a flag during an incident, though, you want that change to take effect without waiting for the cache to expire. A shorter time to live (TTL) would reduce that wait at the cost of more S3 requests, but it still wouldn't deliver updates to applications with open streams.

So after writing a new datafile to S3, the Flags service sends a notification through Amazon SNS to an Amazon SQS queue in each region. A worker picks up the notification and tells the regional Flags service to fetch the new file, without waiting for an application to request it.

Across the 19 regions, the median time from a datafile update to a worker picking up its notification was 947 ms, with p99 at 3.48 seconds. This starts the regional refresh, so requests arriving before the new file is ready can still receive the previous version. Running applications pick up the new rules when Flags SDK refreshes its datafile.

## [Copy link to heading](#one-fetch-can-serve-a-whole-region)One fetch can serve a whole region

To make regional refreshes more efficient, we wanted a single fetch from S3 to serve all the Flags service instances in a region. Those instances, called pods, share a Valkey cache.

When a pod handles a request for a datafile, it checks its own memory first, then Valkey, and fetches from S3 only if neither cache has a copy. To cover missed update notifications, those copies expire after seconds in pod memory and hours in Valkey.

The pod handling a regional update notification fetches the new datafile from S3 and saves it in Valkey. The pod then records the change in a Valkey stream, an append-only log every pod reads, so the other pods know to discard their old copies from memory.

Pods with open Flags SDK streams load the new file from Valkey and push it to connected applications. Other pods wait until a request needs the file, then load it from the same shared cache.

## [Copy link to heading](#fast-flags-at-every-layer)Fast flags at every layer

Much of the work behind a fast flag read happens before the read itself. Builds prepare the initial rules, incoming requests carry the information needed to check them, and regional services prepare updates as flags change. Building Flags into Vercel lets us coordinate that work across the platform, removing waits before they reach your application and shortening the fetches it still needs to make.

You can [get started with Vercel Flags](https://vercel.com/docs/flags/vercel-flags) on any plan. If you're already using Vercel Flags, update to `@flags-sdk/vercel` 1.5.3 or later and redeploy to get the request version header and eager parsing improvements.