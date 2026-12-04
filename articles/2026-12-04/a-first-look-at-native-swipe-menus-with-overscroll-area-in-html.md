---
title: "A first look at native swipe menus with overscroll area in HTML"
source: "https://blog.master.dev/a-first-look-at-native-swipe-menus-with-overscroll-area-in-html/"
publishedDate: "2026-12-04"
category: "css"
feedName: "Frontend Masters Blog"
author: "Chris Coyier"
---

![](https://i0.wp.com/blog.master.dev/wp-content/uploads/2026/12/Screenshot-2026-12-03-at-4.07.35-PM-scaled.png?fit=1024%2C673&quality=80&ssl=1)

[Brecht De Ruyte show off](https://utilitybend.com/blog/a-first-look-at-native-swipe-menus-with-overscroll-area-in-html#what-are-overscroll-areas) how we’re getting swipe-from-an-edge content with just HTML/CSS by virtue of _attributes_:

`<body overscrollcontainer>   <aside id="menu" overscrollarea>    <!-- menu stuff -->    <button command="hide-overscroll" commandfor="menu">      (Required!) Close Button    </button>  </aside>   <header class="site-nav">    <button command="toggle-overscroll" commandfor="menu">      (Required!) Toggle Menu    </button>  </header>   <main> ... </main> </body>`
Code language: HTML, XML (xml)

There is a lot to know, though, so check out Brecht’s article for the meat.