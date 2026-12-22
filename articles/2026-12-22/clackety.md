---
title: "Clackety"
source: "https://sidebar.io/out/50263"
publishedDate: "2026-12-21"
category: "design"
feedName: "Sidebar"
---

Type anywhere or tap a key to try it.

Volume Stereo

## Now playing  
_in Chrome._

Hear every keystroke in your notes and email. Leave the rest of the web quiet.

[Add to Chrome](https://chromewebstore.google.com/detail/clackety/higdnmjaknpgbkddkpfcigmnphhgoajc)

### Choose where to play

1.  Open a website and select **Clackety** from Chrome’s Extensions menu.
2.  Choose a keyboard and press **Play** to hear it.
3.  Choose **All sites**, or select **Some sites** and click **Add this site**. Allow access when Chrome asks.

Sound plays locally. Clackety skips password inputs and never saves what you type.

## Make your  
_app click._

Add the same 23 sounds to your own editor, game or website. Clackety works with JavaScript and TypeScript, with no runtime dependencies.

[Read the docs](https://github.com/hunvreus/clackety#options)

### JavaScript quick start

```
npm install clackety
```

```
import { clackety } from 'clackety'

const keyboard = clackety({
  switch: 'cherry-mx-black-abs'
})

document.querySelector('button')
  .addEventListener('click', () => {
    keyboard.enable()
  })
```

Browsers need a click or tap to start audio. This example uses the first button on your page.