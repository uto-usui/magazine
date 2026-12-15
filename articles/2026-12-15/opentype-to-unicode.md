---
title: "OpenType to Unicode"
source: "https://microsoft.design/articles/opentype-to-unicode/"
publishedDate: "2026-12-15"
category: "design"
feedName: "Sidebar"
---

Expanding typographic support across languages and platforms.

Dec 10, 2026   –   The estimated reading time is 10 min.

 Your browser does not support the video tag.

In the world of fonts and typography, we are proud to announce that OpenType, the font format standard, is moving under the umbrella of the Unicode Consortium. OpenType and the Unicode Standard are complementary technology standards that together are the foundation for support of text today on billions of digital devices of every kind. This milestone agreement will make the designing of typography easier to support a wider range of languages, platforms, and experiences. The incredible story of how we got here involves three of the industry’s leading tech companies, Microsoft, Adobe, and Apple, who each developed competing font technologies that eventually merged into OpenType.

> _This milestone agreement will make the designing of typography easier to support a wider range of languages, platforms, and experiences._

## How TrueType sparked the font wars

To understand OpenType and the significance of its move to the Unicode Consortium you have to go back to the beginning – well, not quite to the very beginning when printing with movable metal type was pioneered in Korea and Germany. Our story starts with TrueType. Invented by Apple in the late 1980’s, TrueType was a font technology created to improve upon and compete with the dominant PostScript Type 1 font format developed by Adobe. TrueType technology was integrated into Apple’s OS7, licensed to Microsoft, and built into Windows 3.1. The move prompted what became known as the TrueType vs PostScript “font wars,” which raged during the first half of the 1990’s.

_“…it all came back to me. And we designed it all into the Mac. It was the first computer with beautiful typography. If I had never dropped in on that single course in college, the Mac would have never had multiple typefaces or proportionally spaced fonts.”  
_  
– Steve Jobs, 2005 Stanford Commencement Address.

