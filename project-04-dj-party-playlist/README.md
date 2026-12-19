# Project 4 — NEON DECK: The Aux, Handled

A party-DJ website in the spirit of [naux.party](https://www.naux.party/): tell it the room and it builds the set, then DJs it hook-to-hook with no dead air. Black/acid-lime brutalist UI, single self-contained `index.html`, vanilla JS, songs streamed through official YouTube embeds (YouTube IFrame API) — no audio files are bundled, so playback stays legal.

**Live:** https://somoydip.github.io/apm-portfolio/project-04-dj-party-playlist/index.html

## How it works

1. **Hero** — rotating language word (Hindi → Bengali → Punjabi → Tamil → Telugu → Shaadi → Christmas) with a START A PARTY call to action, plus a "Surprise me" shortcut.
2. **5-step party wizard**
   - Languages, with live song counts (Kannada and Malayalam shown as *coming soon*)
   - Per-language styles (Bollywood Party, Kuthu, Folk EDM, Punjabi Pop…)
   - Favourite artists with search, show-all and skip — picks weight the set
   - Vibe (Full Party / House Party / Chill / Romantic / Wedding Floor) — one tap auto-advances
   - Party size (Intimate / House Party / Big Night) — one tap builds the set
3. **Presets that re-skin the whole site**
   - 🎄 **Christmas** — green/red theme with falling snow, high-energy Hindi + Punjabi defaults
   - 💃 **Shaadi Mode** — pink theme with a function picker (Haldi / Sangeet / Baraat / Reception), each mapping to its own vibe
4. **Generated set list** — energy-arc ordering, drag-to-reorder (plus ↑/↓ on mobile), remove, per-song energy bars and hook timestamps, and a request-a-song form (catalog matches join the set instantly; others are saved as requests).
5. **Full-screen two-deck player** — two YouTube players alternate as Deck A / Deck B. Each song starts at its hook; at hook-end the next deck crossfades in (volume fade + visual swap) while the following song is cued on the idle deck. SKIP, PLAY FULL SONG, pause overlay + spacebar, a waveform scrubber with the hook segment highlighted, a CHANGE modal (current song carries over, the rest is re-picked with new languages/vibe), and a two-tap END PARTY confirm.
6. **End-of-set recap** — hooks played / skipped / played-in-full stats, per-song outcomes, and a save-set flow.
7. **MY SETS** — saved parties with rename, play again and delete.
8. **HELP TUNE** — crowdsourced hook tuning: listen to the proposed hook (countdown unlocks the vote), vote YES, or NOT QUITE and drag the hook window to the real drop. Tuned hooks are used in your future sets.
9. **SONG LISTS** — the full catalog by language with hooks and energy, each with a PLAY THESE SONGS button.

## Catalog (15 tracks)

- **Hindi:** Kala Chashma (Badshah, Neha Kakkar), Kesariya (Arijit Singh), Tum Hi Ho (Arijit Singh)
- **Bengali:** Tumpa (Roddur Roy), Dhak Baja Kashor Baja (Shreya Ghoshal), Bojhena Shey Bojhena (Arijit Singh)
- **Punjabi:** Born To Shine (Diljit Dosanjh), Brown Munde (AP Dhillon), G.O.A.T. (Diljit Dosanjh)
- **Tamil:** Vaathi Coming (Anirudh, Vijay), Rowdy Baby (Dhanush, Dhee), Aaluma Doluma (Anirudh, Badshah)
- **Telugu:** Naatu Naatu (MM Keeravaani), Butta Bomma (Armaan Malik), Srivalli (Sid Sriram)

Each track carries style, energy (1–5), hook start/end seconds and year.

## Deliberate difference: no sign-in wall

Hosted party apps gate saved sets behind an account. NEON DECK keeps everything — saved sets, song requests, tuned hooks — in the browser's `localStorage` on the user's own device. Nothing leaves the device; the trade-off is sets don't sync across devices.

## Run it

Open `index.html` in any browser, or use the GitHub Pages link above on mobile Safari/Chrome. Add to home screen for a full-screen party remote.
