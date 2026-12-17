---
title: "Making the web agent-native with WebMCP"
source: "https://vercel.com/blog/making-the-web-agent-native-with-webmcp"
publishedDate: "2026-12-15"
category: "frontend"
feedName: "Vercel"
author: "Eric Dodds"
---

WebMCP is a proposed browser API that lets a web page expose its features as tools that AI agents can call directly. Each tool has a name, a natural-language description, and an optional JSON Schema for its inputs and outputs, so an agent calls `search`, `contact_support`, or `add_to_cart` instead of guessing which button to click.

As of December 2026, WebMCP is experimental and available through origin trials in Chrome and Edge.

## [](#what-is-webmcp)What is WebMCP?

WebMCP tools run in the active tab's JavaScript runtime, using the visitor's existing session and app state without handing that data to the agent. Pages can only register tools over HTTPS in production or on `localhost` during development.

Microsoft and Google engineers [proposed WebMCP](https://github.com/webmachinelearning/webmcp) through the W3C Web Machine Learning Community Group. It's an early draft, not a W3C standard, so expect the API to keep changing.

WebMCP lets agents act extremely quickly on the current page, making it possible to work with your agent in real time. Try drawing alongside your agent at [Pixel Art Studio](https://googlechromelabs.github.io/webmcp-tools/demos/pixel-art-studio/) by Google Chrome Labs to see how it works.

## [](#is-webmcp-the-same-as-mcp)Is WebMCP the same as MCP?

No. WebMCP borrows the [Model Context Protocol (MCP)](https://vercel.com/blog/model-context-protocol-mcp-explained) vocabulary of tools, descriptions, and schemas without implementing the protocol. There is no MCP server, client, or transport. With WebMCP, a page registers tools, and the browser passes discovery and execution calls between the agent and the page. WebMCP defines tools only, omitting MCP resources and prompts.

WebMCP's authors chose a web-native API for two reasons:

-   MCP targets server and process communication, with no model for origins, permissions, the DOM, or tab lifecycles.
    
-   Tying a browser API to an evolving backend protocol would make stability and backward compatibility hard to maintain.
    

Both give models structured tool definitions, but they run in different environments:

Aspect

MCP server

WebMCP

**Where the code runs**

Server process (local or remote)

The active page's JavaScript

**Who calls it**

Any MCP client (IDEs, chat apps, CLI agents)

Agents that can reach the open page (browser agents, extensions, in-page agents)

**How auth works**

Separate credentials (OAuth 2.1 tokens or API keys)

The site's existing session (cookies and app state)

**How tools are discovered**

User or host configures a server URL or command

The open page registers tools (agents must visit it)

**Best for**

Headless agents and workflows that don't need a browser

Interactive tasks in a browser tab, especially alongside a user

## [](#why-webmcp-if-agents-can-click-through-a-ui)Why WebMCP if agents can click through a UI?

Browser automation is slow, brittle, and expensive. Agents have to inspect screenshots, the DOM, or accessibility snapshots, then simulate clicks and typing across multiple turns.

Structured tools are [more reliable](https://developer.chrome.com/docs/ai/webmcp#why_webmcp) because they connect actions to application logic instead of layout markup, so a redesign is less likely to break agent workflows. Schemas also remove form guesswork. Chrome's `submit_application` example tells the agent whether a form expects one full-name field or separate first and last names.

In [Shopify's checkout benchmark](https://shopify.engineering/webmcp), WebMCP cut time per attempt from 27.4 seconds to 10.3 seconds, cost 58% less, and completed 60 of 60 attempts versus 56 of 60 for browser automation.

Tools also run in the page itself, so when a handler updates the visible UI, the user can watch the agent work, step in, or finish the task.

## [](#when-should-i-use-webmcp)When should I use WebMCP?

Use WebMCP when an agent needs to perform actions your UI already supports in a browser, especially alongside a user. Tools also work in headless browsers.

Good fits include multi-step [in-browser workflows](https://developer.chrome.com/docs/ai/webmcp):

-   Support flows that fill forms from a conversation
    
-   Multi-city and multi-passenger travel booking
    
-   Complex date pickers
    
-   Nested settings diagnostics
    

Interactive components fit well too, such as form controls and dialogs built with [UI SDK](https://ui-sdk.dev/) or web terminals in Vercel's `wterm` library.

If no browser is involved, use a backend MCP server. The [explainer](https://github.com/webmachinelearning/webmcp) lists purely server-side task completion as a non-goal.

## [](#which-browsers-support-webmcp)Which browsers support WebMCP?

WebMCP is currently supported by Chrome and Edge, through origin trials. WebKit opposes the proposal, and Mozilla's position is neutral but under review.

Chrome runs an [origin trial](https://developer.chrome.com/origintrials/#/register_trial/4163014905550602241) from Chrome 149 through Chrome 162. Register your site for the trial to enable WebMCP for visitors, or enable `chrome://flags/#enable-webmcp-testing` in your own browser for local testing. Microsoft Edge offers an origin trial listed in the [Edge 150 release notes](https://learn.microsoft.com/en-us/microsoft-edge/web-platform/release-notes/150).

[WebKit's standards position](https://github.com/WebKit/standards-positions/issues/670) is "oppose" (June 2026), citing consent, privacy, and security concerns and preferring HTML and ARIA fixes. [Mozilla's position](https://github.com/mozilla/standards-positions/issues/1412) is "neutral," though a reviewer wrote in December 2026 that it should probably move to "positive" as the proposal adds generic tool calling.

On the agent side, [ChatGPT supports WebMCP](https://help.openai.com/en/articles/20001423-using-site-tools-in-the-chatgpt-desktop-app) only in its desktop app.

Because only Chromium-based browsers are trialing WebMCP and the API is still changing, treat it as a progressive enhancement behind feature detection so unsupported browsers skip registration cleanly.

## [](#what-are-the-two-webmcp-apis)What are the two WebMCP APIs?

WebMCP has an [imperative JavaScript API](https://developer.chrome.com/docs/ai/webmcp/imperative-api) for client-side state and a [declarative HTML API](https://developer.chrome.com/docs/ai/webmcp/declarative-api) for plain HTML forms.

The spec draft defines the imperative API. Pages call `document.modelContext.registerTool()` with a tool object (`name`, `description`, and `execute`, plus optional `title`, `inputSchema`, `outputSchema`, and `annotations`) and an options object containing an `AbortSignal`. The `execute` function returns any JSON-serializable value:

todo-webmcp-tool.js

```
const controller = new AbortController();try {  await document.modelContext?.registerTool(    {      name: "add-todo",      description: "Add a new item to the user's active todo list",      inputSchema: {        type: "object",        properties: {          text: {            type: "string",            description: "The text content of the todo item",          },        },        required: ["text"],      },      async execute({ text }) {        await addTodoItemToCollection(text);        return `Added todo item: "${text}"`;      },    },    { signal: controller.signal }  );} catch (error) {  console.error("Failed to register add-todo tool:", error);}// Unregister the tool when it is no longer relevant.// controller.abort();
```

Run this snippet in a browser ES module (`<script type="module">`) because it uses top-level `await`. `addTodoItemToCollection` is your app code and should update the visible UI so the user sees what the agent did. `registerTool()` rejects on duplicate names, empty names or descriptions, or invalid schemas. Aborting the signal is the only way to unregister a tool.

The declarative API lives in a separate explainer and isn't in the spec draft yet, though Chrome implements a version for trials. Add `toolname` and `tooldescription` to a `<form>` to register it, and remove either attribute to unregister it. Use `toolparamdescription` on controls to describe inputs, or let the browser fall back to `<label>` text or `aria-description`. Add `toolautosubmit` to let an agent submit without waiting:

index.html

```
<form  toolname="search-cars"  tooldescription="Perform a car make/model search">  <input    type="text"    name="make"    toolparamdescription="The vehicle's make (e.g., BMW, Ford)"    required  />  <input    type="text"    name="model"    toolparamdescription="The vehicle's model (e.g., 330i, F-150)"    required  />  <button type="submit">Search</button></form>
```

For JavaScript-handled forms that don't navigate, `SubmitEvent` adds an `agentInvoked` boolean to detect agent calls and a `respondWith()` method, called after `preventDefault()`, to return structured results.

## [](#how-do-agents-find-and-call-webmcp-tools)How do agents find and call WebMCP tools?

Agents reach registered tools differently depending on where they run:

-   **Agents built into the browser** get the tool list directly from the browser. ChatGPT's desktop browser works this way today, and Google says Gemini in Chrome support is coming.
    
-   **Agents running in the page or an iframe** use `document.modelContext.getTools()` and `document.modelContext.executeTool()`. [AI SDK](https://vercel.com/docs/ai-sdk) agents can wrap both calls with `Experimental_WebMCPTransport` from `@ai-sdk/mcp` and `createMCPClient`.
    
-   **Extensions and automation tools** reach the same tools through content scripts or tooling such as `chrome-devtools-mcp`.
    

Registering or unregistering a tool fires `toolchange` on `document.modelContext` so agents refresh their list. On invocation, the browser runs `execute` inside the page with the agent's input and a cancellation `signal` for long-running tools.

Tools exist only while the page is open, so agents must visit a page to find them. There's no cross-site index, and background service worker support for closed tabs remains an open question in the explainer.

## [](#how-do-i-add-webmcp-to-a-next.js-app)How do I add WebMCP to a Next.js app?

Next.js doesn't ship a WebMCP hook yet, so register client-side tools from a Client Component with `useEffect`. If your tools already live in an MCP server, use the `mcp-handler` bridge below instead.

For an in-page agent, `@ai-sdk/mcp` provides an experimental [WebMCP transport](https://ai-sdk.dev/docs/ai-sdk-core/mcp-tools) for `createMCPClient`; the [WebMCP shopping cart recipe](https://ai-sdk.dev/cookbook/next/webmcp-tools) shows the full Next.js flow.

Using the add-todo pattern from earlier, create this component:

components/todo-webmcp-tool.tsx

```
"use client";import { useEffect } from "react";export function TodoWebMcpTool({  onAddTodo,}: {  onAddTodo: (text: string) => Promise<void>;}) {  useEffect(() => {    if (!document.modelContext) {      return;    }    const controller = new AbortController();    document.modelContext      .registerTool(        {          name: "add-todo",          description: "Add a new item to the user's active todo list",          inputSchema: {            type: "object",            properties: {              text: {                type: "string",                description: "The text content of the todo item",              },            },            required: ["text"],          },          async execute({ text }: { text: string }) {            await onAddTodo(text);            return `Added "${text}"`;          },        },        { signal: controller.signal },      )      .catch((error) => {        console.error("Failed to register add-todo tool:", error);      });    return () => {      controller.abort();    };  }, [onAddTodo]);  return null;}
```

Render it from a Client Component parent and memoize `onAddTodo` with `useCallback` so it doesn't abort and re-register on every render. Install `webmcp-types` and add `/// <reference types="webmcp-types" />` to a `.d.ts` file included in your TypeScript config.

`@w3c/webmcp-polyfill` lets you test registration in unsupported browsers, though browser agents still require native support.

To roll WebMCP out to a subset of users, wrap the component in a feature flag. Chrome's docs also note experimental wrappers for React (`use-webmcp-tool`), Angular (dependency injection and Signal Forms), and Vue (`useWebMCP` in `@vueuse/core`).

Apps built with [UI SDK](https://ui-sdk.dev/docs/agents/connect-an-agent/webmcp) don't need per-tool code. Create an agent bridge with `createAgent()`, call `registerTools()` to expose `snapshot`, `query`, and `act` for every UI SDK component on the page, and use your `allow` callback to gate each step.

## [](#how-do-webmcp-and-a-backend-mcp-server-work-together)How do WebMCP and a backend MCP server work together?

Use a backend MCP server for core services and headless workflows that don't need an open tab, and WebMCP for [contextual browser actions](https://developer.chrome.com/docs/ai/webmcp/compare-mcp).

In [`mcp-handler` 2.2.0](https://vercel.com/changelog/webmcp-mcp-handler), we added an experimental WebMCP bridge that exposes an allowlisted subset of server-side MCP tools to browser agents from one set of definitions. Install `mcp-handler` 2.2.0 or later:

Terminal

```
pnpm add mcp-handler@^2.2.0 @modelcontextprotocol/server@2 zod@4
```

Register a `roll_dice` tool in `app/api/mcp/route.ts` and add it to `experimental_webMcp.tools`:

app/api/mcp/route.ts

```
import { createMcpHandler } from "mcp-handler";const handler = createMcpHandler(  (server) => {    server.registerTool(      "roll_dice",      { description: "Roll a six-sided die" },      async () => ({        content: [{ type: "text", text: String(1 + Math.floor(Math.random() * 6)) }],      }),    );  },  {    experimental_webMcp: {      tools: ["roll_dice"],    },  },);export { handler as GET, handler as POST };
```

Load the generated script from your root layout:

app/layout.tsx

```
export default function RootLayout({  children,}: Readonly<{  children: React.ReactNode;}>) {  return (    <html lang="en">      <body>        {children}        <script src="/api/mcp?webmcp-script" async />      </body>    </html>  );}
```

In supporting browsers, the script lists your endpoint's tools, registers allowlisted ones with `modelContext.registerTool()`, and proxies calls to `/api/mcp` using same-origin session cookies without browser-side OAuth. Unsupported browsers ignore it. If you also load `@w3c/webmcp-polyfill`, load it first and use `defer` instead of `async` on both scripts so they run in order.

The allowlist is not access control; it only chooses which tools the script registers. Anyone can still call `/api/mcp` directly, so authenticate every request, such as with [`withMcpAuth`](https://vercel.com/docs/mcp/deploy-mcp-servers-to-vercel#enabling-authorization) set to `required: true` and a verifier that [accepts session cookies](https://github.com/vercel/mcp-handler/blob/main/docs/AUTHORIZATION.md#browser-session-cookies-for-webmcp).

Use the bridge for server-side actions that return data directly, and client-side WebMCP tools for anything that must update the visible UI or client caches. Bridged calls run on the server and don't sync client state, which Shopify ran into when bridging server cart tools left the storefront UI out of sync.

The bridge registers tools once per script load without refreshing, and only titles and `readOnlyHint` carry over from MCP annotations. See the [`mcp-handler` WebMCP guide](https://github.com/vercel/mcp-handler/blob/main/docs/WEBMCP.md) for current limits.

## [](#how-do-i-test-webmcp-tools)How do I test WebMCP tools?

With `chrome://flags/#enable-webmcp-testing` enabled, Chrome offers three testing options:

-   **Chrome DevTools:** Use the [WebMCP pane in the Application panel](https://developer.chrome.com/docs/devtools/application/webmcp) to list tools, inspect logs, run tools manually, and catch schema errors.
    
-   **Model Context Tool Inspector extension:** Test natural-language tool calls on live demos or your own app. Calling tools with Gemini requires a Gemini API key.
    
-   **Example agentic Chrome extension:** Google's [example agent extension](https://github.com/GoogleChromeLabs/webmcp-extension/) runs a local Node.js server built with the [AI SDK](https://ai-sdk.dev/) to test OpenAI, Google, and Anthropic models, or an on-device model via Chrome's Prompt API.
    

For coding agents, `chrome-devtools-mcp` exposes experimental `list_webmcp_tools` and `execute_webmcp_tool` tools behind `--categoryExperimentalWebmcp`.

## [](#is-webmcp-secure)Is WebMCP secure?

WebMCP security is shared between the browser, which controls which pages and frames can register and see tools, and your site, which controls what each tool does when called.

Both APIs are gated by the `tools` Permissions Policy, which defaults to `self`. Top-level pages and same-origin iframes can register tools; cross-origin iframes are blocked unless embedded with `allow="tools"`, and blocked `registerTool()` calls reject with `NotAllowedError`. Registered tools stay hidden from cross-origin frames unless you list trusted origins in `exposedTo`.

Chrome extensions can query and run WebMCP tools through content scripts, and [Chrome's security guide](https://developer.chrome.com/docs/ai/webmcp/secure-tools) warns that indirect prompt injection can't be prevented in the model alone. In your page and backend:

-   Treat tool arguments as untrusted form input, and validate them before changing state.
    
-   Register only the tools relevant to the active view, and abort the rest on navigation.
    
-   Mark tools that return external or user-generated text with `annotations: { untrustedContentHint: true }`.
    
-   Keep server-side authorization and ownership checks in place.
    

For sensitive actions like purchases or deletions, set `annotations: { consequentialHint: true }`. The hint is advisory, so agents decide whether to ask for confirmation. OpenAI says ChatGPT asks before completing purchases, deleting resources, or sending messages, and that site or tool instructions can't authorize these actions.

The spec doesn't yet define a standard way for a tool to pause and ask the user for input or confirmation. [Issue #165](https://github.com/webmachinelearning/webmcp/issues/165) and [issue #50](https://github.com/webmachinelearning/webmcp/issues/50) track that discussion.

## [](#who-is-using-webmcp)Who is using WebMCP?

### [](#shopify)Shopify

Shopify ships [WebMCP storefront tools](https://shopify.dev/docs/api/web-mcp) on every Liquid storefront and on Hydrogen 2026-10 storefronts rendering `ShopifyScripts` (on by default; opt out with `webMcp={false}`), plus [Checkout WebMCP](https://shopify.dev/docs/agents/carts-and-checkout/checkout-webmcp) on eligible checkouts.

Checkout registers `get_checkout`, `update_checkout`, `navigate_to_storefront`, and `complete_checkout` (marked with `consequentialHint` and requiring buyer confirmation), plus `navigate_checkout` on three-page checkouts.

### [](#vercel)Vercel

We're building WebMCP support across our open-source libraries:

-   [UI SDK](https://ui-sdk.dev/docs/agents/connect-an-agent/webmcp), in beta for React, Vue, Svelte, Solid, Web Components, and Angular, registers its components through one `registerTools()` call. Your `allow` callback and the `data-agent-confirm`, `data-agent-hidden`, and `data-agent-secret` attributes control what an agent can see and change.
    
-   [wterm](https://wterm.dev/webmcp), our browser terminal library, exposes `list_terminals`, `read_terminal`, `type_in_terminal`, and `press_terminal_keys`, opted in per terminal via `webmcp`. Setting `readOnly: true` blocks agents from typing or pressing keys.
    
-   [`mcp-handler` 2.2.0](https://vercel.com/changelog/webmcp-mcp-handler) bridges allowlisted server-side MCP tools to browser agents through one generated script.
    
-   The [WebMCP transport](https://ai-sdk.dev/docs/ai-sdk-core/mcp-tools) in `@ai-sdk/mcp` lets AI SDK agents call a page's tools, as the [shopping cart recipe](https://ai-sdk.dev/cookbook/next/webmcp-tools) shows.
    

## [](#other-common-questions)Other common questions

### [](#what-happened-to-navigator.modelcontext-and-unregistertool\(\))What happened to `navigator.modelContext` and `unregisterTool()`?

Both were removed as the draft evolved. Chrome replaced `unregisterTool()` with `AbortSignal` in Chrome 148, and replaced `navigator.modelContext` with `document.modelContext` in Chrome 152.

### [](#how-do-pages-handle-tools-that-register-asynchronously)How do pages handle tools that register asynchronously?

Chrome 160, currently in Beta, adds `document.modelContext.waitForToolsUntil()`, which accepts a promise so browser agents know asynchronous registration is still in progress. Agents stop waiting after 10 seconds.

### [](#how-long-should-tool-descriptions-and-outputs-be)How long should tool descriptions and outputs be?

[Chrome's security guide](https://developer.chrome.com/docs/ai/webmcp/secure-tools) recommends keeping tool and parameter names to 30 characters, parameter descriptions to 150, tool descriptions to 500, and tool outputs to 1,500 characters, though those budgets may change. Shopify also notes that a tool's schema shape steers agents more reliably than prose descriptions.

### [](#do-other-browser-agents-plan-to-support-webmcp)Do other browser agents plan to support WebMCP?

Yes. The WebMCP [implementation status page](https://github.com/webmachinelearning/webmcp/blob/main/implementation-status.md) lists Brave's Leo AI chat starting with Brave 1.102.2, expected January 5, 2027, and Meta Ray-Ban Display as coming soon. Google [has said](https://developer.chrome.com/blog/chrome-at-io26) Gemini in Chrome will support WebMCP, though it hasn't shipped as of December 2026.

## [](#why-webmcp-matters)Why WebMCP matters

Most web apps already have the client-side logic, validation, and user session an agent needs. WebMCP exposes that logic in a few lines of JavaScript or HTML so agents can take defined actions while users watch in their own tab.

### [](#get-started-with-webmcp)Get started with WebMCP

Start with one or two tools behind feature detection. If you use UI SDK, follow its [WebMCP guide](https://ui-sdk.dev/docs/agents/connect-an-agent/guide). If you already run a backend MCP server, allowlist its tools with the [`mcp-handler` bridge](https://vercel.com/changelog/webmcp-mcp-handler).

To hand the first pass to a coding agent, paste this prompt. The agent proposes tools and waits for your go-ahead before writing code:

## [](#webmcp-resources)WebMCP resources

-   [Chrome WebMCP documentation](https://developer.chrome.com/docs/ai/webmcp): API guides and testing setup
    
-   [WebMCP explainer and spec repository](https://github.com/webmachinelearning/webmcp): Community Group explainer, draft spec, and open issues
    
-   [Chrome Platform Status](https://chromestatus.com/feature/5117755740913664): Chrome feature tracking entry
    
-   [Chrome origin trial registration](https://developer.chrome.com/origintrials/#/register_trial/4163014905550602241): Register a site for the Chrome origin trial
    
-   [WebMCP demo source](https://github.com/GoogleChromeLabs/webmcp-tools/tree/main/demos): Sample WebMCP apps from GoogleChromeLabs
    
-   [Deploy MCP servers on Vercel](https://vercel.com/docs/mcp/deploy-mcp-servers-to-vercel): Docs for `mcp-handler`, plus the [`mcp-handler` WebMCP changelog](https://vercel.com/changelog/webmcp-mcp-handler)
    
-   [UI SDK WebMCP documentation](https://ui-sdk.dev/docs/agents/connect-an-agent/webmcp): Register UI SDK components as WebMCP tools with `registerTools()`
    
-   [AI SDK WebMCP shopping cart recipe](https://ai-sdk.dev/cookbook/next/webmcp-tools): Connect an AI SDK chat agent in Next.js to page-registered WebMCP tools
    
-   [Model Context Protocol (MCP) explained: An FAQ](https://vercel.com/blog/model-context-protocol-mcp-explained): Companion FAQ on backend MCP servers
    
-   [Agent skills explained: An FAQ](https://vercel.com/blog/agent-skills-explained-an-faq): Companion FAQ on reusable agent instructions