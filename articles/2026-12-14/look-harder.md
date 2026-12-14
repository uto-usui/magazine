---
title: "Look harder"
source: "https://tympanus.net/codrops/2026/12/06/anton-sokolov-look-harder/"
publishedDate: "2026-12-14"
category: "design"
feedName: "Sidebar"
fetchedBy: "playwright"
---

Anton Sokolov once looked up the Google Maps history of the street where he had his second apartment in Tokyo. Only about 30% of the buildings had been there ten years earlier. “When nothing is permanent, you look harder while things are still in front of you.”

That way of looking runs through everything he makes outside his day job at JetBrains, where most of his work is “helping other people make decisions: strategy, concepts, narratives.” On his own time he keeps [a video journal on YouTube](https://www.youtube.com/@halfof8) and builds personal web projects, turning the places he has walked through into posters, a printed book, sound and 3D worlds.

It all happens at one desk in the smallest room of the apartment. His team is in Europe, so meetings land in his evening, sometimes until midnight. Mornings are for his own projects. “Or I get carried away, and Blender keeps me up until three.”

His desk, in thirty seconds.

## No brief, no client

The two sides feed each other, though not by copying. The channel keeps his hands in skills he doesn’t always use at work: “coding, tool pipelines, 3D, layout, bilingual scripts.” He comes back to the day job with a fresher eye, “and that has solved real work problems more than once.” In the other direction, work taught him to treat his own process like a product. When the channel needed a steady rhythm, he designed tools for it, “the way I would for a team.”

One difference he keeps on purpose. At work, design is a tool for solving someone’s problem. “On my own projects, there is no brief, no client, no paywall, so it becomes a challenge of listening to yourself and deciding what to do.”

## Layers within layers

When he started his career, Swiss and German design was the trend. “Everyone was doing a version of it, and I loved it too.” At university he had “a full Bauhaus obsession.” Then he traveled to Hong Kong, and soon after to Japan, and the visual language there struck a chord: “several writing systems on one sign, density, layers within layers.”

He is still in the middle of learning Japanese, and that shapes what he notices. “When you can’t fully read a place, your eye stops at everyday things: signs, packaging, type, the hammer marks on a hotel key tag.” Things that are invisible to someone who grew up there were very visible to him.

And Tokyo rebuilds constantly. That impermanence is why capturing places became part of his process, and why he fell in love with 3D scanning.

## A journal in renders

His journal started as photography. In his twenties he traveled with a set of Japanese camera gear, including a Super-Takumar lens “that later turned out to be radioactive.” Then social media arrived, and the hobby faded. The wish to keep a journal didn’t.

So he replaced travel photos with CGI. A month in Patagonia, “with no signal, just wind, rain and granite peaks,” became the first 3D piece. Many trips to Hong Kong became a corner house built from what he had collected there. At the Okada Museum in Hakone he couldn’t take photos, so its carved jade cicadas became a fictional exhibition poster. Sometimes a piece is a reply to himself: he read a book, imagined a different cover, and designed it.

![Two posters from Anton’s journal, one of them for the jade cicadas of the Okada Museum](https://tympanus.net/codrops/wp-content/uploads/2026/11/anton_journal_posters.jpg?x80177) ![A Book Club cover for Kōbō Abe’s The Box Man, and a poster on shooting with the Super-Takumar 50mm lens](https://tympanus.net/codrops/wp-content/uploads/2026/11/anton_journal_posters_2.jpg?x80177)

Posters from his journal, among them the fictional exhibition poster for the Okada Museum’s carved jade cicadas and a Book Club cover for Kōbō Abe’s _The Box Man_.

That half of the journal grows on its own, from daily notes. The other half is planned. On Mt. Fuji he set out to study the iron brands stamped into walking sticks. He collected every stamp on the way up and interviewed the station wardens “in my broken Japanese.” It wouldn’t fit on a poster, so it became [a website](https://fuji.halfof8.com/): his friend [Christina Danilina](https://www.behance.net/ChrissKa) drew the backgrounds, and he modeled the stick in 3D and redrew every stamp.

Then the posters and Fuji became a printed book, _Half of a Book_, styled after Japanese books from the ’60s and ’70s “but filled with renders.”

The [Mt. Fuji walking stick site](https://fuji.halfof8.com/).

![A book spread with the stamps of the mountain huts on Mt. Fuji over ink-wash mountains](https://tympanus.net/codrops/wp-content/uploads/2026/11/anton_book_fuji_stamps-scaled.jpg?x80177) ![A book spread with a jellyfish render over the words Shu, Ha, Ri](https://tympanus.net/codrops/wp-content/uploads/2026/11/anton_book_shu_ha_ri.jpg?x80177) ![A book spread titled My path to the language, with large Japanese characters standing as 3D blocks](https://tympanus.net/codrops/wp-content/uploads/2026/11/anton_book_language-scaled.jpg?x80177) ![A book spread with a pale map of Japan and vertical Japanese text](https://tympanus.net/codrops/wp-content/uploads/2026/11/anton_book_japan_map-scaled.jpg?x80177) ![A book spread on the Asahi Pentax Super-Takumar lens](https://tympanus.net/codrops/wp-content/uploads/2026/11/anton_book_super_takumar.jpg?x80177) ![A book spread of Japanese cultural bits around a sculpted render](https://tympanus.net/codrops/wp-content/uploads/2026/11/anton_book_cultural_bits.jpg?x80177)

## Building the tool

The channel is the planned half now. Each video is one story, written scene by scene and built in Blender, and he has built his own tools to make them. “I build a tool when the default starts stealing attention away from what I’m making.”

![Anton’s desk, with a Tokyo Liminal Stations scene open on the monitor](https://tympanus.net/codrops/wp-content/uploads/2026/11/anton_desk_photo-scaled.jpg?x80177)

His desk, with a Tokyo Liminal Stations scene in progress.

The scripting app came first. Every video is one Blender file with no cuts, so timing is the skeleton, “not something I fix in the edit.” A text document doesn’t know how long a scene lasts. In his app, each scene is a column with its duration, voiceover, on-screen notes and references. It estimates seconds from the word count, so even the first draft has timing. When he records, it switches to big type, one scene at a time.

The motion pipeline came from pain. His title cards were PNGs exported from Figma, placed by hand in Blender, wired through a shader setup and keyframed manually. “That works for four elements. It doesn’t work for ten per card across a whole video.” He tried to stay inside Blender with geometry nodes first, and it went past what he could manage. Now a Figma plugin exports the layout, a web app generates the pattern animation, and a Blender plugin stacks it as planes in 3D.

Someone in the comments called three tools a stretch. “Fair: if I change the look late, I re-render. But I stopped designing animations one by one and started designing a system that makes them.”

![Anton’s script app, with each scene in its own column](https://tympanus.net/codrops/wp-content/uploads/2026/11/anton_script_app.jpg?x80177) ![Anton’s motion app, generating a pattern animation with density, proximity and stagger controls](https://tympanus.net/codrops/wp-content/uploads/2026/11/anton_motion_app.jpg?x80177) ![Anton’s visual music app, a dark grid of coloured note tiles under koto, key, BPM and swing controls](https://tympanus.net/codrops/wp-content/uploads/2026/12/anton_visual_music_app-scaled.jpg?x80177)

## A full stop

When he and his wife [Sonia](https://soniclay.com/) moved to Japan, journaling became their shared way of learning the country, “through travel, weather, and folklore.” The places they visited became stamps, each with a woodblock landscape. Then the stamps became Darumas. Sonia shaped one in clay for each landscape: “frost blue for frozen winter rivers, mineral stains for onsen towns.” They scanned each sculpture, and Anton built an animated world around it in Blender. They called it Clay Garden.

The split between them is simple: “Sonia owns the object, I own the world around it.” His part starts when hers is finished, and a firing can’t be undone. He doesn’t know what Sonia will sculpt next, or how it will look after the kiln. She doesn’t know which world he’ll put it in.

“What I like most is that Sonia’s object puts a full stop,” he says. In 3D he can redo anything, but redoing her sculpture would make no sense. It would break the continuity “from the place we walked, to the clay, to the world I build around it.”

## Starting from a place

So many of his pieces start from places. “Because nobody can give me a place secondhand.”

The Hong Kong corner house started with a problem. Across many trips he had collected signs, sounds and rituals, and no single photo could hold them all. So he designed a building to house them. It has road signs in Prison Gothic, “a type once hand-painted by prisoners,” windows taped before a typhoon, and laundry with shirts from _Chungking Express_ hanging on the balcony.

Ebisu was his first home in Japan. This year he found out the building was demolished. “It’s the first home of mine I can’t walk back into.” So he rebuilt the walk from the station from 3D scans, photographs and memory: “the tofu shop, the Narita Express, the incineration plant, the footbridge I caught just before it was replaced.”

The method is the same each time. He rarely just films a place. He scans it and breaks parts of the scan on purpose, “so it looks less like a camera saw it and more like I remember it.”

![A 3D corner house in Hong Kong with neon signs, green window frames and a flag on the balcony](https://tympanus.net/codrops/wp-content/uploads/2026/11/anton_hong_kong_corner_house.jpg?x80177) ![A 3D scan of the Saison Daikanyama apartment building, partly broken apart](https://tympanus.net/codrops/wp-content/uploads/2026/11/anton_saison_daikanyama.jpg?x80177)

The [Hong Kong corner house](https://youtu.be/knOS1jH6LqA), and Saison Daikanyama, his first home in Japan, rebuilt from 3D scans for [the Ebisu video](https://youtu.be/7jG2tWO_s4k).

> “What I’m after is the memory, and _the place is how I get to it._”

## Sound first

Often, sound is what he remembers first about a place. Cicadas in a Tokyo summer were “loud enough to become a poster.” Then there’s the five o’clock chime, and the konbini door.

During COVID he wrote music for his web projects on his own instruments: a guitar from a blues musician, and a shakuhachi Sonia gave him for his birthday. “With a shakuhachi, if you can’t control your breath, the instrument refuses to sound.” Music isn’t something he does professionally. “For me it’s a form of meditation.”

So he feels lucky that [Sasha DZA](https://youtube.com/@sashadza) now writes the music for the channel. Sasha builds his own instruments too, at [LightReft](https://www.lightreft.jp/) in Jimbocho. Anton finishes the picture first and sends it over, “and what comes back changes how I see my own cut.” As Sasha puts it, nothing is dumber than explaining sound with words, so their collaboration is wordless. “He composes the way he feels, and I enjoy this crazy mix.”

![An exploded 3D view of the Monolit instrument, its stickered case over the circuit board](https://tympanus.net/codrops/wp-content/uploads/2026/11/anton_monolit_lightreft.jpg?x80177)

Monolit by LightReft, custom by Sasha DZA, with PCB silkscreen art by Mujuice.

## One person, one place, one obsession

He has also judged for the Webbys. After a long stack of entries, he says, polish stops registering. “Almost everything is well made. What I remember is a specific source: work that could only have come from one person, one place, one obsession.”

The thing he saw recently and wished he had made is a toddler book, もいもい (Moi-Moi). They found it at a friends’ house, where the friends’ daughter was reciting it with her mother. Later he learned it was developed with researchers: they showed babies different illustrations and tracked what held their attention. One shape held it far longer than the others, and that shape became Moi-Moi. “I love the idea of designing something based on how babies actually perceive the world, rather than how adults imagine they do.” At home they have a lot of fun with it, “especially when Moi-Moi suddenly changes scale from page to page.”

The other one he got close to. [Borrowed Matter](https://borrowed-matter.myshli.com/) is a sculpture by Emmy-nominated artist Danil Krivoruchko: 606 real objects collected across twelve countries, grown together like coral. Anton designed its website, “but the idea is his, and it’s the most extreme journal I’ve seen.”

The rule is that everything in it is something Danil no longer has. His sandals fell apart in Seoul, so he thanked them, photographed them and threw them away. “The photograph wasn’t how he kept them.”

## What keeps coming back

Games came first. His late childhood was the late-’90s PC: _Fallout 2_ and the LucasArts adventure games, _Full Throttle_, _The Curse of Monkey Island_, _Grim Fandango_. Looking back, they taught him that a world can be assembled from drawn and rendered layers and still feel completely real. _Grim Fandango_ put its characters over pre-rendered 3D backgrounds and built one city out of Art Deco and the Day of the Dead. And the interface can belong to the world: _Fallout 2_’s Pip-Boy and those rusty panels “weren’t laid on top of the game; they were part of it.” That is close to how he treats on-screen graphics now. “They stand inside the scene, not on top of it.”

Then film, and one kind of shot in particular: the oner, a whole scene in a single unbroken take. The famous ones announce themselves, like the battle in Bexhill in _Children of Men_. The ones he comes back to more are quieter, like a 57-second lateral tracking shot in Mamoru Hosoda’s _Wolf Children_. The camera slides along the school corridor from classroom to classroom, and Yuki and Ame grow from first to fourth grade without a cut. “She finds her place, he starts skipping class. Years pass in one move, and I feel only animation could do that.”

It keeps coming back because his videos are built the same way: a single Blender file, one continuous camera, no cuts. “Without a cut to reset your eye, the camera has to do the editing: reframe, reveal, wait.” Hosoda’s shot is the one he thinks about when he wants time to pass without saying so.

It is also why he wants to tell stories with less voiceover. He started exploring that with his [Tokyo Liminal Stations](https://youtu.be/mdHwQI47oWU) video, “but that’s just the tip of the iceberg.”

Thirty seconds of Tokyo Liminal Stations. [Watch it on YouTube](https://youtu.be/mdHwQI47oWU).