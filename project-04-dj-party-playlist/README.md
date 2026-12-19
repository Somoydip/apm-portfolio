# Project 4 — NEON DECK: DJ Party Playlist Website

A dark-mode, aesthetic DJ party website where the music actually plays — every track is generated live in the browser with the **Web Audio API**, so there are no audio files, no downloads and no copyrighted music.

## Features

- 8-track Indian party playlist (Bollywood house, bhangra EDM, desi bass, Carnatic fusion, garba fusion, Goa trance, Tollywood EDM, Sufi house), with raga-inspired scales and dhol-style extra drum hits, each with its own BPM, key, bassline and hook
- Live drum machine: kick, claps, hats, rolling bassline and synth hook, scheduled sample-accurately
- Spinning vinyl, real-time frequency visualiser, and a 16-step party light sequencer
- DJ controls: play/pause, next/prev, shuffle, volume, tempo (90–150 BPM), low-pass filter sweep, energy control, and a **Drop** button
- Dark neon UI: glassy panels, gradient artwork cards, fully responsive

## Run it

Open `index.html` in any modern browser, or serve the folder:

```bash
python3 -m http.server 8000
# then visit http://localhost:8000
```

Headphones recommended. 🎧

## Tech

Vanilla HTML/CSS/JavaScript, Web Audio API (oscillators, noise buffers, biquad filters, analyser node), Canvas visualiser. No frameworks, no build step.
