# Follower numbers: can today's connections read them? (29 Dec 2026, docs + code only, no platform call)

| Platform | With today's connection? | Owner must do | Exact? | Ask | Links |
|---|---|---|---|---|---|
| Facebook | **Yes** (saved Page token; `followers_count`; app already requires `pages_read_engagement` + `pages_show_list`) | Nothing if the Page is connected | No rounding documented | Hourly + on open | [F1] [F2] [F3] |
| YouTube | **Yes** (`channels.list?part=statistics&mine=true`; `youtube.readonly` is already asked; no API key) | Nothing if signed in | **Rounded down to 3 significant figures above 1,000**, even for the owner. 12,345 -> 12,300 | Hourly (1 unit; 24 of 10,000/day; uploads have their own 100/day bucket) | [Y1] [Y2] [Y3] [Y4] |
| TikTok | **No.** Buffer shows no follower field | Register a TikTok developer app, make a Sandbox, add own account, sign in; or type the number by hand | Integer `follower_count`; rounding not documented | Hourly (limit 600/min) | [B] [T1]-[T6] |

**Notes**
- Facebook `fan_count` = likes; use `followers_count`. Limit is 4800 x engaged users per 24 h [F2]. App uses Graph v27.0; long-lived Page tokens have no expiry date but can be invalidated [F3].
- TikTok route: Display API, scope `user.info.stats`. Sandbox needs no review, up to 10 accounts you own [T3]; desktop sign-in allows localhost, needs PKCE [T4]; access token 2 h, refresh 180 days [T5]. Production review forbids personal-use apps [T6], so Sandbox is the only fit. Effort: medium (new sign-in like google_signin.py, new settings row, account registration by the owner).
- Buffer: checked its reference in two reads; the page is long and was summarised by a reader tool [B].
- No scraping. No other official way found.

## Window
Important: account keys live only in the browser's localStorage, so a separate Python window cannot fetch numbers itself.

**Document Picture-in-Picture** [W1]
- Pro: always on top; reuses the HTML ticker and the page's saved accounts.
- Con: needs a click to open, closes with its tab, position cannot be set, Chrome may clamp size (minimum not documented).

**tkinter** [W2] [W3]
- Pro: standard library; `-topmost`, `overrideredirect` (no frame); position can be set.
- Con: ticker must be redrawn in Python; numbers must be handed over by an open page (or keys stored on disk, against the project rule).

Server: the desktop icon runs `--idle-stop`; it closes 10 minutes after the last Page Helper tab (server.py `watch_idle`). PiP keeps its tab open by nature. A tkinter window inside the server would die with it.

**Recommend: Document PiP.** Price: a Page Helper tab must stay open.

## Draft (ticker/index.html)
70 lines, 5.9 KB. LED grid 58x16 on a 1160x320 canvas (scales to width); small version 174 px wide (canvas about 3.6:1). Expects one integer per platform (TikTok, YouTube, Facebook), sample values 3 digits. From its coordinates, only 3 digits fit cleanly: 4+ digits need a layout change.

## Not certain -> smallest test
1. Facebook/YouTube return the number with the real saved tokens: one read-only GET each from the connected app, compare with the number on the Page/Studio. (Needs owner's OK; no AI.)
2. YouTube sign-in may lapse every 7 days if the Google project is in "Testing" [Y5]: owner looks at the publishing status.
3. TikTok Sandbox really grants `user.info.stats` (not stated): register and sign in once, read once, before writing app code.
4. PiP smallest size, its top bar, and whether Chrome memory saver discards the hidden tab: a 20-line local page on port 8769, leave 30 minutes.

**Score 8/10.** Weakest point: nothing tried against the real platforms; docs were read through a summarising tool.

[F1]: https://developers.facebook.com/docs/graph-api/reference/page/
[F2]: https://developers.facebook.com/docs/graph-api/overview/rate-limiting/
[F3]: https://developers.facebook.com/docs/facebook-login/guides/access-tokens/get-long-lived
[Y1]: https://developers.google.com/youtube/v3/docs/channels/list
[Y2]: https://developers.google.com/youtube/v3/docs/channels
[Y3]: https://developers.google.com/youtube/v3/determine_quota_cost
[Y4]: https://developers.google.com/youtube/data/revision_history
[Y5]: https://developers.google.com/identity/protocols/oauth2
[B]: https://developers.buffer.com/reference.html
[T1]: https://developers.tiktok.com/doc/tiktok-api-v2-get-user-info
[T2]: https://developers.tiktok.com/doc/tiktok-api-v2-rate-limit
[T3]: https://developers.tiktok.com/doc/add-a-sandbox
[T4]: https://developers.tiktok.com/doc/login-kit-desktop
[T5]: https://developers.tiktok.com/doc/oauth-user-access-token-management
[T6]: https://developers.tiktok.com/doc/app-review-guidelines
[W1]: https://developer.chrome.com/docs/web-platform/document-picture-in-picture
[W2]: https://docs.python.org/3/library/tkinter.html
[W3]: https://www.tcl-lang.org/man/tcl8.6/TkCmd/wm.htm

Page dates: none of the fetched pages showed a last-updated date; Facebook's reference shows v27.0; the YouTube rounding entry is dated 10 Sep 2019. All read 29 Dec 2026.
