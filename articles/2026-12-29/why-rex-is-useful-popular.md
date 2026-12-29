---
title: "Why Rex is Useful & Popular"
source: "https://blog.master.dev/why-rex-is-useful-popular/"
publishedDate: "2026-12-28"
category: "css"
feedName: "Frontend Masters Blog"
author: "Chris Coyier"
---

The “magical, modern terminal app” [Rex](https://www.superlogical.com/rex) is having a little boom of popularity. Why? What’s so good about it? I’ve been on it for a while now, and I figured I’d share what it is and why I think it is pretty useful, actually.

## You Could Use It As Just a Terminal App With Really Nice UI/UX

I feel like that’s perfectly legit.

Rex is [Ghostty](https://ghostty.org/) under the hood (or [libghostty](https://lib.ghostty.org/vt/), to be specific), which perhaps some of you were using anyway. I was!

I was on [iTerm2](https://iterm2.com/) for a long time, which was fine, but in the end I needed zero of the features. I just needed a terminal, I guess. I liked the Ghostty icon, and it just seemed to work well.

![A Ghostty Terminal window showing a last login message and an idle command prompt on a Mac Studio desktop.](https://i0.wp.com/blog.master.dev/wp-content/uploads/2026/12/Screenshot-2026-12-23-at-5.43.34-AM.png?resize=1024%2C730&quality=80&ssl=1)

Ghostty is a perfectly nice terminal app.

You could switch from Ghostty to Rex; you’d have a new terminal app with even better UI/UX. Rex supports the theme file from Ghostty, so you’d be good there if that’s important to you.

![Dark terminal window displaying configuration settings for window padding, font size, background opacity, blur, and keybinding](https://i0.wp.com/blog.master.dev/wp-content/uploads/2026/12/Screenshot-2026-12-23-at-11.39.33-AM.png?resize=876%2C540&quality=80&ssl=1)

Ghostty config is very chill.

### Why is the UI better?

As someone who really liked the browser [UI innovations of Arc](https://blog.master.dev/browsers-to-try-if-youre-being-forced-off-arc/), I’m now firmly a “side tabs” guy. You don’t _have_ to do side tabs in Rex, but it’s got them, and I love them.

![Dark-themed Claude Code terminal showing an email-is-good.com update, with a colorful Rex app icon in the lower-right corner](https://i0.wp.com/blog.master.dev/wp-content/uploads/2026/12/rex.png?resize=1024%2C668&quality=80&ssl=1)

The icon for Rex is extra great.

-   I like the “favicons” of the open tabs. It just detects what that tab is doing and gives you a nice icon for it. Using Claude Code, Antigravity, Codex, or the like? You’ll get an icon that shows so.
-   You can close the window entirely and it does nothing. Just open Rex again, or do a **New Window,** and it’s all open again and right where you left it. [I think all apps should work like this.](https://chriscoyier.net/2026/12/09/just-reopen-please/) I think that helps keep your workspace neat.
-   You get a little three-dot animation when a tab is busy doing something (that it can detect). Just a nice visual touch. Personally I wish it was even more visually prominent.
-   You get push notifications at the OS level when a tab is done working on something.
-   You can split panels into quadrants. It’s not programmatic, though, which I’ll cover later.

You can see which tabs are busy.

### Why is the UX better?

Some of that stuff above is just nice visual polish and veers into UX territory a little, but I thought I’d call out the experiential stuff separately.

-   If you accidentally close a tab, you can Command-Shift-T (like a browser) to get it back right where you left it. Makes me wonder if it’s memory-hungry for this feature, because it doesn’t actually spin down closed tabs, but whatever, it’s probably worth it.
-   When you’re using an AI agent in a tab and ask it to do something, the tab name becomes a short summary of what it’s doing. Very clever.
-   You can rename tabs manually, and the change sticks.
-   You can even literally **quit the app and reopen it,** and it’s right where you left it.

Fully quitting Rex. Reopening is very fast and everything is exactly as it was.

## It’s a “Multiplexer”

This is Rex’s actual goal in life. **This is also where it was kind of confusing for me.**

I feel like the word _multiplexer_ is loosey-goosey and means different things to different people.

Here are different things I’ve found it to mean:

-   A terminal app that can run multiple terminals, even side-by-side in the same tab.
-   A terminal app that simulates terminal activity from terminal stuff running elsewhere on the same computer.
-   A terminal app that simulates terminal activity from other networked computers.
-   An app that simulates apps running on other computers, which aren’t necessarily terminals.

I think it’s the last two that Rex is especially interested in, although it works great for the first one as well.

How Rex envisions the future isn’t so terminal-focused, and in fact I just saw a video of [Rex previewing non-terminal “blocks”](https://www.youtube.com/watch?v=0alUVbKHQbw).

![Terminal window displaying a desert dunes image preview with layered orange hills and a setting sun](https://i0.wp.com/blog.master.dev/wp-content/uploads/2026/12/Screenshot-2026-12-23-at-6.45.56-AM.png?resize=1024%2C588&quality=80&ssl=1)

While that file browser and image viewer thing look like terminals to some degree, apparently they aren’t.

### It’s not like tmux

I used tmux _forever._ I’m still fond of what it allowed me to do. I ran _one command_ and it ran _a whole bunch of terminals for me_ to spin up the CodePen dev environment, the main project I work on.

I’m going to count right now: **21**

That’s how many different active CLI panels we open to run the local CodePen environment, across 6 “tabs.” It’s a fairly complex app, and we try to run nearly all of it locally with as complete a production feature set as possible. It’s a great way to work, if you ask me.

tmux allowed us to programmatically set all this up. So we’d run `./runcp.sh` and the entire dev environment would spin up. All 21 of those panels across 6 tabs, and give us a good working place for all that. Doing all that manually was just out of the question. Thanks, tmux!

It’s [tmuxinator](https://github.com/tmuxinator/tmuxinator), really. tmuxinator configures tmux environments, which Rex doesn’t really do. Or if there actually is some way (Lua?) that I’m not boned up on, it still doesn’t feel like a first-class citizen to me.

### It’s not like Herdr

We moved away from TMUX to Herdr.

One issue with TMUX was that it didn’t have great APIs for inspecting or acting within it. It has _some_ stuff, but it’s still awkward for agents to work with. Like if you are running an AI agent in another tab in that Terminal app, it can’t easily access the TMUX tab to see what was going on or run commands.

That’s a pretty big limitation in this day and age.

So we moved over to the [Herdr CLI](https://herdr.dev/tui/docs/cli-reference/), as it had a little bit nicer UI/UX and solved the API thing.

![Dark-themed CodePen nodejs workspace showing multiple terminal panels with build logs, import traces, and webpack module-not-found errors.](https://i0.wp.com/blog.master.dev/wp-content/uploads/2026/12/Screenshot-2026-12-23-at-6.16.27-AM.png?resize=1024%2C821&quality=80&ssl=1)

I like Herdr! It’s been a good move. I specifically say “Herdr CLI” because Herdr also has an app that is very Rex-like. I’m not prepared to opine on whether Rex or the Herdr app is “better,” but they seem to be in the same genre.

**Rex doesn’t replace Herdr CLI.** Even though you can split panes and whatnot in Rex, there isn’t any way to do so programmatically. Nor do I want to force everyone on my team to use Rex. A benefit of the Herdr CLI is that it works in whatever terminal anyone on the team wants to use.

So Herdr CLI just becomes a tab in Rex. There is still some awkward crossover features because Herdr CLI still has its own concept of “spaces”, which are essentially just multiplexed tabs. I’m now at a stage where I prefer to not use those, and use Rex tabs instead. Another tab in Rex can still “reach into” individual Herdr tabs.

Plus, a “real” tab outside of Herdr CLI means text can be searched for and selected normally, which isn’t true in Herdr, which has to simulate text selection awkwardly, auto-copies selected text, and the search only works with what is currently visible on screen. Awkward in the same way TMUX was in that regard.

So far I’m finding the combination of Rex and Herdr CLI pretty decent.

### So how is it “multiplexing”?

Well, you’re running as many terminals as you want within it, so it meets that definition of multiplexing. But I think the cross-computer stuff is more like how Rex thinks of it.

I think this crappy video of me running Rex on my Mac Studio and then opening the terminal tab on that Mac Studio from my iPhone explains the idea:

See how the tab on the Mac Studio display resizes itself immediately to the size of the screen of my iPhone? I guess that’s the multiplexing. It’s syncing the _exact display_ between multiple viewports, to use browser lingo. It’s not video, I don’t think, like it would be if you were sharing your screen on Zoom or something. It’s their own fancy syncing technology that syncs state, which, in the case of a terminal, is a bunch of text.

## Rex Shines With Multiple Computers

### I didn’t think it was for me.

At first I thought I might not be interested in Rex because of this. Even though I do actually have multiple computers I actively work from. I’m just not the kind of guy (so far) that gets fancy with networking and connects the computers and works across them.

My two computers are just… two computers. They each have their own local development environments, their own apps, their own little worlds. For coding, my stuff is either on Git or CodePen, so coding work is easily shared between machines that way.

I never got into the [OpenClaw](https://openclaw.ai/) thing at all. The mini-craze there was to buy a Mac mini and attach it to the network securely somehow and tell AI agents to work on your behalf from that machine. The advantage is it’s not your main machine, so it’s sequestered away from your most sensitive stuff. And it’s “always on,” so you can talk to it through Telegram or iMessage or the like, and it’s always there to do your bidding.

Sounds neat, I guess, but I wasn’t compelled to do all the work to get it going. Even though I literally have a Mac mini sitting around that I’m not using for much.

### Tailscale Makes It So Easy

There’s something about the quality of Rex that made me feel invited to actually try some cross-computer stuff. To be honest, I just prompted my way through it, but it’s not a difficult thing to do one way or the other. Rex seems to install with AI skills, so when you ask Rex specific stuff, it seems to be extra smart at knowing what’s up.

It helps that I already use [Tailscale](https://tailscale.com/) for our protected networks at CodePen, so that’s yet another thing I had going for me.

![Dark-themed Remote Hosts settings window showing a connected MacBook host, installation options for iOS, iPadOS, macOS, and Linux, and SSH agent settings.](https://i0.wp.com/blog.master.dev/wp-content/uploads/2026/12/Screenshot-2026-12-23-at-8.43.34-AM.png?resize=1024%2C760&quality=80&ssl=1)

You basically click that **Set Up…** button and scan a QR code and just do what it says. None of it is hard.

### Two Computers, One Phone

Now I’ve got my MacBook Pro and Mac Studio both running their own servers. Both connect to each other so I can see all the terminal tabs in both. But honestly, connecting the MacBook Pro to the Mac Studio is actually useful, as the Mac Studio is the one that is “always on.” My phone has access to both.

![Comparison of a Mac Finder sidebar, dark-mode file list, and iPhone app interface showing devices and project folders.](https://i0.wp.com/blog.master.dev/wp-content/uploads/2026/12/rexes.png?resize=1024%2C837&quality=80&ssl=1)

## So you’ve got access to terminals on another computer, so what?

That’s kind of what I was worried about. Like, OK, it works, and I’m sure fancy smart people have all sorts of uses for it, but does it matter for me?

I’ve found, in my limited time rocking this setup, a few things:

1.  If I think I’m going to need to close my laptop anytime soon, I’d way rather run AI agent sessions on my always-on Mac Studio.
2.  Because I’m running way more AI agent sessions on the Mac Studio because of #1, they tend to congregate there. Thus, they tend to become longer-running sessions, which is nice for keeping conversational context longer.
3.  Terminal-tabs-as-TODO-list. Now, no matter what device I’m on, I can kick off a prompt for something even if all it is is a reminder that I should keep working on that later. I don’t have to worry about forgetting about it, because the tab will be there everywhere I look.

### And what’s annoying about it?

Here’s one. For Git work, I tend to use GitHub Desktop. If I’m running an AI agent session on a computer I’m not currently using, I can’t use the session. Sometimes I forget that’s even what I’ve done, and I’m confused about why there aren’t any locally staged files. It doesn’t prevent me from using Git because I can just pop out to another terminal tab and use CLI git, but I prefer not to.

A worse issue is that I can’t really “see” the local development environment from another computer. Again, I’m sure fancy smart people have ways of handling this, probably with Tailscale and network tunnels or something that I don’t yet easily understand. I’m sure I could figure it out if I had to.

I’m imagining that a basic browser view is something that Rex could get multiplexin’, right?!

![Screenshot of a terminal app session menu showing local, build box, cloud VM, and MacBook environments, with “infra” selected.](https://i0.wp.com/blog.master.dev/wp-content/uploads/2026/12/download.png?resize=779%2C1024&quality=80&ssl=1)

A screenshot on the current Rex homepage shows off a setup where there are lots of computers all connected at once.

## It’s Burgeoning Cross-Platform

Right now Rex is on Mac, Windows, and iPhone/iPad. Linux and Android are in development.

I imagine the cross-platform nature is of great interest to folks who bounce around OSs because they like to, or for work.

Right now, it’s working very nicely for me in my all-Apple setup, but there are a lot more people out there using Android, Windows, and Linux, and if it works just as well across all that world, that’s a massive target.

## Conclusion

You could use Rex as just a nice terminal app. Then when you want to level up and use terminals across computers, it’s ready for you.

And as Rex does more and more multiplexing, it’ll keep getting more useful. Since it’s so polished already and the potential seems so high, I get the popularity.