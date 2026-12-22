---
title: "AI can’t see (yet)"
source: "https://sidebar.io/out/50267"
publishedDate: "2026-12-22"
category: "design"
feedName: "Sidebar"
---

Recently, I spent a long time at a museum staring at Jackson Pollock’s _One: Number 31, 1950_. As I did, I’d see shapes, like faces, silhouettes of animals, letters and numbers, dancing stick figures, and tangles of branches and leaves. It was fascinating and entertaining and deeply interesting (if you’ve never seen a Jackson Pollock up close, you should try it sometime). And as I was staring, I also wondered: if I fed this image to an AI bot, what would it say?

So I copied the image into ChatGPT (Astra 6.2), and said: “Take a look at this image. What do you see?”

![](https://sidebar.io/images/ai-cant-see-1.jpg)

Jackson Pollock, _One: Number 31, 1950_. Source: [The Museum of Modern Art, New York](https://www.moma.org/collection/works/78386). © Pollock-Krasner Foundation / Artists Rights Society (ARS), New York

Here’s its response:

> I see a densely layered abstract painting composed of splattered, poured, and seemingly flung paint.
> 
> -   **Color:** Charcoal black, muted turquoise, white, gray, and earthy browns over a warm beige ground.
> -   **Composition:** An almost continuous field of marks, without an obvious focal point. The density diminishes slightly toward the edges.
> -   **Form:** Long, sweeping gestures interspersed with fine filaments, irregular pools, and tiny droplets.
> -   **Depth:** Overlapping layers create a sense of spatial complexity despite the relatively flat surface.
> -   **Rhythm:** An interplay between large, loosely organized movements and much finer, seemingly stochastic details.
> 
> There are suggestions of tangled vegetation, neural networks, and branching organic structures, but no clearly identifiable representational objects.
> 
> What is particularly striking is that the image appears chaotic locally but remarkably balanced globally. It has structure without an immediately apparent organizing principle. It strongly resembles Jackson Pollock’s _One: Number 31, 1950_.

ChatGPT used phrases like “I see,” “a sense of spatial complexity,” “seemingly stochastic details,” and “remarkably balanced.” It’s eerily similar to how a human might describe the scene.

Even before this conversation, I’ve been haunted by a question: **can AI see**? When I uploaded this image to the chat, did it take in the whole image and build its description from the entangled mesh of colors, shapes, and aesthetics in front of it? Or did it only perform a convincing magic trick, finding a few recognizable patterns from its training data and extrapolating the rest, guessing that a Jackson Pollock painting would contain “sweeping gestures interspersed with fine filaments”? Did it write “appears chaotic” because it really found the scene chaotic, or because “appears” sits in a billion art history books in ChatGPT’s training data waiting to be the next most likely token?

So for the past few months, I’ve gone deep on how AI takes in the visual world. I’ll keep saying “AI,” because that’s what we call these things, but I mean one specific kind: the multimodal large language models behind Gemini, Claude, and ChatGPT. These AI models are doing more and more design work every day: products like Claude Design are pitched directly at replacing people like me, and even Figma is shipping tools to automate the work of design. My hypothesis is that if these models see the way I do, they’ll soon design as well as I do, or better; if they don’t, my job is safe for now.

To say it right away, I don’t think that today’s AI sees like we do. But this conclusion turned up a lot of far deeper questions, like what, exactly, “seeing” really is. It turns out that _why_ AI can’t see, and the signs that this might change soon, are vastly more interesting than the simple answer.

## Seeing

You might think that you’re seeing this sentence, but you aren’t. What you’re really seeing is a confident guess. Your brain makes this guess in near-real-time, from a trickle of fuzzy, upside-down signals traveling through your optic nerve into the visual cortex at the back of your skull.

The way that our eyes scan and our brains interpret the world around us is built up from hundreds of thousands of years of evolution to handle the overwhelming amount of visual information we’re constantly subjected to. This process is biased by evolution: organisms who specialized to see certain predators and prey survived and passed on their genes. Those biases, in turn, lead us in how we build the world around us. Everything from the materials of our buildings to the size of the font on the site you’re reading now is chosen to take advantage of your visual information processing pipeline. Things are designed to be seen.

It’s this exact kind of seeing I mean when I argue that AI can’t see.

Now, similarly to our brains, AI _does_ receive electrical inputs based on the wavelengths of light present in an image. I’ll call this **perception** and quickly say that AI does perceive the world. But single-cell organisms perceive the world, too. It’s not _that_ impressive.

Humans — along with many animals, and maybe even plants — do more than just perceive. We **reason** about those perceptions. We judge distance, size, and speed; we understand relationships; we spot patterns and infer cause and effect. This reasoning allows us to react to our context.

Some things can perceive but not reason about perceptions. The separability of the two actions is the key to understanding AI’s shortcomings; our frontier AI models are excellent at the former but lousy at the latter. So to see what AI is missing, let’s first go deeper into how our reasoning is deeply connected to the way we see.

### How humans see

Humans, like most animals, have eyes thanks to a series of (extremely) gradual iterations in our physiology. The first things you could call “eyes” appeared in trilobites more than half a billion years ago.[1](#fn1) Everything that came after was a feedback loop in evolutionary development, where flaws in our physiology were balanced by fixes in neurobiology, and vice versa. The result is a miraculous, but compromised, system.

#### Sensing

Visual perception starts when photons hit your retina. There, 100 million light-sensitive cells turn the light into electrical signals.[2](#fn2) Those signals get piped through a million nerve fibers in the optic nerve.[3](#fn3) That’s about a hundred light-sensitive cells for every nerve fiber. By the time the signal leaves your eye, your retina has already done a lot of processing. What remains criss-crosses into your brain, moving through the thalamus, finally arriving at the visual cortex at the back of your skull.

![](https://sidebar.io/images/visual-pathway/pathway.png)

Some fibers from each eye cross at the optic chiasm. Signals travel through the thalamus to the primary visual cortex at the back of the brain. Brain surface from the [MNI ICBM 2009c template](https://nist.mni.mcgill.ca/icbm-152-nonlinear-atlases-2009/), © 1993–2004 Louis Collins, McConnell Brain Imaging Centre, Montreal Neurological Institute, McGill University

In addition to the fundamental signal loss going from retina to visual cortex, we lose information to a litany of flaws in our visual senses. Here’s a sampling:

-   Our eyes are wired inside-out. The light-sensing cells in your eyes face _away_ from the light; your optic nerves have to loop back through a hole in your retinas to reach your brain. This means there’s a blind spot in your visual field. (Octopuses developed eyes the right way around, and have no blind spot!)
-   Your sharpest vision comes from a tiny patch of the retina called the fovea. You can still see color out of the corner of your eye, but fine details are harder to make out. Hold your thumb up at arm’s length: that’s about the size of the world you’re seeing in full focus at any instant.
-   Your eyes constantly dart around in movements called saccades. The image sweeps across your retina, but your sensitivity to some kinds of visual changes drops during the movement. You rarely notice the blur. Not convinced? Look in a mirror. Focus on your left eye, then your right. You’ll never see your own eyes move.

![](https://sidebar.io/images/visual-pathway/eye.png)

Nerve fibers run across the front of the retina and leave the eye through the optic disc, which has no photoreceptors.

There are many more issues with our visual sensing apparatus. You can see the defects if you know where to look.

This is the Hermann grid:

![A grid of black squares separated by white lines.](https://sidebar.io/images/ai-cant-see-2.png)

After Ludimar Hermann (1870)

You’re seeing gray spots in the grid that aren’t really there.

Jury’s still out on exactly why you see the dots. One explanation is that the cells feeding information to your optic nerve don’t work independently of each other. Light hitting one cell causes adjacent cells to become less sensitive, leaving dark spots in light areas.[4](#fn4)

Optical illusions like this one let us catch our visual apparatus in action. Here, the physical mechanics of our eyes produce experiences that don’t match reality (we call these _apparatus illusions_). For creatures who rely on our eyesight to navigate the world, we have pretty lousy eyes.

Fortunately, our brains do most of the work of seeing for us.

#### Constructing

To make up for all the information that’s lost between the outside world and the interior of our brains, your visual cortex is constantly filling in the gaps. To reason about reality, your brain turns the two-dimensional image hitting your retina into a full 3D model of the world, making its best guess about ambiguous stimuli.

In the 1860s Hermann von Helmholtz dubbed this process “unconscious inference.” He argued that perception is just your brain’s hypothesis about what reality (called the distal stimulus) caused the pattern of light that is hitting our retinas (called the proximal stimulus).[5](#fn5) To pick one “true” distal scene from the many possible proximal environments that could cause it, you have to make assumptions based on your prior experience. Some of these priors formed in your lifetime, but most come from hundreds of millions of years of evolution.

Our brains are finely attuned to how the physical world works. For example, light usually falls from above. Shapes are continuous behind the things that block them. Pieces that move around together usually belong to one same thing. Shadows and reflections can dim or brighten surfaces without changing their actual color. So we tend to make assumptions about our perceptions that follow the physical rules of reality.

Again, optical illusions show us how these assumptions work. _Inference illusions_ are ones mediated by your visual cortex’s best guess at the distal stimulus. This one is Adelson’s checker-shadow illusion:[6](#fn6)

![A checkerboard with a green cylinder casting a shadow across it. Square A is a dark square in the light; square B is a light square in the cylinder’s shadow.](https://sidebar.io/images/ai-cant-see-3.png)

© 1995 [Edward H. Adelson](https://web.archive.org/web/20261205152438/https://persci.mit.edu/gallery/checkershadow)

Are the squares labeled A and B the same color, or different?

Measured pixel-to-pixel, the squares are exactly the same color. But all your prior experience is shading (ha) your perception. If it were a real cylinder on a real checkerboard, it’d be correct to assume that A is _really_ darker than B (shadows reduce the light reflected from a surface; square B is sending the same amount of light as A; therefore if evenly lit, B would reflect more light; therefore B must be lighter). So that’s what you’re seeing right now: your brain’s guess at the reality of what’s in this image.

It’s important to take a second and really feel what’s going on here. You can read my explanation, and truly and deeply believe that A and B are the same color. But you can’t see them as anything other than different. Your conclusion and your perception disagree, and the perception wins.

#### Reasoning

After reconstructing the world around you, your brain has two different ways of reasoning about visual information.

The **ventral stream** runs down toward your temporal lobe and classifies content: it recognizes objects, faces, and scenes, and passes what it finds to a region at the front of the temporal lobe that neuroscientists call a semantic hub, where neurons associated with the word “dog,” the sound of a bark, and the sight of a dog all activate together.[7](#fn7) The ventral stream pairs visuals with words. The **dorsal stream**, running up toward your parietal lobe, works without words. It handles spatial relationships, like where things are, how they’re oriented, and how to reach for them.

![](https://sidebar.io/images/visual-pathway/streams.png)

The two visual streams: ventral, down into the temporal lobe, and dorsal, up into the parietal lobe. Brain surface from the [MNI ICBM 2009c template](https://nist.mni.mcgill.ca/icbm-152-nonlinear-atlases-2009/), © 1993–2004 Louis Collins, McConnell Brain Imaging Centre, Montreal Neurological Institute, McGill University

We know there are two routes because we’ve studied people who only have one. In one such case, a woman named DF suffered carbon monoxide poisoning that damaged her ventral stream. As a result, despite her eyes working normally, she could no longer recognize objects by sight or describe their shape or orientation.

Researchers showed DF a slot in a disc and asked which way it was oriented, but she couldn’t say. She couldn’t even match its angle by turning a card in her hand. Then they asked her to slide the card through the slot like a letter into a mailbox. She rotated the card to the correct angle and slipped it through.[8](#fn8) Visual information was reaching DF’s brain, but she couldn’t consciously _see_ it.

There are also people with the opposite condition, called optic ataxia: they can see and describe an object but struggle to grab it, especially when it’s in their periphery.[9](#fn9) The conclusion here is that our ability to describe what we see isn’t the only sign of visual processing. We see also incorporate of the abstract shapes and relationships of objects when reasoning about them.

To further illustrate this aspect of visual reasoning, here’s another experiment. In 1971, Roger Shepard and Jacqueline Metzler timed people answering the following problem: is object B a rotated view of object A or a differently-shaped object?[10](#fn10)

A B

After Shepard and Metzler (1971)

Shepard and Metzler found that the more rotation between the two views, the longer people took to answer. When you solve this problem, you’re mentally turning the object over in your head. Researchers see this on in brain scans, where the parietal cortex — squarely in the dorsal (wordless) stream — lights up when subjects are solving these kinds of puzzles.[11](#fn11)

Shape rotating is reasoning. It involves comparing, testing, and arriving at a verdict. It happens in the non-verbal branch of our reasoning architecture (it’s also a task where today’s best models score worse than 99 out of 100 people).[12](#fn12)

So our own visual reasoning happens in two parts. One runs through a semantic hub that names what we see, and the other skips language entirely.

![](https://sidebar.io/images/visual-pathway/hub.png)

Sight, sound, and words converge on the semantic hub at the front of the temporal lobe. Brain surface from the [MNI ICBM 2009c template](https://nist.mni.mcgill.ca/icbm-152-nonlinear-atlases-2009/), © 1993–2004 Louis Collins, McConnell Brain Imaging Centre, Montreal Neurological Institute, McGill University

In fact, people with aphasia — severe loss of their language faculties — can still do arithmetic, play chess and find their way around a room. The composer Vissarion Shebalin, for example, kept writing music after two strokes left him severely aphasic.[13](#fn13)

That’s how we see. Our visual system has gone through half a billion years of evolution with no single guiding principle, arriving at two parallel processing pathways in our brains. LLMs were designed by engineers in about a dozen years, to operate on language. As we’ll see, that leaves them with half of the equation.

### How AI “sees”

AI’s mechanism for interpreting visual information is most influenced by its recent history. The breakaway application of AI has been to _language_ — code, AI assistants, summarizers, and prose generators. So, to use the information in images, AI needs to transform images into the same raw material that it employs for text-based reasoning: tokens.

You may have heard the word “tokens” a lot, so I want to be very specific about what a token is. **A language model represents each token with a mathematical vector, an arrow to a single point in a space of meaning.** This is way more abstract than saying “a token is a short word or a piece of a word like ‘cat’ or ‘-ing,’” but hopefully it’s more useful.

Take the word “left,” which has multiple meanings. The token vector for “left” in “turn left at the light” and the token for “left” in “she left an hour ago” start out identical, just like their words. But token vectors can be transformed smoothly as they move through the layers of LLMs. Words don’t have that property; if tokens were just words, LLMs would have a hard time with the ambiguity of language.

The genius of LLMs is how they use a token’s surrounding context to push and pull the vector around through the model’s reasoning layers to disambiguate meaning and make predictions about what comes next. The “turn” token pulls “left” towards the directional sense of the word and means that it’ll be likely to predict more words like “destination,” “crosswalk,” and “highway.” The “she” token pulls “left” toward a verb, and the rest of the sentence narrows it to “departing” — making “work,” “town,” and “without” more likely.

All this pushing-of-vectors makes LLMs spectacularly good at language, which is full of ambiguities decoded through context clues. But put yourself in an AI researcher’s shoes: how should we use this same approach when working with images instead of text?

Many multimodal LLMs (MLLMs) follow the same basic pattern. First, the image is **encoded**, broken into pieces and turned into vectors. Then, those tokens are **projected**, changed from the encoder’s space into one the language part of the model can work with. Lastly, those tokens are combined with other language tokens and **reasoned** about, pushed and pulled just like words with ambiguous meanings to prime the production of more text.

Let’s go deeper on each of these steps to see why AI’s foundational language-based architecture blinds it to the rich visual information we see.

#### Encoding

The way AI encodes an image (i.e., turns it into tokens) is maybe the most alien part of its architecture. It doesn’t perceive the image you upload into the chat window; instead, it shrinks the image down, splits it into tiny squares of pixels, and turns those squares into visual tokens.

Breaking sentences into words makes sense — we did that in every English class I ever took. Trying to understand an image by looking at discrete sections is counterintuitive. In and of itself, each patch shows almost nothing but a single edge, or a square of a single color, or a few dots of texture. But it works for the same reason sentences do: context. The visual encoder (called a Vision Transformer, or ViT) considers all the other patches in an image to coax a given token’s vector into something more meaningful than a block of pixels.[14](#fn14) Out of a pile of disjoint patches, a quilt emerges.

![](https://sidebar.io/images/visual-pathway/encoding.png)

During encoding, the image is cut into patches; attention across all the patches turns each one into a visual token.

If it works so well, what’s the problem? The encoder’s sense of where a visual token belongs in its workspace is dictated entirely by its training, and in almost every modern multimodal LLM, that training is done with language. An encoder like CLIP learns to match images to captions across millions of examples. Some newer encoders, like SigLIP 2, also learn from the images themselves.[15](#fn15) My hunch is that the words in those captions still bias what the model pays attention to.

The encoder doesn’t need to be faithful to the original image. To match an image to a caption, it can get away with quite a bit less. Things that get captioned are strongly reinforced: a dog, a red door, two people. Things that don’t get captioned can be forgotten, like the angle at which two lines cross, the curve of an edge, whether one shape sits inside another, or overlaps it. The model is bound by the words in its training data. Sure, the training data can get increasingly more detailed, but it still lets meaning slip away in the process of describing.

#### Projecting

A language model can’t use the tokens produced by a ViT. The encoder’s output is, in a sense, a foreign language.

So between the encoder and the reasoner sits a small neural network called a projector. It takes each visual token and puts it in the same workspace the LLM’s word tokens occupy, allowing the language machinery to do its work.

The simplest projectors process each token one at a time with no additional context. Many models make matters worse: to save limited computational resources, they compress and merge tokens, potentially losing fine position and detail that visual reasoning would depend on.

![](https://sidebar.io/images/visual-pathway/projecting.png)

During projection, visual tokens are merged and transformed into the language model’s space.

In researching projectors, I expected projection to produce something word-like, but it doesn’t. The visual tokens start off in a more primordial form, drifting toward the language model’s home territory as they move through the processing stages. It’s fair to ask whether those stages are doing something _like_ visual reasoning. Maybe they are! We’ll get to what happens there. But at this stage, the image has been broken apart, encoded for describability, then projected to be maximally pliable by a language model. The original image is effectively fed into a wood chipper.

#### Reasoning

LLMs reason about their input by passing tokens through a long series of steps called layers. Each layer shifts the tokens’ values slightly, and the final layer uses the processed values to make a prediction for the next token.

In multimodal models, visual tokens are transformed just like text tokens. Layer by layer, they’re brought into alignment with language-like tokens. That doesn’t necessarily turn the visual tokens into words, though. Interpretability researchers have found that a model’s middle layers hold something like _the semantic hub in our own brains_: a shared space where “dog,” “perro,” and a photo of a dog all land near each other.[16](#fn16) It sure seems, then, like LLMs are doing something like our own brains’ visual processing. Alas, that’s not so, for two reasons.

![](https://sidebar.io/images/visual-pathway/reasoning.png)

During reasoning, image and text tokens pass through the same layers, eventually predicting the next token.

First, LLMs are only effective at processing information that is _nameable_. Word tokens and visual tokens flow through the exact same language-focused layers. A visual token can land near the word “dog” because there’s enough semantic context around “dog” from the training data. We love writing about dogs! Dogs are four-legged. Dogs have shiny noses. Dogs play fetch. All this descriptive triangulation helps the LLM use visual tokens to predict words. But the captions that help LLMs learn what dogs look like seldom exhaustively describe a scene. Why describe “A four-legged, wet-nosed dog playing fetch,” when all those extra bits are so redundant? Captions describing spatial relationships (“A road crossing a railroad track at a shallow angle”) are rare, so the LLM is effectively unable to process those relationships.

Second, the LLM’s reasoning layers only have what the previous steps (the encoder and projector) gave them. Those first two steps filtered the image down to a single set of tokens; no amount of downstream cleverness, linguistic or visual, early layer or late, can find new information from the source. If the encoder didn’t capture the angle at which two lines cross, or whether one shape sits inside another or just overlaps it, or the exact relationship of foreground to background, it’s lost.

Your eyes, right now, are flicking across this page several times a second, re-sampling whenever your brain wants another look. You’ve probably re-read a few sentences in these paragraphs. An LLM can reread its tokens as often as it likes, but it never gets another look at the image (a few of the newest models have started to crop and zoom images mid-thought, though).[17](#fn17)

## The bottleneck

In 2024, a team led by Anh Nguyen at Auburn University built an evaluation called BlindTest. It comprised questions about simple drawings, like: How many times do two lines cross? Do these circles touch? How many rows are in this grid?[18](#fn18)

At that time, the strongest AI models (GPT-4o, Gemini 1.5 Pro, and Claude 3.5 Sonnet) struggled. On counting line crossings, LLMs got it right only 47–85% of the time. AI did even worse at counting rows and columns in a grid, getting it right only a quarter of the time. But when the researchers wrote a single word in each cell, changing nothing else, GPT-4o’s accuracy doubled.

An example BlindTest problem showing how performance improves when words are introduced. Adapted from Rahmanzadehgervi et al., [“Vision Language Models Are Blind”](https://arxiv.org/abs/2407.06581), CC BY 4.0

In 2026 a researcher at the Rochester Institute of Technology pulled at this thread. They drew two copies of a 15-by-15 pattern, once as rows of `#` and `.` characters and once as plain, filled squares. They then asked Claude Opus, GPT-5.2, and Gemini 3 to count the elements in the image. On the grids of text characters, the models did reasonably well, getting the count right ~90% of the time. But on plain squares, models failed, and in inconsistent ways — Claude under-counted, ChatGPT over-counted, and Gemini 3 saw patterns that weren’t there.[19](#fn19)

When rendering the grid with text symbols instead of graphical ones, LLM performance improved. Adapted from Levental, [“Can Vision-Language Models See Squares?”](https://arxiv.org/abs/2602.15950), CC BY 4.0

And then there’s the work of MathArena, a group that tests models on math competitions. When they ran frontier models on the 2025 Math Kangaroo — an international math contest for schoolchildren — AI had the most trouble on the more visual problems. So the team rewrote four problems as text, no visuals. A drawing with five columns of colored balls became “Column 1: BWGBB,” and so on. On that problem, no run got the picture right, and every run got the text right; across all four problems, average accuracy went from 25% to 100%.[20](#fn20)

Changing pictures into pure text representations increased LLM performance substantially. Redrawn from MathArena’s [transcription](https://matharena.ai/kangaroo/)

What this means to me is that even multimodal LLMs are, at their core, language-processing machines. This isn’t surprising, given their history. But when a chat bot does a surprisingly good job of describing an image, it’s easy to imagine that by some magic of encoding, training, and reinforcement learning, AI is in fact seeing the world like we do.

The studies above, and more, show us that there is no magic. AI needs language to see. If it can’t name something, it struggles to reason about it. Humans don’t have this limitation — a fact that I exploit in my job as a designer.

## Design

It’s important to define design here, because there are many kinds of it.

A lot of design is subjective: a palette that feels current, a typeface that says “premium,” a layout that looks like this year’s other successful layouts. Taste is a matter of preference, and fitting preferences is something these models are very good at. Late in training, they’re tuned on what people rate highly.[21](#fn21) If design were only taste, I’d already be worried about my job.

Some aspects of design aren’t subjective. Does my eye land where you wanted it to? Do the things that belong together look like they belong together? Can someone find the button? These questions have concrete, objective answers, and the answers come from human perception. That’s the kind of design I mean from here on.

### Design is for human eyes

Design is an unusual kind of problem; it hinges on the quirks of human perception, rather than a rational, mathematical, or physical ground truth.

In the past few decades, computer vision (CV) has come a long way, fueled by the market for industrial robotics and self-driving cars. Sophisticated algorithms have been developed to take a litany of sensor data — visible light through conventional cameras, laser light via spinning LIDAR arrays, ultrasonic echoes akin to those used by bats and dolphins — and fuse them into an extremely accurate model of the physical world. Robots use this data to place components smaller than a grain of sand onto microchips. Self-driving cars use them to detect and avoid obstacles while driving at 80 mph. In these applications, you need _superhuman_ perception. The shortcomings of our flawed biological visual processing would be disastrous for a truck the size of a house steering 400 tons of ore down the side of a mountain.

Meanwhile, the most fundamental tools of design — spacing, layout, positive and negative space, all the Gestalt principles[22](#fn22) — are taught to students and honed by career designers. These phenomena aren’t imposed by designers on their audience; they are ingrained in the audience, like the resonant frequency of a string. Designers are plucking the string. We don’t have to _learn_ to see the world like humans do, because we are humans. We only have to recognize that we are seeing the world in a particular way, and practice a kind of manipulation of the human visual processing pipeline to pack more meaning into what we create.

![](https://sidebar.io/images/ai-cant-see-8.png)

Figures from Wertheimer’s 1923 paper showing the principles of continuity and closure. Source: Max Wertheimer, “Untersuchungen zur Lehre von der Gestalt II,” [_Psychologische Forschung_ 4 (1923)](https://doi.org/10.1007/BF00410640)

Multimodal LLMs are neither fully robotic nor fully human. They don’t have any way to ascertain a ground truth. And while they are in some way ascribing meaning to the relationships between visual patterns, it’s only through captioned training data.

### Design sketches: seeing is reasoning

Early on in the development of AIs, a prompting trick called “chain of thought” emerged as a way of juicing better results out of the same model. You tell the model to “think out loud,” which ends up improving the accuracy of its answers.[23](#fn23) It works like this:

Without chain of thought:

> **User:** The cafeteria had 23 apples. If they used 20 to make lunch and bought 6 more, how many apples do they have?
> 
> **AI:** The answer is 27.

With chain of thought:

> **User:** The cafeteria had 23 apples. If they used 20 to make lunch and bought 6 more, how many apples do they have? Let’s think step by step.
> 
> **AI:** They had 23 apples and used 20, so they had 23 − 20 = 3. They bought 6 more, so they have 3 + 6 = 9. The answer is 9.

While this was initially used in prompts, it ultimately got trained into the model itself. Newer models produced intermediate “thinking” tokens that are then used to predict the output; now, most products hide those steps from users.

The way this works is not by causing the model to “think harder,” but maybe to “think more.” Since LLMs read the output they produce token-by-token as part of their prediction model, the more tokens a model produces in the output before answering the initial question, the more accurate it becomes (up to a point). This works for humans, too; it’s why we’re taught from a very early age to “show our work.” Writing out intermediary steps helps us avoid making mistakes.

Designers show our work, too. But not with text; we sketch. In 1983, Donald Schön described design as a “reflective conversation with the situation.”[24](#fn24) He recorded a conversation between a master and student at an architecture studio, which bounced back and forth between conversation and sketches. Through the conversation, the master sketched and talked at the same time, helping the student work through their problem.

![](https://sidebar.io/images/ai-cant-see-5.png)

Sketches drawn by Schön’s subjects in the process of solving an architectural problem. Source: Donald A. Schön, _The Reflective Practitioner_ (1983), pp. 86–87

In other studies, architects found that reviewing old sketches revealed details they weren’t even conscious of when they were drawing; those details often led to new ideas and discoveries.[25](#fn25) Using visuals as a core part of our reasoning process improves our output.

But whereas multimodal LLMs have the benefit of intermediary reasoning, it’s all in text. Some models can zoom, crop, and rotate the input image as additional inputs during inference.[17:1](#fn17) Unless prompted, the current frontier models won’t generate intermediate visual outputs, re-encode them, and use that to drive their final output. And even when prompted, those extra visual reasoning steps — even if they’re accurately generated — often reduce the quality of the output.[26](#fn26) The bottleneck isn’t how AI produces images, it’s how AI sees them.

## Hints of the future

LLMs have gone from barely generating a passing sonnet to solving Millennium Prize math problems in just four years.[27](#fn27) This has lots to do with the unique value of text as training data: not only do we have trillions of tokens of text to work with, those tokens represent both outputs (the capital of Peru is Lima) and process (to solve a sudoku, first look at the rows and columns…). The captions that train multimodal LLMs don’t describe _how_ to see a picture, just the output of the question “What is this a picture of?”

But researchers are trying to correct the gaps. Famously, Yann LeCun has remained skeptical of LLMs both in his previous role as chief AI scientist at Meta and now as the founder of AMI Labs.[28](#fn28) His interest is instead in world models — AI models that are trained on multimodal experiential data to have a working internal representation of how the physical world works. World models are more human-like in how they absorb and process information. LeCun has compared LLMs to humans in terms of the amount of data they train on: a typical LLM is trained on 30 trillion words, about 100TB of data. A human processes about 2 megabytes per second through the optic nerve alone, meaning an LLM’s training data is akin to everything a human has seen by the time they are 4 years old.[29](#fn29)

The theory is that world models, by observing continuous streams of video data from the world around them, can reach a level of intelligence that LLMs alone can’t. So far, it’s just a theory, though, as LLMs continue to dominate the application of AI in real-world tasks. But LeCun isn’t alone in believing that world models are the future: Fei-Fei Li, one of the most influential AI researchers, recently founded World Labs with the thesis that “world models are how machines will finally come to understand, imagine, reason and interact with \[the world\].”[30](#fn30) AMD recently acquired World Labs for $8.2 billion, and Li is now AMD’s chief scientist.[31](#fn31)

At the same time, the commercial opportunity of “AI for design” is attracting lots of investment and attention.

Benchmarks have sprung up pitting LLMs against each other to produce good design. These tools provide a standardized way to measure the quality of a model’s output, making it easier to judge the progress of new models against previous generations. Importantly, though, newer benchmarks, like Contra’s Frontier Design Benchmark,[32](#fn32) still rely on a small group of appointed human “experts” to judge good design. This may provide reinforcement to guide LLMs to trends and modern preferences, but I believe general visual intelligence benchmarks are a better marker of AI’s design capability than human-preference tests.

In that regard, state-of-the-art models from big labs like Anthropic and OpenAI are still slow to climb to the top of benchmarks. Humanity’s Sixth Sense by ScaleAI and Elorian was designed to emphasize visual reasoning tasks where humans have high intuition. Humans scored 93.1% on the tasks; the best model, OpenAI’s GPT-6 Astra, scored 53.6%.[33](#fn33) PerceptionBench from MoonshotAI showed similar results, with models topping out at 59.7%.[34](#fn34)

New, independent, design-focused models are clamoring to fill the gap. A model called Gestalt briefly topped Contra’s design benchmarks, showing off an impressive live stream of AI design work, but few details have emerged. Pietro Schirano’s Juice-1 has made a splash, but isn’t available for testing against generalized visual reasoning benchmarks.

To me, all of this activity means that researchers are aware of AI’s limitations and are working hard to overcome them. The first step to developing superhuman visual reasoning — and thus, superhuman design abilities — is to acknowledge that we’re nowhere close.

## Conclusion

No, AI can’t see. Not, at least, in the way that you or I see.

What AI does, instead, is predict the way a human might describe an image. “The person appears to be reading” is something a human might say when answering the question “What do you see in this picture?”

In lots of ways, describing an image and seeing one is functionally the same. When you and I are talking about the world around us, we don’t have access to each other’s optic nerves; my knowledge of what you see, and yours of mine, comes primarily through the way we talk about things.

But vitally, there _is_ a difference between answering the question “what do you see” and actually seeing. This difference is obvious when designing. We use images to reason through problems, sketching, looking, and sketching again, without ever putting the image into words. “It just looks right” is the final word in every design process I’ve been a part of.

It’s tempting to ascribe much of design to taste, the popular notion that a small group of people can see and design the world better than most. And surely there is something to that, at least when it comes to setting trends and exploring new expressions. But so much of design is based in the fundamental mechanics of human perception; in that sense, design is universal, not exclusive to those with taste.

The universality of design should make it a prime target for AI. But so far, AI’s design abilities fall short. And despite what many of my colleagues say, I don’t think more data will close the gap any time soon. Better evals are part of the solution, but aren’t enough. The right direction, I think, is an architectural evolution, bringing world models to bear on visual reasoning tasks. Researchers are experimenting with adding structures that mirror the dorsal stream of our brains to pair with the way LLMs function like our ventral stream. But the experiments are early, and there’s lots to discover.

Until AI can see like us, it can’t design like us. So, for now, we’ll have to do the seeing.

I'll send new posts to your inbox, along with links to related content and a song recommendation or two.

1.  Schoenemann, Pärnaste, and Clarkson, “[Structure and Function of a Compound Eye, More Than Half a Billion Years Old](https://pmc.ncbi.nlm.nih.gov/articles/PMC5754809/),” _Proceedings of the National Academy of Sciences_ 114 (2017). The eye they describe, from the trilobite _Schmidtiellus reetae_, is about 530 million years old. [↩︎](#fnref1)
    
2.  Curcio et al., “[Human Photoreceptor Topography](https://pubmed.ncbi.nlm.nih.gov/2324310/),” _Journal of Comparative Neurology_ 292 (1990), counts about 92 million rods and 4.6 million cones. Older counts, after Østerberg (1935), run closer to 120 million; see Helga Kolb, “[Facts and Figures Concerning the Human Retina](https://www.webvision.pitt.edu/?p=35),” _Webvision_. [↩︎](#fnref2)
    
3.  Balazsi et al., “[The Effect of Age on the Nerve Fiber Population of the Human Optic Nerve](https://pubmed.ncbi.nlm.nih.gov/6731540/),” _American Journal of Ophthalmology_ 97 (1984). The mean across the nerves they counted was about 1.2 million fibers. [↩︎](#fnref3)
    
4.  L. Hermann, “Eine Erscheinung simultanen Contrastes,” _Pflügers Archiv_ 3 (1870). The explanation given here dates to Baumgartner (1960); for the case against it, see Schiller and Carvey, “The Hermann Grid Illusion Revisited,” _Perception_ 34 (2005). [↩︎](#fnref4)
    
5.  Hermann von Helmholtz, _Handbuch der physiologischen Optik_, vol. 3 (Leipzig: Voss, 1867); in English as _Treatise on Physiological Optics_ (Optical Society of America, 1925). [↩︎](#fnref5)
    
6.  Edward H. Adelson created the illusion in 1995. See Adelson, “[Lightness Perception and Lightness Illusions](https://web.archive.org/web/20251117014157/https://persci.mit.edu/gaz/publications/gazzan.dir/gazzan.htm),” in _The New Cognitive Neurosciences_, 2nd ed., ed. Michael S. Gazzaniga (Cambridge, MA: MIT Press, 2000). [↩︎](#fnref6)
    
7.  Patterson, Nestor, and Rogers, “[Where Do You Know What You Know? The Representation of Semantic Knowledge in the Human Brain](https://www.nature.com/articles/nrn2277),” _Nature Reviews Neuroscience_ 8 (2007); Lambon Ralph et al., “[The Neural and Computational Bases of Semantic Cognition](https://www.nature.com/articles/nrn.2016.150),” _Nature Reviews Neuroscience_ 18 (2017). [↩︎](#fnref7)
    
8.  Goodale et al., “[A Neurological Dissociation Between Perceiving Objects and Grasping Them](https://www.nature.com/articles/349154a0),” _Nature_ 349 (1991). How cleanly DF’s case separates the two streams is debated; see Schenk and McIntosh, “Do We Have Independent Visual Streams for Perception and Action?,” _Cognitive Neuroscience_ 1 (2010). [↩︎](#fnref8)
    
9.  Perenin and Vighetto, “Optic Ataxia: A Specific Disruption in Visuomotor Mechanisms,” _Brain_ 111 (1988); for a review, Andersen et al., “[Optic Ataxia: From Balint’s Syndrome to the Parietal Reach Region](https://www.cell.com/neuron/fulltext/S0896-6273\(14\)00156-1),” _Neuron_ (2014). [↩︎](#fnref9)
    
10.  Shepard and Metzler, “[Mental Rotation of Three-Dimensional Objects](https://www.science.org/doi/10.1126/science.171.3972.701),” _Science_ 171 (1971). [↩︎](#fnref10)
     
11.  Jeffrey M. Zacks, “Neuroimaging Studies of Mental Rotation: A Meta-analysis and Review,” _Journal of Cognitive Neuroscience_ 20 (2008). [↩︎](#fnref11)
     
12.  Lesigang and Pietschnig, “[Humans Outperform Multimodal Large Language Models (MLLMs) in Non-Verbal Tests of Mental Rotation and Figural Reasoning](https://www.mdpi.com/2079-3200/14/9/219),” _Journal of Intelligence_ 14 (2026). On Shepard–Metzler figures, GPT-5 and Gemini 3 averaged around the 1st percentile of 430 human test-takers. [↩︎](#fnref12)
     
13.  Fedorenko and Varley, “Language and Thought Are Not the Same Thing: Evidence from Neuroimaging and Neurological Patients,” _Annals of the New York Academy of Sciences_ (2016); Varley et al., “Agrammatic but Numerate,” _Proceedings of the National Academy of Sciences_ 102 (2005). On Shebalin: Luria, Tsvetkova, and Futer, “Aphasia in a Composer,” _Journal of the Neurological Sciences_ 2 (1965). [↩︎](#fnref13)
     
14.  Dosovitskiy et al., “[An Image Is Worth 16x16 Words: Transformers for Image Recognition at Scale](https://arxiv.org/abs/2010.11929),” International Conference on Learning Representations (ICLR), 2021. [↩︎](#fnref14)
     
15.  Radford et al. (OpenAI), “[Learning Transferable Visual Models from Natural Language Supervision](https://arxiv.org/abs/2103.00020),” International Conference on Machine Learning (ICML), 2021, trained on 400 million image–caption pairs. A current descendant of the approach: Tschannen et al. (Google), “[SigLIP 2: Multilingual Vision-Language Encoders with Improved Semantic Understanding, Localization, and Dense Features](https://arxiv.org/abs/2502.14786),” arXiv, 2025. [↩︎](#fnref15)
     
16.  Wu et al., “[The Semantic Hub Hypothesis: Language Models Share Semantic Representations Across Languages and Modalities](https://arxiv.org/abs/2411.04986),” International Conference on Learning Representations (ICLR), 2025. [↩︎](#fnref16)
     
17.  OpenAI, “[Thinking with Images](https://openai.com/index/thinking-with-images/),” April 2025. [↩︎](#fnref17) [↩︎](#fnref17:1)
     
18.  Rahmanzadehgervi et al., “[Vision Language Models Are Blind](https://arxiv.org/abs/2407.06581),” arXiv, 2024. [↩︎](#fnref18)
     
19.  Levental, “[Can Vision-Language Models See Squares? Text-Recognition Mediates Spatial Reasoning Across Three Model Families](https://arxiv.org/abs/2602.15950),” arXiv, 2026. [↩︎](#fnref19)
     
20.  MathArena, “[Math Kangaroo 2025](https://matharena.ai/kangaroo/),” October 2025. [↩︎](#fnref20)
     
21.  This is reinforcement learning from human feedback. See Ouyang et al. (OpenAI), “[Training Language Models to Follow Instructions with Human Feedback](https://arxiv.org/abs/2203.02155),” Advances in Neural Information Processing Systems (NeurIPS), 2022. [↩︎](#fnref21)
     
22.  The founding paper: Max Wertheimer, “Untersuchungen zur Lehre von der Gestalt II,” _Psychologische Forschung_ 4 (1923). [↩︎](#fnref22)
     
23.  Wei et al. (Google), “[Chain-of-Thought Prompting Elicits Reasoning in Large Language Models](https://arxiv.org/abs/2201.11903),” Advances in Neural Information Processing Systems (NeurIPS), 2022, the source of the cafeteria example; Kojima et al., “[Large Language Models Are Zero-Shot Reasoners](https://arxiv.org/abs/2205.11916),” NeurIPS, 2022, for “Let’s think step by step.” [↩︎](#fnref23)
     
24.  Donald A. Schön, _The Reflective Practitioner: How Professionals Think in Action_ (New York: Basic Books, 1983), ch. 3. [↩︎](#fnref24)
     
25.  Suwa and Tversky, “What Do Architects and Students Perceive in Their Design Sketches? A Protocol Analysis,” _Design Studies_ 18 (1997); Suwa, Gero, and Purcell, “Unexpected Discoveries and S-invention of Design Requirements: Important Vehicles for a Design Process,” _Design Studies_ 21 (2000). [↩︎](#fnref25)
     
26.  Zeller et al., “[MentisOculi: Revealing the Limits of Reasoning with Mental Imagery](https://arxiv.org/abs/2602.02465),” arXiv, 2026. [↩︎](#fnref26)
     
27.  OpenAI announced a [proof of the Navier–Stokes problem](https://openai.com/index/navier-stokes-solution/) in September 2026; Anthropic announced a proof of the Riemann Hypothesis in November 2026. See Euronews, “[AI Just Cracked the Biggest Maths Problem of All Time: What Does It Mean?](https://www.euronews.com/2026/11/23/ai-just-cracked-the-biggest-maths-problem-of-all-time-what-does-it-mean),” November 23, 2026. The Clay Mathematics Institute has not yet awarded either prize. [↩︎](#fnref27)
     
28.  Engadget, “[Meta’s Chief AI Scientist Is Leaving the Company After 12 Years](https://www.engadget.com/ai/metas-chief-ai-scientist-is-leaving-the-company-after-12-years-224325268.html),” November 2025. [↩︎](#fnref28)
     
29.  “[Do LLMs Understand? AI Pioneer Yann LeCun Spars with DeepMind’s Adam Brown](https://www.youtube.com/watch?v=ykfQD1_WPBQ),” Pioneer Works, December 12, 2025. [↩︎](#fnref29)
     
30.  Fei-Fei Li, [article on X](https://x.com/drfeifei/article/2062247238143996275). [↩︎](#fnref30)
     
31.  _Fortune_, [September 28, 2026](https://fortune.com/2026/09/28/amd-acquires-world-labs-startup-fei-fei-li-8-2-billion/); HPCwire, [November 16, 2026](https://www.hpcwire.com/aiwire/2026/11/16/amd-completes-acquisition-of-world-labs/). [↩︎](#fnref31)
     
32.  Contra Labs and BenchFlow, “[Frontier Design Benchmark](https://contralabs.com/frontierdesign),” 2026. [↩︎](#fnref32)
     
33.  Guo et al., “[Humanity’s Sixth Sense: Benchmarking Intuitive Visual Reasoning in Multimodal Models](https://labs.scale.com/papers/humanitys-sixth-sense),” Scale Labs, October 7, 2026. [↩︎](#fnref33)
     
34.  Lin et al. (Moonshot AI), “[PerceptionBench: Evaluating Atomic Visual Perception in Multimodal Large Language Models](https://github.com/MoonshotAI/PerceptionBench),” 2026. [↩︎](#fnref34)