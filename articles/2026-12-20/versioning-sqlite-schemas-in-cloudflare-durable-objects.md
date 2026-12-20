---
title: "Versioning SQLite Schemas in Cloudflare Durable Objects"
source: "https://blog.master.dev/versioning-sqlite-schemas-in-cloudflare-durable-objects/"
publishedDate: "2026-12-18"
category: "css"
feedName: "Frontend Masters Blog"
author: "Adam Rackis"
---

Cloudflare’s Durable Objects are an incredibly interesting, useful feature. I’ve written about them a [few](https://blog.master.dev/durable-objects-on-cloudflare/) [times](https://blog.master.dev/making-the-most-of-vercels-ai-sdk-with-cloudflare-durable-objects/) in the past: they’re a nice complement to Cloudflare’s serverless Workers. They have stable identities, come with persistent SQLite storage, and even have WebSocket support out of the box.

**Note:** There is a legacy version of Durable Object storage that uses a different form of KV storage than what’s discussed in this post, without any SQLite. We’re not discussing that here, and any new DOs you create should use the storage mechanisms discussed here. Just be sure you specify it in your Wrangler file:

  `"migrations": [     {       "tag": "v1",       "new_sqlite_classes": ["TestDurableObject"],     },   ],`Code language: JSON / JSON with Comments (json)

## Versioning SQLite

Instantiated Durable Objects have a consistent identity, derived from a unique name you provide. Your application logic decides how exactly these identities are managed: one per user, etc. Each DO instance will get its own persistent SQLite database; it can be evicted and discarded when inactive, then recreated by Cloudflare as needed, without losing its persistent storage.

This post explains how to manage this persistent storage given the on-demand nature of Durable Objects. SQLite out of the box is wonderful, but managing your schema requires a small amount of forethought and diligence. Over any span of time, you might push two or three schema updates to your SQLite DB. If you do that while some of your Durable Object instances are hibernating, which will likely always be the case for any web application at scale, then those Durable Object instances will be multiple schema updates behind when they are eventually woken and invoked.

In this post, we’ll put together a versioning system for your database. We’ll look at tracking and updating your DB’s current version while applying missing schema updates in a **transactionally safe** way.

## Running These Demos Yourself

The code in this post is from [this repo](https://github.com/arackaf/durable-object-kv-testing). Demos will be under different git tags, noted below.

## Introducing (DO) KV Storage

Durable Objects have their own key-value storage. Please don’t confuse this with [Workers KV Storage](https://developers.cloudflare.com/kv/), which [I just wrote about](https://blog.master.dev/key-value-storage-in-cloudflare-workers/). Workers KV Storage is globally distributed and eventually consistent. Durable Objects themselves have their own KV storage which is strongly consistent, and in fact backed by their own SQLite storage.

In fact, Cloudflare provides an API for you to run KV updates, _as well as_ SQLite commands **within a single SQLite transaction**. This is exactly what we need.

## DO SQLite and KV Overview

We can read, write, and delete KV values with `this.ctx.storage.kv.get(key)`, `this.ctx.storage.kv.put(key, value)`, and `this.ctx.storage.kv.delete(key)`.

For SQLite, we can run queries via the `exec` method.

`this.ctx.storage.sql.exec;`Code language: TypeScript (typescript)

That returns an object with several helpers on it. Here’s a method to read all tables within our SQLite database. This will be useful to see which schema migrations have run, and which have not.

  `getTables(): string[] {     return this.ctx.storage.sql       .exec<{ name: string }>("SELECT name FROM sqlite_master WHERE type = 'table' ORDER BY name")       .toArray()       .map((row) => row.name);   }`Code language: TypeScript (typescript)

### Transactions

Lastly, there’s an API to run SQLite and KV commands (which, again, are backed by SQLite) inside of a transaction.

`this.ctx.storage.transactionSync(() => {});`Code language: TypeScript (typescript)

Any KV or SQLite commands you run within this callback will either all succeed together, or atomically roll back if an error is thrown.

I have a demo of this in the repo linked above, under the `kv-transactional-support` tag.

Let’s take a look.

## KV SQLite Versioning Demo

I had Claude cook up some DDL scripts to simulate changing schemas over time, along with a map of version number to an import of that script:

`const migrationLookup: Record<number, () => Promise<{ default: string }>> = {   1: () => import("./migrations/version1.sql?raw"),   2: () => import("./migrations/version2.sql?raw"),   3: () => import("./migrations/version3.sql?raw"),   4: () => import("./migrations/version4.sql?raw"),   5: () => import("./migrations/version5.sql?raw"),   6: () => import("./migrations/version6.sql?raw"),   7: () => import("./migrations/version7.sql?raw"),   8: () => import("./migrations/version8.sql?raw"),   9: () => import("./migrations/version9.sql?raw"),   10: () => import("./migrations/version10.sql?raw"), };`Code language: TypeScript (typescript)

**Note:** The `?raw` on my imports, which allows raw importing of text, is a Vite feature. If you’re using a different bundler, you may need to adjust that code.

`version1.sql` looks like this, and the same pattern follows for the rest:

`CREATE TABLE version1 (   value VARCHAR(50) );`Code language: SQL (Structured Query Language) (sql)

And here’s the Durable Object I had Claude put together:

``export class TestDurableObject extends DurableObject<Env> {   getTables(): string[] {     return this.ctx.storage.sql       .exec<{ name: string }>("SELECT name FROM sqlite_master WHERE type = 'table' ORDER BY name")       .toArray()       .map(row => row.name);   }    getVersion(): string | null {     const version = this.ctx.storage.kv.get("version");     return version === undefined ? null : JSON.stringify(version);   }    async setVersion(version: number, fail: FailMode = null): Promise<void> {     const kv = this.ctx.storage.kv;     const currentVersion = kv.get<number>("version") ?? 0;     if (currentVersion >= version) {       return;     }      // Load every migration's SQL first: transactionSync can't await.     const migrations: string[] = [];     for (let v = currentVersion + 1; v <= version; v++) {       const { default: sql } = await migrationLookup[v]();       migrations.push(sql);     }      this.ctx.storage.transactionSync(() => {       for (const sql of migrations) {         this.ctx.storage.sql.exec(sql);         if (fail === "IN-SQL") {           throw new Error("Simulated failure: IN-SQL (after first migration)");         }       }       if (fail === "AFTER-SQL") {         throw new Error("Simulated failure: AFTER-SQL (after all migrations)");       }        kv.put("version", version);       if (fail === "AFTER-VERSION") {         throw new Error("Simulated failure: AFTER-VERSION (after version was set)");       }     });   }    clear(): void {     this.ctx.storage.transactionSync(() => {       for (let v = 1; v <= 10; v++) {         this.ctx.storage.sql.exec(`DROP TABLE IF EXISTS version${v}`);       }       this.ctx.storage.kv.delete("version");     });   } }``Code language: TypeScript (typescript)

## Running the Demo

I similarly whipped up this simple UI to see it in action.

![A demo UI with a Durable Object ID field set to "do #1", a version input, a failure mode dropdown set to "No failure", and Set version, Clear version, and Read buttons. The Tables list shows only \_\_miniflare\_do\_name and the Version panel says "No version set".](https://i0.wp.com/blog.master.dev/wp-content/uploads/2026/12/versioning-do-sqlite-1-scaled.jpg?resize=2560%2C678&quality=89&ssl=1)

We can call any Durable Object into existence and read the version set, if any. We can then ask it to upgrade to a given version. We can also specify if we want an error thrown at any time: after the KV version is set; after some; or even after all migrations have been applied. The method we saw above takes all this, runs everything, and throws the error requested, if any.

If we run a version upgrade without any errors specified, we do indeed see the new tables for that version.

![The same demo UI after setting the version to 3. The Tables list now shows \_\_miniflare\_do\_name, \_cf\_KV, version1, version2, and version3, and the Version panel shows 3.](https://i0.wp.com/blog.master.dev/wp-content/uploads/2026/12/versioning-do-sqlite-2-scaled.jpg?resize=2560%2C672&quality=89&ssl=1)

And interestingly, after our first successful version update, we also see a new table, `_cf_KV`, which is where Cloudflare stores our KV data for that particular DO instance.

## Implementing Actual Versioning

Implementing actual, genuine versioning is just a variation on what we’ve already seen. We just move the `setVersion` method’s logic into the constructor and remove the forced exceptions.

That, plus a new top-level constant with the version number.

Here’s the updated Durable Object.

`import { DurableObject } from "cloudflare:workers";  const migrationLookup: Record<number, () => Promise<{ default: string }>> = {   1: () => import("./migrations/version1.sql?raw"),   2: () => import("./migrations/version2.sql?raw"),   3: () => import("./migrations/version3.sql?raw"),   4: () => import("./migrations/version4.sql?raw"),   5: () => import("./migrations/version5.sql?raw"),   6: () => import("./migrations/version6.sql?raw"),   7: () => import("./migrations/version7.sql?raw"),   8: () => import("./migrations/version8.sql?raw"),   9: () => import("./migrations/version9.sql?raw"),   10: () => import("./migrations/version10.sql?raw"), };  const CURRENT_VERSION = 1;  export class TestDurableObject extends DurableObject<Env> {   constructor(ctx: DurableObjectState, env: Env) {     super(ctx, env);      ctx.blockConcurrencyWhile(async () => {       await this.setVersion(CURRENT_VERSION);     });   }   getTables(): string[] {     return this.ctx.storage.sql       .exec<{ name: string }>("SELECT name FROM sqlite_master WHERE type = 'table' ORDER BY name")       .toArray()       .map(row => row.name);   }    getVersion(): string | null {     const version = this.ctx.storage.kv.get("version");     return version === undefined ? null : JSON.stringify(version);   }    async setVersion(version: number): Promise<void> {     const kv = this.ctx.storage.kv;     const currentVersion = kv.get<number>("version") ?? 0;     if (currentVersion >= version) {       return;     }      // Load every migration's SQL first: transactionSync can't await.     const migrations: string[] = [];     for (let v = currentVersion + 1; v <= version; v++) {       const { default: sql } = await migrationLookup[v]();       migrations.push(sql);     }      this.ctx.storage.transactionSync(() => {       for (const sql of migrations) {         this.ctx.storage.sql.exec(sql);       }        kv.put("version", version);     });   } }`Code language: TypeScript (typescript)

The one new piece is that my constructor wraps the version updating logic in a call to `blockConcurrencyWhile`.

`ctx.blockConcurrencyWhile(async () => {`Code language: TypeScript (typescript)

That method blocks any code from running on this DO until that callback is finished (or until a 30-second timeout is reached). This is exactly what we need to prevent anything from running until our SQLite schema is in the state we want.

### Our Updated Demo

The UI now takes a Durable Object ID, and provides one button to read the same things as before.

![Three Durable Object panels, each with a Read button. "my do demo 1" lists the tables \_cf\_KV, version1, and version2 at version 2, while "my do demo 2" and "my do demo 3" list \_cf\_KV and version1 at version 1.](https://i0.wp.com/blog.master.dev/wp-content/uploads/2026/12/versioning-do-sqlite-3-scaled.jpg?resize=2560%2C1314&quality=89&ssl=1)

When initially accessing these Durable Objects, the Read button will immediately display the `_cf_KV` and `version1` tables.

### Bumping Versions

Here’s the neat part. If we pull a few DOs up in our UI, click the Read button, and then change our `CURRENT_VERSION` constant to 2, re-deploy to Cloudflare, and then, on the same page we already have open, simply click the Read button again, we should (hopefully) immediately see a new `version2` table.

When a Durable Object adopts our updated, now deployed code, its in-memory instance is recreated. This causes our constructor to run again, blocking any requests from being handled until our schema-updating code has finished. That’s this code here:

`ctx.blockConcurrencyWhile(async () => {`Code language: TypeScript (typescript)

And it works! In the pic above, I ran this on all 3 Durable Objects seen. Then I bumped `CURRENT_VERSION` to 2 in the DO, re-deployed, and then clicked Read again in that top DO, and saw the new table.

**Note:** Updates to Durable Objects are eventually consistent. This makes sense: anything we deploy on Cloudflare is available anywhere in the world. For Durable Objects in particular, DOs can defer upgrading to newly deployed code for up to 5 minutes. This means that for a small amount of time some DOs would simply continue running old code, on the old schema, before upgrading, seeing our changes, and halting request handling so our `ctx.blockConcurrencyWhile` block can execute.

That updated code is on the `initial-versioning-poc-demo` tag.

## Wrapping Up

Durable Objects are one of my favorite Cloudflare offerings. The built-in WebSocket and SQLite support is wonderful. This post looked at their key-value storage, which can really tie everything together.

It’s backed by the same SQLite storage, is strongly consistent, and can even participate in transactions with that same SQLite storage. We looked at using it to help version our SQLite schema, but there are endless other possibilities for it, which hopefully this post inspires.