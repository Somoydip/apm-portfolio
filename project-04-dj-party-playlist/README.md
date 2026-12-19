# Project 4 — NEON DECK: The Aux, Handled

A party-DJ website in the spirit of [naux.party](https://www.naux.party/): tell it the room and it builds the set, then DJs it hook-to-hook with no dead air. Black/acid-lime brutalist UI, single self-contained `index.html`, vanilla JS, songs streamed through official YouTube embeds (YouTube IFrame API) — no audio files are bundled, so playback stays legal.

**Live:** https://somoydip.github.io/apm-portfolio/project-04-dj-party-playlist/index.html

## How it works

1. **Hero** — rotating language word (Hindi → Bengali → Punjabi → Tamil → Telugu) with a START A PARTY call to action, plus a "Surprise me" shortcut.
2. **3-step party wizard** — then the set builds itself (25 songs, mixed energy arc building to a peak)
   - Languages, with live song counts — Hindi, Bengali, Punjabi, Tamil, Telugu
   - Per-language genre chips with live counts (Dance, Party, Romantic, Chill, Rap, Wedding, Retro, plus each language's own flavour: Item, Folk, Devotional, Bhangra, Sad, Gaana, Mass)
   - Favourite artists with search, show-all and skip — picks weight the set
3. **Generated set list** — energy-arc ordering, drag-to-reorder (plus ↑/↓ on mobile), remove, per-song energy bars and hook timestamps, and a request-a-song form (catalog matches join the set instantly; others are saved as requests).
4. **Full-screen two-deck player** — the playing video is visible large, cover-filling its panel edge-to-edge (16:9 cover-crop, no empty sides, responsive on mobile), with title/artist overlaid on a gradient shade; the cued next track's artwork cover-fills the side panel. Two YouTube players alternate as Deck A / Deck B. Each song starts at its hook; at hook-end the next deck crossfades in (volume fade + visual swap) while the following song is cued on the idle deck. SKIP, PLAY FULL SONG, pause overlay + spacebar, a waveform scrubber with the hook segment highlighted, a CHANGE modal (current song carries over, the rest is re-picked with new languages/genres/artists), and a two-tap END PARTY confirm.
5. **Ambient glow** — while a song plays, the room light reflects the video: dominant colours are sampled from the track's YouTube thumbnail (canvas, with an energy-based palette fallback), painted as a blurred saturated backdrop plus pulsing radial glows behind the decks. Colours crossfade on every track change, pulse faster/brighter with higher-energy tracks, and dim when paused. The current track's artwork sits in the player bar with a matching glow.
6. **End-of-set recap** — hooks played / skipped / played-in-full stats, per-song outcomes, and a save-set flow.
7. **MY SETS** — saved parties with rename, play again and delete.
8. **HELP TUNE** — crowdsourced hook tuning: listen to the proposed hook (countdown unlocks the vote), vote YES, or NOT QUITE and drag the hook window to the real drop. Tuned hooks are used in your future sets.
9. **SONG LISTS** — the full catalog by language with genres, hooks and energy, each with a PLAY THESE SONGS button (top-energy 25 become the set).

## Catalog (260 tracks)

Every language carries at least 10–15 songs per genre (most genres have far more; songs carry multiple genre tags). YouTube IDs were verified against search results for the official videos before inclusion.

| Language | Songs | Genres (songs per genre) |
|----------|-------|--------------------------|
| Hindi | 51 | Dance 29 · Party 30 · Romantic 16 · Chill 18 · Rap 13 · Wedding 19 · Retro 17 · Item 14 |
| Bengali | 53 | Dance 20 · Party 17 · Romantic 29 · Chill 38 · Wedding 28 · Retro 20 · Folk 21 · Devotional 17 |
| Punjabi | 53 | Dance 33 · Party 31 · Romantic 24 · Chill 19 · Rap 13 · Wedding 15 · Bhangra 17 · Sad 12 |
| Tamil | 50 | Dance 44 · Party 35 · Romantic 20 · Chill 19 · Rap 18 · Wedding 30 · Retro 18 · Gaana 23 |
| Telugu | 53 | Dance 33 · Party 27 · Romantic 25 · Chill 21 · Rap 12 · Wedding 21 · Retro 9 · Mass 21 |

Tamil is deliberately Anirudh-heavy: 33 of 50 tracks feature Anirudh Ravichander and 8 feature Sai Abhyankkar, per the room's request. Telugu Retro (9) is the one genre just under the 10-song floor.

Each track carries genres, energy (1–5), hook start/end seconds and year. Hook timestamps are proposed estimates — HELP TUNE exists to correct them.

## Deliberate difference: no sign-in wall

Hosted party apps gate saved sets behind an account. NEON DECK keeps everything — saved sets, song requests, tuned hooks — in the browser's `localStorage` on the user's own device. Nothing leaves the device; the trade-off is sets don't sync across devices.

## Run it

Open `index.html` in any browser, or use the GitHub Pages link above on mobile Safari/Chrome. Add to home screen for a full-screen party remote.
