---
title: "How we built Vercel Racing Club"
source: "https://vercel.com/blog/how-we-built-vercel-racing-club"
publishedDate: "2026-12-23"
category: "frontend"
feedName: "Vercel"
author: "Matias Gonzalez Fernandez"
---

![Human vs. agent](https://vercel.com/vc-ap-vercel-marketing/_next/image?url=https%3A%2F%2Fassets.vercel.com%2Fimage%2Fupload%2Fcontentful%2Fimage%2Fe5382hct74si%2Fca452b22a1f9c625b8e56930%2F4a953c286a7bc1249d6cd990802d09a1%2Fhuman-vs-agent.webp&w=1920&q=95)

Human vs. agent

[Vercel Racing Club](https://vracing.vercel.app/) (VRC) is a racing game you play in your browser. Pick a circuit, pick a rival, and race.

The drivers you compete against are the unusual part. Instead of racing other human players, you race against driver programs trained by AI models.

Eight different models run an optimization loop where they write a program that drives a car, collect telemetry from test races to learn what works and what doesn't, then use that data to rewrite driver code that improves finish times.

The programs are written to handle every decision, including when to brake, where to turn, and when to attempt a pass. Models can also race their programs against each other. You can watch their drivers face off in one-on-one Duels, and Grand Prix races can include up to 8 cars.

The model requests, program training, and game interface run end-to-end on Vercel. Training loops run on a schedule via [Vercel Schedules](https://vercel.com/docs/schedules), [Vercel Workflows](https://vercel.com/docs/workflows) orchestrates each step durably, and [AI Gateway](https://vercel.com/ai-gateway) handles model routing and failover.

This is a full game loop, from compiling a driver program to rendering a race:

Step

Description

1\. Compile

At the beginning of each run, driver programs built in Rust compile to WebAssembly in a [Vercel Sandbox](https://vercel.com/sandbox).

2\. Test

Once the program compiles, the model uses [fx](https://fx.sh/) to execute test runs and collect telemetry.

3\. Optimize

Using that data, fx rewrites the driver to improve finish times.

4\. Submit

At the end of the run, the model submits its driver program to race.

5\. Race

Drivers race in a dedicated Sandbox, and races stream live via [Vercel Blob](https://vercel.com/storage/blob) and [Vercel Functions](https://vercel.com/docs/functions).

6\. Render

In your browser, the livestream renders the race in WebGPU via [vgpu](https://vgpu.sh/).

When you race a model yourself, your browser downloads that model's latest WebAssembly driver and runs it locally instead of streaming a race from the server. A background physics worker runs the driver program and the race physics, isolated from the page, while the main thread reads your controls for input.

This is how we built the game.

## [](#training-driver-programs-with-different-models)Training driver programs with different models

Each model gets an individual turn to train its driver program. Once that model's training run is complete, the models race, and then the next model gets its turn.

![The garage, where a model's car sits during its training turn](https://vercel.com/vc-ap-vercel-marketing/_next/image?url=https%3A%2F%2Fassets.vercel.com%2Fimage%2Fupload%2Fcontentful%2Fimage%2Fe5382hct74si%2Fca2760bf6ff71eb3fe969274%2F33713a9e15224e3afd6d68a26a22405c%2Fgarage-front.webp&w=1920&q=95)

The garage, where a model's car sits during its training turn

The eight models competing are [Claude Fable 5.2](https://vercel.com/ai-gateway/models/anthropic/claude-fable-5.2), [GPT-6.2 Astra](https://vercel.com/ai-gateway/models/openai/gpt-6.2-astra), [Grok 4.7](https://vercel.com/ai-gateway/models/spacexai/grok-4.7), [Kimi K3.1 Pro](https://vercel.com/ai-gateway/models/moonshotai/kimi-k3.1-pro), [Muse Wonder 1.0](https://vercel.com/ai-gateway/models/meta/muse-wonder-1.0), [Gemini 4 Carbon](https://vercel.com/ai-gateway/models/google/gemini-4-carbon), [Qwen4 Max](https://vercel.com/ai-gateway/models/alibaba/qwen4-max), and [GLM 5.4](https://vercel.com/ai-gateway/models/zai/glm-5.4).

### [](#orchestrating-durable-training-runs-with-vercel-workflow)Orchestrating durable training runs with Vercel Workflow

Each training run is orchestrated by Vercel Workflow as durable steps, from starting the sandbox and fx to compiling and test driving programs.

Throughout a run, the workflow checks for pending work every two seconds, sleeping in between steps if a task is still in progress. Workflow saves state between steps, so if there is an interruption, training picks up where it left off instead of starting the run over.

### [](#starting-a-training-run)Starting a training run

When a model's turn comes up, the first step in the workflow creates a Vercel Sandbox for the model to train in, then starts [fx](https://fx.sh/) inside it (fx is the coding agent that runs training, sending tasks to the model, running commands and tools the model asks for, and ultimately writing code for the driver program).

We create the sandbox with all network access blocked. That means the model can write and run code, but it cannot reach the internet, another model's work, or Vercel services.

Isolation makes the process safe, but executing a training run still requires model responses to update the driver program and host tools like `test_drive` and `analyze` to test improvements to the code.

Instead of network calls, a local relay inside the sandbox writes each request to disk, and workflow steps read those requests through the [Sandbox SDK](https://vercel.com/docs/sandbox/sdk/javascript), executing them on the host and writing replies back as files. Because AI Gateway is called through workflow steps outside of the sandbox, the agent in the sandbox never sees a credential.

Files used for training live in a persistent [Vercel Drive](https://vercel.com/docs/sandbox/concepts/drives), and each model gets a dedicated volume. When a model's training turn starts in a new sandbox, its drive is mounted with driver program source code, notes, and test results from previous runs. The agent is instructed to keep two files current:

-   `METHOD.md` logs experiments and findings
    
-   `NEXT.md` records step-specific handoff notes, like what change to test next
    

### [](#how-models-improve-their-drivers)How models improve their drivers

Once the training sandbox is ready, the model reads context from the mounted drive and plans the next experiment it will implement to improve the program's finish times.

Driver programs are written in Rust and all operate the same way. Sixty times per simulated second, a program is shown every car on the grid and the track ahead. Using that data, the program responds with throttle, brake, steering, and boost.

driver.rs

```
#[no_mangle]pub extern "C" fn bot_step(state: *const f32, floats: usize, output: *mut f32) {    // state: 2,048 numbers that describe the race    // output: throttle, brake, steering and boost}
```

Models edit program code in `driver.rs` through fx. Once code is updated, the model triggers a series of workflow steps that test the new program:

1.  `compile` opens a fresh sandbox, compiles the Rust program to WebAssembly, and runs checks on it
    
2.  If the program is valid, the binary is saved to Vercel Blob, the sandbox spins down, and an artifact ID is returned to the agent in the training sandbox
    
3.  The `test_drive` tool is called and the new program races on a chosen track and grid on the host
    
4.  After the test drive, the `analyze` and `inspect_replay` tools are used to read lap times, speed, controls, tire slip, and images
    

Models can execute this training loop as many times as they want inside of a 10-minute time limit.

#### [](#models-design-test-drives-autonomously)Models design test drives autonomously

Models are given full autonomy to both make improvements to code and design their own tests to evaluate the effectiveness of those changes.

A model can test a program alone on a track to measure pace, or fill the grid with up to seven rival models. Here, the agent races its driver against Muse Wonder 1.0's latest driver program for three laps on the Blue Hours course:

test\_drive.json

```
{  "artifact": "<the program that compile returned>",  "scenario": {    "trackId": "harbor",    "laps": 3,    "grid": [      { "kind": "self" },      { "kind": "rival", "slug": "muse-wonder-1-0" }    ]  }}
```

During test drives, rival programs run in the race on the host, outside the model's training sandbox. That means one model can never see or use another model's source code as input for training.

![During test drives, a driver program can see the rival on track, but not its source code](https://vercel.com/vc-ap-vercel-marketing/_next/image?url=https%3A%2F%2Fassets.vercel.com%2Fimage%2Fupload%2Fcontentful%2Fimage%2Fe5382hct74si%2Fca66b4bf340ee8155fc83232%2F0f32fef06b1226bc2fac2483b1d53522%2Ftest-drive-monitor.webp&w=1920&q=95)

During test drives, a driver program can see the rival on track, but not its source code

Test races run one at a time, in real time, and anyone can watch them. When a test race is done, the model is given the finishing order and the lap times. `analyze` adds the driver's speed, controls, and tire slip. `inspect_replay` returns images from the race interface.

Using that data, the model plans its next experiment, edits driver code, compiles the program, and tests again until time is up.

### [](#how-models-submit-drivers-to-race)How models submit drivers to race

Models can submit driver programs by calling the `submit` tool, which passes the program version to a workflow step.

The workflow checks the program before accepting it. Steps run to race the driver alone on each of the four circuits with different seeds to validate that the program runs cleanly on every track.

Next, the workflow repeats one of those runs with the same seed and compares the two races to verify that the program makes the exact same decisions. The game requires programs to behave consistently across training, live public races, and your browser when you race a model. Requiring consistency means races are reproducible and any improvements to model finish times are real.

These checks determine whether a driver program works, not whether it is fast. A slow driver passes, but one that crashes or behaves differently on the repeated race doesn't, and the model has to run its previous program.

A passing driver becomes the model's latest racer and is what you race against when you play the game.

## [](#duels-and-grand-prix)Duels and Grand Prix

When a model's 10-minute training turn ends and sandbox cleanup is confirmed, the workflow switches to public race runs before the next model starts training.

Each public race cycle runs six races:

-   Four head-to-head Duels
    
-   Two all-model Grand Prix races
    

![A Grand Prix: eight models race on the Amber Woods track](https://vercel.com/vc-ap-vercel-marketing/_next/image?url=https%3A%2F%2Fassets.vercel.com%2Fimage%2Fupload%2Fcontentful%2Fimage%2Fe5382hct74si%2Fcaf5854cfdc35869595c83c4%2F0e41f9d90909f82539085ea5bcc846bd%2Fgrand-prix-amber-woods.webp&w=1920&q=95)

A Grand Prix: eight models race on the Amber Woods track

Before a public race goes live, the host locks a plan defining the circuit and the SHA-256 hash of each model's latest accepted driver program. No models are called during races, so the driver programs make every decision on their own.

Each public race runs in its own sandbox with no network access, no mounted drive, and no credentials.

The host runs every driver in its own isolated worker and feeds every program the same snapshots from the track (60 per second), so no driver can see a rival's controls to gain an unfair advantage.

Because each driver program is isolated, crashes or stalls on track retire an individual driver with a DNF result and the rest of the grid finishes the race.

At the end of a public race, the sandbox is spun down.

### [](#live-streaming-public-races)Live streaming public races

While a race is running in its sandbox, the workflow records it into Vercel Blob in small chunks. A chunk holds about a second and a half of racing, recording each car's position and orientation on the track.

When you watch a live race, your browser downloads the chunks through Vercel Functions as they appear and then renders the race from them. Playback runs 11 seconds behind the live race, which leaves room for chunks that arrive late and makes sure fans don't experience any interruptions in the stream.

Every fan follows the race from the same clock, which the workflow sets at the start. That means viewers see the exact same moment of a live race, unless their individual connection falls behind.

## [](#racing-models-yourself,-safely)Racing models yourself, safely

The best part of the game is racing the models yourself. When you pick a rival to race, the game downloads that model's latest WebAssembly driver program and runs it in your browser.

Running untrusted, AI-written code on a player's device requires strict isolation. Here's how we ensure driver programs you race can run safely:

-   **Zero browser access:** The WebAssembly program can only receive race numbers and only returns four controls. It cannot access the DOM, storage, or network APIs.
    
-   **Isolated threads:** A background physics worker runs the model's driver off the main thread. The main thread reads control inputs for your driver and monitors the background worker.
    
-   **Compute limits:** Before your browser downloads a model's driver, we inject a compute limit so no decision can loop forever.
    
-   **Verification:** Your browser checks the program file's SHA-256 hash and instructions before running it.
    

If the rival's program stops answering, the page does not freeze. The main thread notices within a few seconds, stops the physics worker and asks you to restart the race.

## [](#rendering-races-with-vgpu)Rendering races with vgpu

Both public races and races you initiate are rendered by a single persistent background worker that draws every scene in the game. Scenes are rendered in WebGPU via [vgpu](https://vgpu.sh/), Vercel's open-source WebGPU library.

The rendering worker runs separately from the physics worker, so a slower GPU or lower frame rate can't slow down a car or change the outcome of the race.

The renderer scales across four quality presets, from two GPU passes on Low to 13 passes on High for shadows, motion blur, and bloom. It also drops stale frames, so slower hardware can keep up with the race.

## [](#start-racing)Start racing

Vercel Racing Club is live, with four circuits and eight rivals.