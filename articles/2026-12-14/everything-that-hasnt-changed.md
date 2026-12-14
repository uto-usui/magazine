---
title: "Everything that hasn’t changed"
source: "https://lethain.com/everything-that-hasnt-changed/"
publishedDate: "2026-12-14"
category: "design"
feedName: "Sidebar"
---

Each time I log into Twitter X, I am bombarded by the idea that the world has changed. When I post on LinkedIn, the majority of replies give me strong LLM vibes, but honestly it’s unclear that the conversation quality has shifted much. I’m also, personally, having more fun working in software than I’ve had for many years, so I agree with the sensation that everything has changed.

However, when we step away from the memes and the mania, it’s true that the tools have changed a tremendous amount, but most of what I have learned and lived over the past twenty years working in startups remains surprisingly intact.

_This is a talk I gave on December 9th at the [Linear Orbit conference](https://orbit.linear.app/) in San Francisco._

## Models, labs, and the S&P 500

![Chart titled “S&P 500, frontier model releases, AI capital events” with rows for Anthropic, OpenAI, and Google model releases and the S&P 500 at 5,882, on a timeline from January 2025 to November 24, 2026](https://lethain.com/static/blog/2026/slide2-everything-changed.png)

It’s been a wild couple of years. There’s been a frontier model release almost every month. There have been staggeringly large fundraises. The S&P 500 has gone up, and up, and down, and up, and down. Which isn’t that atypical, I guess, but the thing driving the ups and downs has been consistently the same topic over the timeframe: the frontier labs and AI. Working through this period has felt very messy, and that’s even ignoring the anxiety around the potential singularity.

## My tools and time have all shifted, too

![Chart titled “My merged PRs per week, 2026” with a legend for local harness and cloud harness, and a partner launches axis spanning January through December](https://lethain.com/static/blog/2026/slide3-prs-per-week.png)

The thrash over the past two years has not been at a remove, but has very much impacted how I work every day. Before 2025, I had contributed perhaps 10 production PRs since leaving Uber in 2016, but in October of this year I finally passed shipping [100 production PRs in a week](https://lethain.com/passing-100-prs-in-a-week/). That was without moving back into an individual contributor role, but staying in the same sort of role I filled in 2016. Getting there has required adapting how I use tools, and which tools I use, on a monthly basis.

It has been chaotic. However, as I step out of the daily chaos a bit, I think that–for all the mess–the core of how I work and the work that the industry needs from its leaders has not changed a great deal.

## I’ve worked fast

![Scattered points labeled “Mapping Silicon Valley Bay Area from Uber car traffic on Halloween, 2014”](https://lethain.com/static/blog/2026/slide4-uber-map.png)

The pace of my work certainly has accelerated from the early 2020s, but the pace and rate of change isn’t higher than it was at Uber in 2014. When I think about the fastest pace I’ve worked at, I think of this map of the San Francisco Bay Area, created solely from Uber traffic collected the night of Halloween 2014. (Full credit to Sophia Cui, who was Uber’s data engineering manager at the time, created this diagram, and gave out beautiful prints of it, one of which I still keep in my office at home.)

![Timeline starting at May 2014, “Peaceful existence before Uber,” with a 137 days span marked along it](https://lethain.com/static/blog/2026/slide5-uber-2014.png)

My 2014 is split into two halves: before and after joining Uber. When I joined Uber, the team I joined to manage had 137 days to move off our current datacenter in PEAK hosting into a new datacenter (we didn’t want to pay more to stay in PEAK, whose service we struggled with because we were growing quite rapidly). We also struggled with service provisioning as we migrated from an architecture of 20 services to an architecture of 2,000+ services over the course of two years: every day we woke up, we were further behind than the day before on the service provisioning backlog. We also had problems of many other sorts, like scaling Kafka, Postgres, and so on.

To work through those problems before we ran out of hardware, we had to work hard, but also work thoughtfully. We went from working directly on one of the many backlogs to using the freshly gained experience to improve our automation. Then we went back into the details again. A progression loop that feels _extremely_ relevant today in 2026, as I do the same with our agents.

## I’ve navigated ambiguity

![Timeline starting at 2006–2007 with Digg v3, “Categories like technology, science and entertainment”](https://lethain.com/static/blog/2026/slide7-digg.png)

The last few years have been packed with fads, uncertainty, and vibe shifts: why aren’t you tokenmaxing!?! Stop tokenmaxing immediately!! and so on. However, it’s certainly not the most ambiguous period I’ve had to work through; that distinction belongs to the [Digg v4 launch](https://lethain.com/digg-v4/), where our entire site failed to start after reprovisioning our entire datacenter’s worth of servers to a complete rewrite of our server, service and product stacks.

Each day over the course of a month, we came in and debugged from first principles. What was working? What wasn’t working? Why might that be happening? How could we prove or disprove that hypothesis? Each day, more folks gave up the pursuit, until only a few folks were left to bring the site up. Interestingly, it wasn’t a particularly senior group either who kept at it until the site finally worked again.

I learned a lot in that month about the tenacity to be wrong over, and over, and over again, in pursuit of a complex and important goal. The challenges of rethinking my workflow every six weeks as the “AI meta” shifts remind me a lot of that time: yes, it’s exhausting to start over every six weeks, but sometimes that’s the only way to navigate complex environments, and it’s neither the first nor the last time it’ll be necessary in my work.

## I’ve rebuilt my expertise

![Timeline starting at 2008 with Yahoo, “On-prem. Erlang. YUI, yapache, yinst, yphp”](https://lethain.com/static/blog/2026/slide8-relearn.png)

When I started at Yahoo!, I had to learn an entire Yahoo!-specific toolkit of `yphp` (Yahoo! PHP), `yapache` (Yahoo! Apache), `yinst` (you guessed it, Yahoo! Install), and so on. I also had to learn Erlang, which my team had built some of their software in, entirely against corporate policy. There was a learning curve, but I learned it. Then I left, and never used it again. Similarly, at Digg, I had to learn an early version of Cassandra fairly deeply, and never used that again. At Uber, my team had to run a custom, very manual, scheduler for compute resources, and I fortunately never did that again either.

The AI era has certainly invalidated the value of many things I knew coming into it, but this has always been the case, and the AI era makes the many meta lessons I’ve accumulated along the way even more valuable. Even where the very detailed technical lessons are, sort of, invalidated (who cares about Cassandra), the lessons I learned deploying and validating its behavior are still deeply relevant, and I use them even more frequently today, when much of my workflow is largely conducting one codebase-wide migration after another in short succession.

## I’ve had to opt back in

![Timeline starting from joining Calm as CTO to recovering from stroke](https://lethain.com/static/blog/2026/slide9-opt-back-in.png)

I [joined Calm](https://lethain.com/joining-calm/) as CTO in January of 2020, and it was my first true executive job. The global Covid pandemic hit over the next few months, which generated quite a bit of interest in Calm. Soon thereafter, in June 2020, my son was born. It was one of the most challenging and rewarding stretches of my life. One night, a bit before my son turned one, I had a headache in the evening and told my wife I was turning in for bed, but she couldn’t understand me. I thought I was making sense, but to her I was just speaking gibberish.

I was 35, with an 11-month-old son, and my first executive job, and I was having a stroke.

Like most extreme medical events, having a stroke was surreal. I didn’t grasp the severity of it in the moment, probably because my brain didn’t have enough oxygen to function properly. But I remember my wife getting me and our son into the car, checking me into the emergency room at UCSF Parnassus, and then being forced to leave because it was still relatively early in the pandemic and she had our son with her. So I spent the next 8-9 hours alone, recuperating from a stroke, and unable to communicate. The thing that’s truly scary in these moments is how unknowable the future is. What I remember worrying about most that day was the fear that my son would only know me as this idiot, this person who couldn’t even function, rather than the person I had been the day before.

I couldn’t even look at a computer screen for a week–it was too overwhelming–but I went back to work about two weeks later. I think that comes across as a bit obsessive, but that wasn’t the motivation: I wanted to find out who I was now. It took six months to have the energy to truly work a full day. Along the way, every day there was the option of stepping down, but I wanted to live on my own terms, not on the terms of the freak accident.

When I talk to some folks deep in their career about how AI has changed their job over the past two years, I see some of the same fear in them that I felt during my recovery. Can they still do it? Is their career effectively dead-ended now? Did they waste their last decade? This is particularly profound in folks who’ve been on the cusp of executive roles, but now find executive roles–and even their current roles–being recoded against a new set of much more hands-on expectations.

This _is_ difficult, and it’s easy to lose confidence in your grip on your career when this kind of thing happens, but this has always been a common experience; it’s usually just a much more personal and private one. Dropping out of work to care for family or your new child. Your employer–one of few in a small market–closing and leaving you stuck between your community of a decade (or a lifetime) and finding another job.

For some, opting back into our professions has never come up until the recent AI-driven shift has forced a shared moment of reevaluation: am I ready to retire, or do I have to start over in the new way? However, for many of us, opting back in is a choice that has been forced upon us by our lives–perhaps is being forced on you today–and something we’re already experiencing.

## Platform shifts are a rare gift

![Timeline titled “Major platform shifts across a 40-year career, 1986–2026” with five filled points and one hollow point between 1986 and 2026](https://lethain.com/static/blog/2026/slide10-platform-shifts.png)

Pulling all of this together, the shift in software development created by the AI-driven changes over the past couple of years has been quite profound. This feels unique, but really it’s the core of any good platform shift, and as you go further into your profession you’ll keep running into them. These are such rare moments that it’s easy to forget they happen (especially if you’re newer in your career and haven’t lived through one from start to finish yet), but they are a common feature of how our industry works.

Every ten years or so, everything we know will change, and we’ll be forced to either retire or relearn how to operate. It’s not easy, but if you want to be successful over not a ten-year but a forty-year timeframe, you have to look at these as a rare gift: much of the board will be swept clean, we get to reimagine our professional identities, and then start again.