![Box for the Microsoft TrueType Font Pack for Windows, which supported the transition from OpenType to Unicode, covered in various handwritten signatures and congratulatory notes.](https://microsoft.design/wp-content/uploads/2026/10/Box2.webp)

At this time, some of the original Apple engineers who worked on TrueType also started the Unicode Consortium, an organization that set out to encode the world’s languages, and allow for the interoperability of text-based content. Microsoft, as a founding member of the Unicode Consortium, made a key decision in 1989 to base their font character encoding on this emerging standard. Even though Windows 3.1 was not Unicode-based, Microsoft decided that Windows NT (at that point still known as OS/2 3.0 NT) would be.

![A hanging file folder drawer containing organized files with labels including Apple TrueType Spec, Windows NT, SPAG, Corporate Memos, and TrueType Funny.](https://microsoft.design/wp-content/uploads/2026/10/image-2065419533.webp)

![Four VHS tapes on a shelf, three labeled as Microsoft Studios training videos and one labeled “Microsoft ClearType Technology.”](https://microsoft.design/wp-content/uploads/2026/10/image-2065419506.webp)

TrueType and OpenType training videos on VHS tape.

> _Microsoft was a founding member of the Unicode Consortium and made a key decision in 1989 to base their font character encoding on this emerging standard._

Unicode focused more on characters as semantic entities rather then their presentation. A simple explanation of this is that even though the character lowercase ‘a’ can be expressed or presented as a one-story or two-story version, the character ‘a’ still has the same meaning. In some writing systems like Arabic, the “presentation form” changes based on its position in a word. Unicode intentionally doesn’t handle different presentation forms.

![A person holding a Microsoft Developer Network newsletter from November/December 1995, featuring articles on TrueType font improvements and Windows NT 3.51 accessibility features.](https://microsoft.design/wp-content/uploads/2026/10/Greg-Hitchcock-holds-a-copy-of-MSDN.webp)

Greg Hitchcock holds a copy of MSDN News with stories about TrueType Open and Windows NT fonts.

![A man wearing a black baseball cap that reads “Microsoft TrueType Open” above an icon of a golf ball on a tee.](https://microsoft.design/wp-content/uploads/2026/10/Paul-Linerud2.jpg)

Microsoft typography team “old timer” Paul Linnerud models a TrueType Open hat from his collection.

Apple went on to develop TrueType 2.0 (later known as TrueType GX) to deal with presentation requirements for languages such as Arabic. For a variety of reasons Microsoft did not license TrueType GX from Apple, but went on to develop TrueType Open as a method to handle this.

The approaches taken by TrueType GX and TrueType Open to solve this problem were significantly different, but ultimately both technologies supported the display of presentation forms and the handling of high-end typographic font features.

![Two technical specification documents: “TrueType Open Font Specification Version 1.0” and “OpenType Font File Specification Version 1.01,” with “judysa” handwritten on the latter.](https://microsoft.design/wp-content/uploads/2026/10/docs.webp)

## TrueType + Type 1 = OpenType

During a fateful March 7, 1996, meeting between Microsoft and Adobe, it was reported that the engineers who were present, hurled barbs in each direction, criticizing the respective technologies, before the bosses called a truce, and decided it was time to end the war.

* * *

\*\*\* DRAFT OF LETTER OF INTENT 4/5/96 \*\*\*  
\*\*\* NON-BINDING / FOR DISCUSSION ONLY \*\*\*  
Proposal: Microsoft and Adobe will define and establish, as the industry standard, a unified font format that encompasses both major font formats (TrueType and Type1). This format will be supported on Windows, on other operating system platforms, and on the Web.  
– – –  
Unifying TrueType and Type 1 font formats will create a universal format, enabling simple drag and drop installs with no functional differences between Type 1 data and TrueType data. The fonts will just work.”

* * *

It’s worth noting that [type on the web](https://microsoft.design/articles/from-paper-to-pixels-the-evolution-of-cleartype-and-onscreen-reading/) was a major motivator for both parties, with Microsoft’s release of a set of TrueType core fonts for the web, and plans to expand “font embedding” to the internet, adding urgency to the work. So, this effort was seen as a way to not only end the font wars, but also as a way to avoid a costly web font war.

The outcome was OpenType, developed jointly by Microsoft and Adobe, built on the technology invented by Apple, and offering better support for professional typography and international language support. So where did the name come from? Microsoft’s longtime font guru Greg Hitchcock gives credit to fellow engineer Dean Ballard.

![Five versions of the lowercase letter “a” shown in various styles, including a sketched version, a pixelated version, an outlined vector version, a standard serif version, and a ligature “æ.”](https://microsoft.design/wp-content/uploads/2026/10/a.webp)

“It took about a month-and-a-half to come up with the OpenType name, which I remember as being created by Dean B. It was originally called TrueType Open. Then in some documents, it was referred to as ActiveType. Then more formal documents called it NewType. Finally, by mid-April to early May it was called OpenType” he said.

OpenType was officially announced on May 6, 1996:

“OpenType promises to simplify the way customers use today’s fonts and set the stage for significant innovation in the quality of type both on-screen and in print,” said Bill Gates, chairman and CEO of Microsoft. “We look forward to collaborating with Adobe to advance type technology still further, and to making the process of installing, and using fonts seamless for all customers.”

> _This effort was seen as a way to not only end the font wars, but also as a way to avoid a costly web font war._

![A May 6, 1996, press release announcing a collaboration between Microsoft and Adobe to create the OpenType font standard.](https://microsoft.design/wp-content/uploads/2026/10/1996.png)

![A 1997 press release from Adobe Systems and Microsoft announcing the OpenType font specification.](https://microsoft.design/wp-content/uploads/2026/10/1997_2.png)

![Insert Character dialog box displaying the lowercase letter “a”.](https://microsoft.design/wp-content/uploads/2026/10/a-character2.png)

“This initiative is great news for users and developers,” said John Warnock, co-founder and CEO of Adobe. “By having both TrueType and Type 1 available in Windows, we’re providing customers with the best type solution regardless of whether they’re working with print or online documents.”

And the specification was published on both Adobe and Microsoft’s web sites in April of the following year. Over time other industry players became involved in extending and supporting the standard. Google in particular took an active role in this regard.

## How OpenType became the standard format

The war was over but another battle remained. OpenType was an industry standard, controlled both by Microsoft and Adobe. Improvements, suggestions, and new features had to go through the control of these large multinational entities. In this regard, a new unexpected player emerged, the film and television industry. This industry needed a font format for digital video, one that was open, and standardized through a recognized standards body.

That’s how OpenType, or rather the “Open Font Format” (OFF) (a rebranding to avoid legal complexities associated with the OpenType trademark) ended up being standardized through the Motion Picture Expert’s Group (MPEG), a standards development group working jointly under the International Organization for Standardization (ISO) and the International Electrotechnical Commission (IEC). OFF was formally adopted as a standard in March 2007 as ISO/IEC 14496-22. The MPEG connection is also how the font format and web font technologies earned a Technology & Engineering Emmy in 2021.

> _The film and television industry needed a font format for digital video, one that was open, and standardized through a recognized standards body._

![A man in a suit smiling while holding an Emmy Award trophy at an OpenType to Unicode awards ceremony.](https://microsoft.design/wp-content/uploads/2026/10/Si_3_bw.png)

Si Daniels joined other font technology reps at the Technology & Engineering Emmy® Awards in April 2022 – the group was recognized for contributions in the Standardization of Font Technology for Custom Downloadable Fonts and Typography for Web and TV Devices

![A Technology and Engineering Emmy award statue with a plaque identifying the 2020-2021 recipient as ISO/IEC SC29 WG3 for standardizing font technology, including OpenType to Unicode, for custom downloadable typography.](https://microsoft.design/wp-content/uploads/2026/10/polaroid3.png)

The standardization through ISO/IEC cemented OpenType as the de-facto standard for font technology, giving industries a reason to abandon proprietary technologies and fully embrace the format. The Web Open Font Format (WOFF and WOFF2) are compression technologies and wrappers around OpenType. Emoji are delivered via extensions to OpenType that allow for color and gradients. OpenType “variable fonts” reintroduce and extend technology first implemented in TrueType GX to add weight, width, and other axis to a single font file.

## Unicode is where writing systems get digitized

So why move OpenType to the Unicode Consortium? Logistically, Unicode is where many hardcore font nerds already hang out – the people who have spent years working out the encoding of dozens of scripts from South and Southeast Asia, support of emerging writing systems from Africa, ancient writing from every part of the world, and whether or not Klingon script merits encoding. Several of the companies that make the fonts, and those who develop the software that consumes them, are already active members of the organization. They regularly attend meetings and contribute to discussion, which is not as true for the MPEG context in which fonts and text are only a tiny portion of the work.

![A row of six technical reference books on a shelf, including titles on Ethnologue, Fonts & Encodings, Unicode Demystified, and various editions of The Unicode Standard.](https://microsoft.design/wp-content/uploads/2026/10/unicode-books.webp)

Copies of the “Unicode Book” and related character encoding reference books

> _But fonts are clothes that text wears, regardless of the writing system, fonts bring personality, legibility and readability to text-based content._

More importantly for people who use typefaces, fonts and character encoding are interrelated. Unicode started out as an encoding standard where every character in use would get its own “codepoint,” a pre-requisite in support of the world’s languages on computers and phones, and essential for the interoperability of text. But fonts are clothes that text wears, regardless of the writing system, fonts bring personality, legibility and readability to text-based content, and facilitate the advanced typography demanded of professional publishing. Interoperability of text also requires interoperability of fonts. So, with this in mind Unicode is a natural fit for OpenType, not just to bring typography to the world’s writing systems, but “beautiful typography” just as Steve Jobs intended. 🙂