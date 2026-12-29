# WatchSub

**A little pixel display for your follower counts. It sits on your Windows desktop, and when somebody new follows you, a pelican eats the old number.**

<p align="center">
  <img src="docs/images/bite.gif" width="483" alt="The pelican walks in, eats the follower count digit by digit, walks home, and the new number rolls in">
</p>

One small `.exe`. No browser tab, no account with us, no installer.

<p align="center">
  <img src="docs/images/face-tiktok.png" width="270" alt="TikTok count on the display">
  <img src="docs/images/face-youtube.png" width="270" alt="YouTube count on the display">
  <img src="docs/images/face-facebook.png" width="270" alt="Facebook count on the display">
</p>

*All numbers and names in these pictures are made up.*

## What it does

- Shows **YouTube**, **Facebook Page** and **TikTok** followers, one after another.
- Stays on top of other windows. Drag it anywhere; it remembers the spot.
- Has six sizes. Drag the corner and it snaps from one to the next, so every dot stays sharp.
- Checks the numbers every 15 minutes, 30 minutes, 1 hour or 3 hours. You choose.
- Turns the number grey when a platform has not answered for a while, instead of pretending it is fresh.
- Can start together with Windows.
- Is quiet when nothing happens: about 0.2 % of one CPU core at rest on our test PC, and nothing is redrawn. It uses roughly 100–200 MB of memory.

## Using it

| Do this | And this happens |
|---|---|
| Click the platform icon | Next platform |
| Click a shortened number, like 12.3K | The full number, for three seconds |
| Click the mascot, or right-click anywhere | Settings open |
| Drag the display | It moves |
| Drag the bottom right corner | It changes size |

The settings are in Thai for now.

<p align="center">
  <img src="docs/images/settings.png" width="363" alt="Settings: three platforms, start with Windows, how often to check, size">
</p>

## Connecting your accounts

You use your own free keys. WatchSub only ever reads.

**YouTube**

1. Enable [YouTube Data API v3](https://console.cloud.google.com/apis/library/youtube.googleapis.com) in a Google Cloud project.
2. [Create an API key](https://console.cloud.google.com/apis/credentials) and limit it to that API.
3. Paste the key and type your channel's `@handle`.

Checking every 15 minutes uses 96 of the 10,000 free units YouTube gives you each day. YouTube itself rounds counts above 1,000 down to three digits.

**Facebook Page**

1. Copy the App ID and App secret of [your Meta app](https://developers.facebook.com/apps/).
2. In the [Graph API Explorer](https://developers.facebook.com/tools/explorer/), make a user token with `pages_show_list` and `pages_read_engagement`.
3. Paste all three and pick your Page.

**TikTok**

TikTok gives follower counts only to registered developer apps. If you have one, WatchSub reads the number by itself:

1. In [your TikTok app](https://developers.tiktok.com/apps/), add Login Kit for Desktop with the redirect URI `http://127.0.0.1:*/callback/` and the scopes `user.info.basic` and `user.info.stats`. A sandbox app is enough for your own account.
2. Paste the Client key and Client secret, press the button, and allow it in the browser.

No app? Type the number yourself; it stays until you change it.

## Your keys stay yours

- Keys are encrypted by Windows (DPAPI) for your Windows user. The file is useless on another PC.
- The Facebook App secret and user token are used once and never saved. Only the Page token is kept.
- For TikTok the Client key, the Client secret and a refresh token are kept, because the sign-in has to renew itself.
- WatchSub itself contacts three addresses: `youtube.googleapis.com`, `graph.facebook.com` and `open.tiktokapis.com`. Help pages and TikTok's sign-in page open in your browser, and only when you press a button.
- While you sign in to TikTok, and for three minutes at most, WatchSub listens on your own PC (`127.0.0.1`) for the browser's answer. Nothing outside your PC can reach it.
- No analytics, no update check, no log file.
- Everything it saves is in `%LOCALAPPDATA%\WatchSub`. Disconnecting an account deletes its key.

## Bring your own mascot

The pelican is a text file. Draw another creature with letters, one letter per dot:

```text
name = Pelican
case = #ff6a13

[colors]
W = #fff4e0
O = #ff8a00
Y = #ffc400
K = #000000

[shut]
........W.W...
.......WWWWW..
......WWWWWWW.
......WKKWWWW.
......WKKWWWW.
OOOOOOOWWWWWW.
...
```

Save it as `%LOCALAPPDATA%\WatchSub\mascot.txt` and start WatchSub again. The case takes the mascot's colour. The full format, with the open mouth and the two leg steps, is in [`engine/mascot_builtin.blood`](engine/mascot_builtin.blood). If something in the file is wrong, the pelican comes back.

## Try it without any keys

```powershell
.\WatchSub.exe --sample
```

Made-up numbers, no connection to anywhere. Click the number once, then press `=` to gain followers, `-` to lose some, and `t` for the next platform.

## Build it

WatchSub is written in [Blood](https://github.com/anomalyco/blood), a young language that still changes often, so the version is pinned to **0.0.26**. On Windows, Blood also needs Clang with `lld-link`, the Visual Studio C++ Build Tools and a Windows SDK.

```sh
blood test       # run the tests
bash build.sh    # makes dist/WatchSub.exe
```

| Folder | What is in it |
|---|---|
| `engine/` | Reading the platforms, saving, encryption, timing |
| `face/` | Digits, icons, the mascot and its moves |
| `window/` | The window, the settings and the connecting pages |

## Good to know

- Made for Windows 11 on a 64-bit PC (the processor needs AVX2). Windows 10 should work but has not been tried.
- The `.exe` is not signed, so Windows may ask before the first start.
- WatchSub is not made or endorsed by YouTube, Facebook or TikTok. Their names and logos belong to them.
