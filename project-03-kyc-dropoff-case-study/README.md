# Project 3 — Reducing KYC Drop-Off in Indian Fintech Onboarding

**Case study:** funnel analysis, user research from public sources, and RICE-prioritised solutions, grounded in how KYC actually works in India.

## Indian company examples used

- **Groww and Zerodha** (SEBI-regulated discount brokers): demat/trading account opening requires full KYC — PAN, Aadhaar e-KYC with OTP, bank proof, in-person verification (IPV) selfie/video, Aadhaar e-sign — with the verified record stored with a KYC Registration Agency (KRA: CVL, NDML, CAMS, KFin, BSE) so it can be reused across intermediaries. India had ~244 million demat accounts in Oct 2026, so this funnel runs at serious scale.
- **PhonePe and Paytm** (RBI-regulated prepaid payment instruments/wallets): minimum-KYC wallets are capped at ₹10,000 outstanding; full KYC (Aadhaar + PAN, video verification) raises the cap to ₹2,00,000 and unlocks transfers. KYC completion literally unlocks product value — the clearest possible example of why drop-off costs money.
- **CRED** (see Project 1): uses credit-bureau/PAN-linked identity as its entry gate, a different flavour of the same verification funnel.

> **Method note:** This is an independent case study built from published research, public regulatory material and public app-review themes. It uses **no internal data from Groww, Zerodha, PhonePe, Paytm, CRED or any employer**. Benchmarks are cited and labelled; the funnel model and RICE inputs are illustrative and clearly marked as such. No user data was collected.

## Contents

- [case-study.md](case-study.md) — full case study: Indian KYC routes (Aadhaar OTP eKYC, DigiLocker, CKYC, V-CIP/video KYC, KRA), funnel stages, India-specific friction (name mismatch, transliteration, Aadhaar-linked mobile, low-end Android, connectivity, language), solutions, RICE, metrics, experiment plan, and an interview-explanation section with a 60-second script.

## One-line summary

Indian fintech funnels rarely leak at signup — they leak at KYC. The three biggest leaks are document/OTP friction specific to India (Aadhaar-linked number, PAN-vs-Aadhaar name mismatch), verification failures handled as dead ends, and silent waiting on approval. Fix order: show value before KYC, pre-fill from DigiLocker/Aadhaar/CKYC, make every failure recoverable, and never weaken RBI/SEBI compliance to buy conversion.
