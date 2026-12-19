# Endgame

A study-then-chess timer that looks like a chess clock. He studies first (default 1h 40m, in as many sessions as he likes). Then chess opens for 40 minutes. Chess played past the limit is logged as overtime. A calendar shows how long he studied each day.

Nobody needs an account to *use* it. Each clock has a private code; everyone who opens the link with that code shares the same clock, synced between phones and computers.

## Files

| File | What it is |
|---|---|
| `index.html` | The whole app |
| `config.js` | Where the database address and public key go |
| `setup.sql` | Creates the database table (run once) |
| `manifest.webmanifest`, `icon-*.png` | App name and icon for the iPhone home screen |

## One-time setup (about 15 minutes, all free)

Only you (the adult) make accounts. Your brother never needs one.

### 1. Database (Supabase)

1. Go to supabase.com and sign up (free plan).
2. Click **New project** and pick any name (e.g. `endgame`), a database password (save it somewhere) and the region closest to you. Wait about a minute for it to start.
3. Open **SQL Editor**, then **New query**. Paste everything from `setup.sql` and click **Run**. It should say "Success".
4. Click **Connect** at the top (or go to **Project Settings → API**). Copy:
   - the **Project URL** (looks like `https://abcdefgh.supabase.co`)
   - the **anon** / **publishable** key (a long string). Do **not** use the `service_role` / secret key.
5. Paste both into `config.js`.

Note: on the free plan, Supabase pauses a project after a week with no use. If he uses the app daily, that won't happen. If it ever does, log in to Supabase and click **Restore**.

### 2. Website (GitHub Pages)

1. Make a new repository on github.com named `endgame`. It can be public, since nothing private is in these files.
2. Upload all files from this folder (**Add file → Upload files**), or push them with git.
3. In the repo, go to **Settings → Pages**. Under **Branch**, pick `main` and `/ (root)`, then **Save**.
4. After a minute the site is live at `https://YOUR-USERNAME.github.io/endgame/`.

### 3. Make the clock and give it to him

1. Open the site and tap **Make a new clock**.
2. Scroll to **Share this clock**, tap **Copy link** and send the link to him (e.g. on WhatsApp or iMessage).
3. On his iPhone: open the link in **Safari**, then **Share → Add to Home Screen**. It now opens like an app.
   If the home-screen app ever asks for a code, he types the code shown under "Share this clock".
4. Open the same link on your phone to follow along.

## Two people on one clock

- The first person on a clock is the chess player: study first, then limited chess.
- Anyone else adds themselves from **their own phone** with **Add me** in the family strip. They get a study timer with a daily goal, plus their own activities (e.g. Gym, Reading), editable under **My plan**.
- The family strip at the top shows each person live ("Study now · 35m"), today's progress, streak and note. Tap a person to open their full page and calendar.
- **This week's study** is a scoreboard from Monday to Sunday.
- Each person has their own time zone (under their plan). Their days, streak and calendar follow it. The strip shows "…there" with their local time.
- Each phone remembers who it belongs to. Change it under **On this phone I am**.

## Good to know

- The page needs to be open for the beeps. It can't send notifications or block chess apps when closed. For hard limits, use iPhone **Settings → Screen Time → App Limits** alongside it.
- If he forgets to start the timer, use **Add or fix time**. **Undo last session** removes the most recent session.
- Change the plan anytime under **Daily plan**. The streak and calendar use the current plan.
- Anyone with the code can use the clock, so keep it in the family. To start over, tap **Use another code**, then make a new one.
- Test mode: with `config.js` empty, the app still works but saves only in that one browser.
