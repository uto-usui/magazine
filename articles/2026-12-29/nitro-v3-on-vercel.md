---
title: "Nitro v3 on Vercel"
source: "https://vercel.com/blog/nitro-v3-on-vercel"
publishedDate: "2026-12-24"
category: "frontend"
feedName: "Vercel"
author: "Pooya Parsa"
---

![](https://vercel.com/vc-ap-vercel-marketing/_next/image?url=https%3A%2F%2Fassets.vercel.com%2Fimage%2Fupload%2Fcontentful%2Fimage%2Fe5382hct74si%2F7apHdzCzwNqdmBuTaIxYxh%2F281216226f66211a0581bd14936bfecc%2Fnitro-v3-hero-compact-light_2x.png&w=1920&q=95)![](https://vercel.com/vc-ap-vercel-marketing/_next/image?url=https%3A%2F%2Fassets.vercel.com%2Fimage%2Fupload%2Fcontentful%2Fimage%2Fe5382hct74si%2F1Bd3mQAgtnX4fG9nmSj5Kl%2Feff1be28628a347ba0e5d3f1d9a35151%2Fnitro-v3-hero-compact-dark-black_2x.png&w=1920&q=95)

Nitro v3 is [stable](https://nitro.build/blog/v3), and already in production at Vercel.

Nitro is an open source server framework for APIs, web apps, and agents. v3 is a full rewrite built on standard Web APIs, with a smaller core and faster builds than v2. You can write a standalone Nitro server or use an existing app as its entry point, then deploy to Vercel or other platforms.

We’re running Workflow Server, the backend for Vercel’s [Workflow SDK](https://workflow-sdk.dev/), on Nitro v3 at about 500 million requests a day.

## [](#running-workflow-server-on-nitro)Running Workflow Server on Nitro

Workflow Server has 120 API routes for REST requests, streams, and WebSocket connections. We wanted a lighter server for that workload.

Our request handlers already used the standard `Request` and `Response` APIs that Nitro supports, so we moved them to Nitro, keeping the existing business logic and middleware. An adapter preserved request tracing and HTTP method behavior, including automatic `HEAD` and `OPTIONS` responses.

We compared production traffic before and after the migration, including more than 1.4 billion requests on Nitro. We analyzed REST, streaming, and WebSocket traffic separately to account for changes in traffic mix after the rollout. Here are the results:

-   **Median latency for recording workflow run events fell by more than half**, from roughly 150 ms to 70 ms.
    
-   **REST API function p99 latency fell 13%**, from 3,279 ms to 2,841 ms.
    

Peak memory use also fell 6% on prewarmed compute and 8% on the cold-start path.

## [](#new-vercel-integrations)New Vercel integrations

At build time, Nitro’s Vercel preset generates the server bundle and deployment configuration for the features you enable.

You can now set memory, maximum duration, and regions for individual routes with `vercel.functionRules` in `nitro.config.ts`. Here, report generation gets more time and memory, and order routes run near their database in London.

```
import { defineConfig } from 'nitro';export default defineConfig({  vercel: {    functionRules: {      '/api/reports/**': { maxDuration: 800, memory: 4096 },      '/api/orders/**': { regions: ['lhr1'] },    },  },  routeRules: {    '/catalog/**': { proxy: 'https://api.example.com/**' },  },});
```

Report functions get 4 GB of memory and an 800-second execution limit. The same config pins order routes to London and proxies catalog requests at the CDN.

The `/catalog/**` rule becomes a CDN rewrite, so those requests go straight to the external API. They don’t invoke a Function or run Nitro middleware. Rules with advanced proxy options, such as custom upstream request headers, stay in the server.

![An application request passes through a Nitro Function to a database. A catalog proxy request goes directly from the CDN to an external API.](https://vercel.com/vc-ap-vercel-marketing/_next/image?url=https%3A%2F%2Fassets.vercel.com%2Fimage%2Fupload%2Fcontentful%2Fimage%2Fe5382hct74si%2FaJOxJAuuaRoBW2QLWKHRp%2F7a29d5c699690133d8594429d318563b%2Fnitro-routes-light.png&w=3840&q=95)![An application request passes through a Nitro Function to a database. A catalog proxy request goes directly from the CDN to an external API.](https://vercel.com/vc-ap-vercel-marketing/_next/image?url=https%3A%2F%2Fassets.vercel.com%2Fimage%2Fupload%2Fcontentful%2Fimage%2Fe5382hct74si%2F7BXl8FKzj1AhkLXazOqrle%2F626b5c7accb87324d1b6ad66b3c923b7%2Fnitro-routes-dark-0A0A0A.png&w=3840&q=95)

Example request paths for a Nitro app on Vercel.

The same Nitro app can also process queue messages and run scheduled tasks:

-   [**Vercel Queues**](https://vercel.com/docs/queues): Define triggers in your Nitro config and process messages with the `vercel:queue` runtime hook in a Nitro plugin.
    
-   [**Vercel Cron Jobs**](https://vercel.com/docs/cron-jobs): Nitro’s experimental tasks feature maps your `scheduledTasks` configuration to Cron Jobs at build time.
    

See more in the [Nitro on Vercel docs](https://nitro.build/deploy/providers/vercel).

## [](#get-started)Get started

Create a new project with `npx nitro@latest create`. Then run `vercel deploy` from the project directory. Vercel detects Nitro and deploys your routes as Vercel Functions on [Fluid compute](https://vercel.com/docs/fluid-compute).

You can also deploy the [Nitro template](https://vercel.com/new/clone?repository-url=https%3A%2F%2Fgithub.com%2Fvercel%2Fvercel%2Ftree%2Fmain%2Fexamples%2Fnitro). If you’re upgrading from v2, start with the [migration guide](https://nitro.build/docs/migration).