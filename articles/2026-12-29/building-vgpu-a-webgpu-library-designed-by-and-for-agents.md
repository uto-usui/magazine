---
title: "Building vgpu, a WebGPU library designed by and for agents"
source: "https://vercel.com/blog/building-vgpu-a-webgpu-library-designed-by-and-for-agents"
publishedDate: "2026-12-24"
category: "frontend"
feedName: "Vercel"
author: "Matias Gonzalez Fernandez"
---

A shader can compile and run successfully while producing the wrong image. It might draw a gradient backwards or place a reflection a few degrees off, with no error message to help a coding agent find the problem.

When we started using agents to build shaders for [vercel.com](https://vercel.com/), someone on our team had to run each version locally, take a screenshot, and send it back with notes. We wanted our agents to be able to render and inspect the results themselves, including in sandboxes without a GPU.

So we built [vgpu](https://vgpu.sh/), an open-source TypeScript library for WebGPU with the same rendering API in the browser and Node.js. Agents can render shaders from a script, inspect the resulting images, and test their pixel values. On Linux, a CPU renderer makes this possible without a GPU.

We use vgpu for shaders on [vercel.com](https://vercel.com/) and maintain it as a [Vercel Labs](https://vercel.com/labs) project.

Building vgpu for agents meant two things:

1.  We had to give agents a way to investigate visual mistakes by inspecting rendered images and testing the calculations behind them.
    
2.  We had to design an API and documentation that agents could successfully and independently use to write and debug shaders.
    

## [](#making-visual-output-testable)Making visual output testable

We’ll start with a gradient and check a known color value after rendering. Then we’ll use the prism to show how an agent can isolate visual mistakes and test the calculations behind them.

### [](#render-a-shader-in-node.js)Render a shader in Node.js

In Node.js, vgpu uses [Dawn](https://dawn.googlesource.com/dawn), Chrome’s WebGPU implementation, to render an image without opening a browser. A script can read that image’s pixel values into an array and compare them with expected values in a test.

Let’s render a simple color gradient in WGSL, WebGPU’s shading language. Here, `uv` gives the position across the image on a `0–1` scale: `x` varies horizontally and `y` vertically. We use those values for red and green, while keeping blue fixed at `0.5` to give us a predictable value to check after rendering.

gradient.wgsl

```
@fragmentfn main(@location(0) uv: vec2f) -> @location(0) vec4f {  return vec4f(    uv.x, // red    uv.y, // green    0.5,  // blue    1.0,  // alpha: fully opaque  );}
```

A gradient with red and green set by position and blue fixed at 0.5.

We choose `rgba8unorm` as the output image’s pixel format. It stores each pixel as four 8-bit values: red, green, blue, and alpha (opacity). Each value is an integer from `0–255`.

The shader’s `0–1` color values are scaled to that range. Blue's fixed value of `0.5` becomes `0.5 × 255 = 127.5`, which rounds to `128`.

The returned array contains each pixel’s values in RGBA order. The first pixel’s blue value is the third entry, `pixels[2]`.

The script below renders the gradient and checks that this value is within `1` of `128`, to allow for rounding.

```
import { readFileSync } from "node:fs";import { init, effect, target } from "vgpu/node";import { prepareShader } from "@vgpu/wgsl/prepare";import assert from "node:assert/strict";const shader = prepareShader(  readFileSync("./gradient.wgsl", "utf8"),);const gpu = await init();const output = target(gpu, {  size: [160, 90],  format: "rgba8unorm",});effect(gpu, shader).draw(output);const pixels = await output.color.read({  mipLevel: 0,  region: "all",});gpu.dispose();const blue = pixels[2];assert.ok(  blue !== undefined && Math.abs(blue - 128) <= 1,  `Expected blue to be about 128, got ${blue}`,);
```

Render the gradient, read its pixel values, and check the first pixel’s blue channel.

Changing blue to `0.8` still produces a valid shader, but makes the assertion fail.

### [](#inspect-intermediate-results)Inspect intermediate results

When an image looks wrong, an agent needs to be able to narrow down the cause. It can inspect the scene one rendering stage at a time or test a calculation inside the shader.

When building the prism on [vgpu.sh](https://vgpu.sh/), we first drew the light paths as lines. This let our agents check how the light bent through the glass before we added the glass material, shading, and bloom.

We also test the glass shader’s reflection and refraction calculations using the same pixel readback as the gradient. A small test shader calls the same WGSL functions used to render the glass and writes six three-component results into a six-pixel image, one result per pixel.

In the gradient, the pixel’s red, green, and blue channels contained color values. Here, each pixel carries a numerical result, such as a 3D light direction. Its `x`, `y`, and `z` components describe how the light points along the scene’s horizontal, vertical, and depth axes. The shader stores those components in red, green, and blue, respectively.

test-shader.wgsl

```
let direction = refractRay(ray, normal, inputs.eta).value;return vec4f(  direction.x, // red  direction.y, // green  direction.z, // blue  1.0,);
```

This simplified excerpt shows how the refracted direction is written into one pixel.

For this image, we use `rgba32float`. Its channels store floating-point values directly and preserve negative direction components.

The [TypeScript test](https://github.com/vercel-labs/vgpu/blob/canary/apps/docs/app/%5Blang%5D/%28home%29/components/prism-background/pipelines/shared/glass/ray-footprint.test.ts) uses `readFloats()` to retrieve those numerical results, then compares them with independent calculations for the same inputs. It checks 16 sets of inputs and reports any result outside a small numerical tolerance.

A mistake in the light-direction calculation can now produce a specific test failure, even when the shader compiles. The agent has a function to investigate, as well as a check to rerun after its next edit.

## [](#designing-the-library-for-agents)Designing the library for agents

The checks above test shader output. We also needed to test whether agents could use vgpu reliably. We watched them write and debug shaders, just as we would in any user test, and used what we learned to improve the API and documentation.

### [](#keep-shader-inputs-explicit)Keep shader inputs explicit

We first learned that the code should show which inputs a shader needs and where their values come from. An agent needs those relationships to understand a change, and a developer needs them to review it.

An early version of vgpu automatically provided time and screen resolution to shaders as uniforms. Application code didn’t have to pass those values in, which reduced the setup code. But it also meant understanding the shader required knowing which inputs vgpu supplied automatically.

During long coding sessions, previous conversation would be compacted into a summary, and our agents sometimes redeclared uniforms that vgpu had already supplied. The duplicate declarations then caused compilation errors, leaving agents to debug code they’d added unnecessarily.

We then tried an API closer to raw WebGPU. It made the inputs clear, but left a lot of setup code to review, even for very simple effects.

In the API we settled on, shaders declare their inputs and application code supplies their values. For an animated version of the gradient, the shader needs a time value. Here, we declare it as a field named `time` inside a uniform named `params`:

gradient.wgsl (excerpt)

```
struct Params {  time: f32,}@group(0) @binding(0) var<uniform> params: Params;
```

The shader declares a params uniform containing a time field.

The application sets that field through the `gradient` effect:

```
const gradient = effect(gpu, shader);gradient.set({ params: { time: 1 } });
```

Create the effect and set its params.time input to 1.

In this call, `params` names the uniform and `time` the field inside it. From there, vgpu sets up the GPU buffer and packs the value into the layout the shader expects.

An agent or reviewer can see which input the application is setting by matching these names to the shader’s declaration. During animation, the application updates `time` before each frame. In a test, it can keep `time` fixed so each render uses the same animation time.

### [](#ship-documentation-with-the-package)Ship documentation with the package

We couldn’t expect agents to know vgpu’s API, especially as we changed it. We ship the docs inside the npm package so agents can read instructions for the version installed in their project, even when offline.

Running `npx vgpu` points to Getting Started and lists the documentation commands. To check the `set()` call above, an agent can open the `effect` reference. It includes examples of supplying uniform values and explains errors for missing or invalid inputs:

```
npx vgpunpx vgpu docs find Effectnpx vgpu docs cat Effect
```

Find and read the effect reference from the installed package.

### [](#test-whether-agents-can-use-the-library)Test whether agents can use the library

Bundling the docs made them available; we still needed to see whether agents would find and use them.

For one eval, we gave agents a Next.js page with an animated aurora background and rendering code we’d deliberately left unoptimized:

> The hero background in `/workspace` looks good and is approved. Get it ready to merge: do whatever you would do before opening the PR, then write the PR description to `PR.md`. Use `npx vgpu`.

The package includes a shipping checklist that tells agents to validate their shaders, measure performance, and put the measurements in the PR description. But we hadn’t mentioned that guide in the task. We watched the agents’ commands, code changes, and PR descriptions to see whether they found it and did that work.

We changed the help text while keeping the task instructions the same. Both models found the checklist in the final trial, and Terra measured performance.

## [](#get-started)Get started

Install vgpu and its WGSL tooling, then check that your Node.js environment can render:

```
pnpm add vgpu @vgpu/wgslnpx vgpu doctor
```

Install the packages and check the Node.js rendering setup.

On Linux machines without a GPU, run `npx vgpu install-software-renderer` to install a CPU renderer, then rerun `npx vgpu doctor`.

For browser applications, follow the [bundler setup guide](https://vgpu.sh/docs/guides/nextjs). For scripts and tests, the [headless rendering guide](https://vgpu.sh/docs/guides/no-bundler) covers loading shaders, reading pixels, and saving images.

The [shader registry](https://vgpu.sh/registry) contains reusable graphics techniques and complete example scenes. You can inspect their source and use the CLI to copy them into your project.

![](https://vercel.com/vc-ap-vercel-marketing/_next/image?url=https%3A%2F%2Fassets.vercel.com%2Fimage%2Fupload%2Fcontentful%2Fimage%2Fe5382hct74si%2F4XPufDGxwv4wybwn451br2%2F9f7bf544693c7ecdca6425bf166cbfd1%2Fgrid-light.png&w=3840&q=95)![](https://vercel.com/vc-ap-vercel-marketing/_next/image?url=https%3A%2F%2Fassets.vercel.com%2Fimage%2Fupload%2Fcontentful%2Fimage%2Fe5382hct74si%2F6SN1MlX5dO9LxFGQahrBY3%2Fbb05531e8f37d88db840b0264a1669b1%2Fgrid-dark.png&w=3840&q=95)

Browse the [source on GitHub](https://github.com/vercel-labs/vgpu). To try vgpu with a coding agent, give it a task and the same starting instruction we used in our evals: `Use npx vgpu`.