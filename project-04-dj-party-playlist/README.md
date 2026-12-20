# Project 4 , NEON DECK: The Aux, Handled

A party-DJ website in the spirit of [naux.party](https://www.naux.party/): tell it the room and it builds the set, then DJs it hook-to-hook with no dead air. Black/acid-lime brutalist UI, single self-contained `index.html`, vanilla JS, songs streamed through official YouTube embeds (YouTube IFrame API) , no audio files are bundled, so playback stays legal.

**Live:** https://neon-deck-sandy.vercel.app

## How it works

1. **Hero** , rotating language word (Hindi → Punjabi → Haryanvi → Bengali → Tamil → Telugu) with a START A PARTY call to action, plus a "Surprise me" shortcut.
2. **3-step party wizard** , then the set builds itself (50 songs, sequenced like a DJ set, see below)
   - Languages, with live song counts , Hindi, Punjabi, Haryanvi, Bengali, Tamil, Telugu
   - Per-language genre chips with live counts (Dance, Party, Romantic, Chill, Rap, Wedding, Retro, Driving , gangster/car songs from Aujla, Shubh, AP Dhillon and co. , plus each language's own flavour: Item, Folk, Devotional, Bhangra, Sad, Gaana, Mass)
   - Favourite artists with search, show-all and skip , picks weight the set
3. **Generated set list** , DJ-wave sequencing (below), drag-to-reorder (plus ↑/↓ on mobile), remove, per-song energy bars and hook timestamps, and a request-a-song form (catalog matches join the set instantly; others are saved as requests).
4. **Full-screen two-deck player** , the playing video is visible large, cover-filling its panel edge-to-edge (16:9 cover-crop, no empty sides, responsive on mobile), with title/artist overlaid on a gradient shade; the cued next track's artwork cover-fills the side panel. Two YouTube players alternate as Deck A / Deck B. Each song starts at its hook; at hook-end the next deck crossfades in (volume fade + visual swap) while the following song is cued on the idle deck. SKIP, PLAY FULL SONG, pause overlay + spacebar, a waveform scrubber with the hook segment highlighted, a CHANGE modal (current song carries over, the rest is re-picked with new languages/genres/artists), and a two-tap END PARTY confirm.
5. **Ambient glow** , while a song plays, the room light reflects the video: dominant colours are sampled from the track's YouTube thumbnail (canvas, with an energy-based palette fallback), painted as a blurred saturated backdrop plus pulsing radial glows behind the decks. Colours crossfade on every track change, pulse faster/brighter with higher-energy tracks, and dim when paused. The current track's artwork sits in the player bar with a matching glow.
6. **End-of-set recap** , hooks played / skipped / played-in-full stats, per-song outcomes, and a save-set flow.
7. **MY SETS** , saved parties with rename, play again and delete.
8. **HELP TUNE** , crowdsourced hook tuning: listen to the proposed hook (countdown unlocks the vote), vote YES, or NOT QUITE and drag the hook window to the real drop. Tuned hooks are used in your future sets.
9. **SONG LISTS** , the full catalog by language with genres, hooks and energy, each with a PLAY THESE SONGS button (top-energy 50 become the set, sequenced the same way).

## How the shuffle works

Selection and sequencing are separate steps. Selection scores every song in the chosen languages: energy near the party sweet spot, a bonus for picked styles, a bigger bonus for favourite artists, a penalty for styles the room did not pick, plus a little randomness. The top 50 win, with a soft cap of about 6 songs per artist so one favourite cannot flood the set.

Sequencing then arranges those 50 like a DJ, not like a random list. True random clumps: the same artist back to back, three slow songs in a row. Spotify replaced pure random shuffle with artist spreading for exactly this reason, and NEON DECK does the same, with jitter so it never feels mechanical. On top of that:

- **Artist spacing:** the same lead artist is kept at least 3 songs apart where possible, and shared featured artists are spread too.
- **Language balance:** when the room picks more than one language, songs interleave near each language's share instead of clumping.
- **Energy waves:** warm-up, build, a breather, build higher, the biggest anthem saved for the peak around song 38 of 50, then a strong close. Breathers get longer singalong hooks; the peak wants a short, sharp drop, the way Reels hooks land in the first seconds.
- **Style transitions:** compatible styles flow into each other; hard clashes like Devotional or Sad straight into Item or Driving are blocked, and big energy jumps are penalised.
- **Controlled randomness:** a small random nudge at every slot, so the same picks never produce the exact same order twice.

Re-pick, Surprise me, Change vibe and Song Lists play all use the same sequencer.

## Catalog (1000 tracks)

321 tracks added Dec 2026: the top trending Instagram songs in India across Jul to Dec 2026 (Hindi Bollywood and indie, Punjabi, Haryanvi and Bhojpuri, Tamil, Telugu, Bengali and other regional viral audios), on top of the earlier catalog. Bhojpuri, Marathi, Gujarati and Rajasthani viral tracks are tagged Hindi in the picker. Instagram does not publish an official reel chart, so picks are based on trending audio trackers, editorial viral lists and chart coverage from that window, with older songs included only where they were trending or revived in Jul to Dec 2026. YouTube IDs were verified against search results for the official videos before inclusion.

| Language | Songs | Genres (songs per genre) |
|----------|-------|--------------------------|
| Hindi | 381 | Romantic 155 · Chill 150 · Rap 127 · Dance 120 · Party 111 · Driving 88 · Sad 61 · Wedding 35 · Retro 28 · Item 26 · Folk 26 · Mass 14 · Devotional 8 · Bhangra 2 |
| Punjabi | 279 | Driving 142 · Rap 115 · Party 107 · Romantic 97 · Chill 88 · Dance 81 · Bhangra 33 · Wedding 25 · Sad 25 · Mass 11 · Folk 10 · Retro 1 |
| Haryanvi | 108 | Party 75 · Dance 64 · Driving 50 · Folk 35 · Rap 26 · Romantic 22 · Wedding 16 · Chill 11 · Mass 7 · Sad 4 |
| Bengali | 79 | Chill 48 · Romantic 41 · Dance 32 · Wedding 32 · Folk 29 · Party 27 · Retro 22 · Devotional 17 · Sad 4 · Mass 2 · Item 1 · Driving 1 |
| Tamil | 75 | Dance 59 · Party 41 · Wedding 31 · Romantic 30 · Chill 26 · Gaana 24 · Rap 23 · Retro 18 · Mass 10 · Folk 1 |
| Telugu | 78 | Dance 49 · Party 32 · Romantic 30 · Mass 28 · Wedding 25 · Chill 24 · Folk 17 · Rap 12 · Retro 9 · Devotional 3 · Sad 2 · Item 1 |

Tamil is deliberately Anirudh-heavy: 43 of 75 tracks feature Anirudh Ravichander and 14 feature Sai Abhyankkar, per the room's request. Telugu Retro (9) is the one genre just under the 10-song floor.

Each track carries genres, energy (1 to 5), hook start/end seconds and year. Hook timestamps are proposed estimates , HELP TUNE exists to correct them.

## Deliberate difference: no sign-in wall

Hosted party apps gate saved sets behind an account. NEON DECK keeps everything , saved sets, song requests, tuned hooks , in the browser's `localStorage` on the user's own device. Nothing leaves the device; the trade-off is sets don't sync across devices.

## Run it

Open `index.html` in any browser, or use the live link above on mobile Safari/Chrome. Add to home screen for a full-screen party remote.
