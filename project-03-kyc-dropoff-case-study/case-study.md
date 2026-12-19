# Case Study — Reducing KYC Drop-Off in Indian Fintech Onboarding

*Funnel analysis · user research (public sources) · RICE prioritisation · Dec 2026*

> **Scope and honesty note:** Independent learning case study. Company examples (Groww, Zerodha, PhonePe, Paytm, CRED) are public context only — no internal company or employer data is used anywhere. Published benchmarks are cited as published; the funnel model and RICE inputs are illustrative and labelled.

## 1. Problem

In Indian fintech, KYC is a regulatory gate between acquisition spend and the first active user. It is also the biggest leak:

- Signicat's *Battle to Onboard* research: 68% of consumers have abandoned a financial-services application mid-onboarding.
- Indian trading-app benchmarks (public estimates, directional): signup-to-KYC completion roughly 60–70% for leading apps such as Groww/Zerodha/Angel One, with a further 20–30% of KYC-completed users never taking a first action (first trade/investment).
- India had ~244 million demat accounts (CDSL/NSDL, Oct 2026) — every point of KYC completion at that scale is a large absolute number of activated users.
- For wallets, the cost is explicit: an RBI minimum-KYC prepaid wallet (PhonePe/Paytm) is capped at ₹10,000 outstanding; full KYC raises it to ₹2,00,000 and unlocks transfers. Drop-off doesn't just lose a user, it caps the product they can use.

Every point of KYC completion is worth more than a point of install growth, because acquisition cost is already spent.

## 2. How KYC actually works in India (the routes a PM must design around)

| Route | How it works | Product implication |
|-------|--------------|---------------------|
| Aadhaar OTP eKYC | OTP to the Aadhaar-linked mobile; UIDAI returns signed demographic data + photo | Fastest route, but fails if the user changed numbers; non-face-to-face OTP eKYC gives only limited status (balance/credit caps) until full CDD within a year under RBI KYC Directions |
| DigiLocker | User consents and shares issuer-signed e-documents (Aadhaar, PAN, driving licence) from their locker | Pre-fill without typing or photographing; treated as equivalent e-documents |
| CKYC (Central KYC) | Fetch an existing KYC record from the Central KYC Records Registry (CERSAI) with consent, via KYC identifier | "Verify once, reuse" — don't re-ask users another regulated entity already verified |
| KRA (securities) | SEBI KYC Registration Agencies (CVL, NDML, CAMS, KFin, BSE) store the demat/mutual-fund KYC record; intermediaries fetch it by PAN | Groww/Zerodha onboarding is fast when a validated KRA record exists, and fails late when it is "on hold" |
| V-CIP / video KYC | Live video interaction with a trained official, liveness + face match + document checks | Strongest remote route; full-KYC status, but needs bandwidth, a quiet well-lit space, and agent capacity |
| PAN verification | PAN checked against Income Tax/NSDL records; name returned must match | The single most common silent failure: name mismatch |
| Bank verification (penny drop) | ₹1 credit to the bank account; returned account-holder name matched to PAN | Catches wrong IFSC/account and name mismatches — late in the funnel |

Regulators: **RBI** (banks, NBFCs, wallets/PPIs — KYC Directions, replacing the 2016 Master Direction in Nov 2025), **SEBI** (brokers, mutual funds, KRAs), under the PMLA. A PM cannot "growth-hack" around these; the design space is sequencing, pre-fill, error recovery and communication.

## 3. Funnel definition

Measure activation as **signup → first real action**, not signup → account created.

| Stage | Definition | India-specific friction |
|-------|-----------|------------------------|
| 1. Mobile OTP signup | Mobile number + OTP | OTP delay, SIM in another phone, dual-SIM confusion |
| 2. PAN entry | PAN number, verified against issuer records | Name on PAN has initials ("R. Sharma") vs full name user types; transliteration differences (e.g. Bengali/Tamil names spelled multiple ways in English) |
| 3. Aadhaar / DigiLocker | Aadhaar OTP eKYC or DigiLocker document share | OTP goes to Aadhaar-linked number the user no longer uses (old SIM, parent's number); user doesn't know which number is linked until they fail |
| 4. Selfie / liveness / IPV | Face match against Aadhaar photo; SEBI IPV video for demat | Low-end Android cameras, poor light in PG/hostel rooms, glasses/glare, patchy connectivity for video upload |
| 5. Bank verification | Account number + IFSC, penny drop name match | Joint accounts, name order differences, dormant accounts, wrong IFSC after bank mergers |
| 6. Approval | Automated checks, KRA/CKYC status, manual review if flagged | Silent waiting, "KYC on hold" at KRA with no in-app explanation, no SLA |
| 7. First action | Fund / transact / invest / trade | No reason to act today; UPI funding friction |

**Illustrative model (labelled, not measured):** 10,000 signups → 6,500 complete KYC (65%) → 4,900 first action (75% of KYC-completed). A 5-point KYC completion gain (65%→70%) adds ~375 activated users per 10,000 signups at zero extra acquisition cost.

## 4. User research synthesis (public reviews + published research)

Recurring friction themes from public app reviews and onboarding research:

1. **"OTP never came"** — Aadhaar OTP goes to an old or parent's number; users don't know which number is linked until they fail, and fixing it means a UIDAI centre visit.
2. **Name mismatch as a dead end** — initials vs full name on PAN, surname-first vs first-name-first, transliteration variants, married vs maiden name: each ends the journey instead of routing to a fix.
3. **Document rejection without a reason** — "upload failed" with no guidance on glare, cropping or format; retry loops on low-end cameras.
4. **Silent approval waiting** — manual review or KRA "on hold" with no status, ETA or notification; users assume rejection and uninstall.
5. **Front-loaded effort** — full KYC demanded before the user has seen any product value; motivation is lowest exactly when effort is highest. (Wallets solve this partially: minimum-KYC first, full-KYC when the user hits the ₹10,000 cap.)
6. **Language and connectivity** — English-only instructions for a tier-2/3 user base; video KYC and document uploads failing on patchy 4G; flows that restart from zero after a network drop.

## 5. Solutions

1. **Value before KYC (progressive activation):** let users explore a limited, compliant preview (watchlists, calculators, sample portfolio; minimum-KYC wallet) before full verification; ask for KYC at the moment of intent — e.g. when a PhonePe user approaches the ₹10,000 cap, or a Groww user taps "invest".
2. **Pre-fill, don't re-ask:** DigiLocker/Aadhaar eKYC pre-fill for name, DOB, address; CKYC/KRA fetch by PAN before asking for documents; inline validation at the field, not at submission.
3. **Name-match tolerance with transparency:** fuzzy matching for initials/transliteration/name-order, showing the user exactly what PAN/Aadhaar/bank records say and letting them confirm "this is me" — within compliance-approved thresholds, routing true mismatches to manual review instead of rejection.
4. **Guided document capture:** format guidance *before* the upload screen, edge detection, glare/blur checks on-device (works offline, kind to low-end Android), camera + file-upload toggle, compressed resumable uploads for patchy connectivity.
5. **Recoverable failures + save/resume:** every failure state names the cause and the fix ("Name on PAN is 'R. Sharma', you entered 'Rahul Sharma' — use the PAN name or continue to manual review"), progress saved across sessions/devices, deep-link back to the exact failed step from WhatsApp/SMS.
6. **Approval transparency:** live status tracker (including KRA/CKYC status in plain language), expected time, proactive WhatsApp/SMS/push on state change, human escalation after SLA breach.
7. **OTP resilience:** show masked destination number ("OTP sent to ••••3210 — is this your Aadhaar-linked number?"), resend with timer, voice-OTP fallback, early warning if the signup number differs from the Aadhaar-linked number.
8. **Vernacular guidance:** Hindi and major regional-language instructions, short videos and illustrations for selfie/IPV steps, designed for first-time smartphone users.

## 6. RICE prioritisation

Reach = users affected per quarter (illustrative, per 100k signups); Impact 0.25–3; Confidence %; Effort in person-weeks.

| Solution | Reach | Impact | Confidence | Effort | RICE | Priority |
|----------|-------|--------|-----------|--------|------|----------|
| Recoverable failure states + save/resume | 35k | 2 | 80% | 4 | 14,000 | **1** |
| Approval status tracker + notifications | 20k | 2 | 90% | 2 | 18,000 | **1 (quick win)** |
| OTP resilience (masked number, fallbacks) | 25k | 1 | 90% | 2 | 11,250 | **1 (quick win)** |
| Guided document capture (on-device checks) | 30k | 2 | 70% | 6 | 7,000 | 2 |
| DigiLocker/CKYC/KRA pre-fill | 60k | 1 | 80% | 8 | 6,000 | 2 |
| Name-match tolerance + transparency | 25k | 2 | 60% | 6 | 5,000 | 2 |
| Vernacular guidance | 40k | 1 | 70% | 6 | 4,667 | 3 |
| Value-before-KYC preview | 100k | 2 | 50% | 12 | 8,333 | 3 (strategic) |

Sequencing logic: ship the two quick wins and recoverable failures first (they rescue users already motivated), then capture/pre-fill/name-matching (reduce failure creation), then the strategic preview (raises motivation before the gate).

## 7. Metrics and experiment plan

- **North star:** signup → first-action conversion.
- **Funnel metrics:** stage-by-stage conversion, first-attempt KYC pass rate vs eventual pass rate, median time-to-complete, failure-reason distribution (name mismatch vs OTP vs document quality vs bank), split by language, device tier and city tier.
- **Guardrails:** fraud/impersonation rate, manual-review overturn rate, name-match false-accept rate, RBI/SEBI compliance audit findings — conversion gains must never come from weaker verification.
- **Experiments:** A/B test failure-state copy, masked-OTP screen and status tracker first (fast, low risk); measure KYC completion and 7-day first-action rate; minimum two-week runtime to cover weekday/weekend mix; pre-register guardrail thresholds with compliance before launch.

## 8. Interview explanation

### 60-second script

"I did a case study on KYC drop-off in Indian fintech, using Groww/Zerodha demat onboarding and PhonePe/Paytm wallet KYC as the public examples. The insight is that the funnel doesn't leak at signup, it leaks at verification — and the leaks are India-specific: Aadhaar OTP going to a number the user no longer has, PAN-vs-Aadhaar name mismatch from initials and transliteration, selfie checks failing on low-end phones, and silent waiting when a KRA record is on hold. Public benchmarks put signup-to-KYC completion around 60–70%, so a five-point gain is worth more than a lot of install growth because acquisition cost is already spent. I mapped the funnel stage by stage — mobile OTP, PAN, Aadhaar/DigiLocker, selfie/IPV, penny-drop bank verification, approval — then prioritised eight solutions with RICE. The top three are recoverable failure states with save-and-resume, an approval status tracker, and OTP resilience — all quick wins that rescue motivated users. The guardrail throughout: no conversion gain from weaker verification; RBI and SEBI compliance is a constraint, not a trade-off. This connects directly to my current role at BeFiSc, which works in the KYC/verification domain for NBFCs and fintechs — I see from the B2B side how much of onboarding failure is error-state design, not regulation. To be clear, the case study uses only public sources, not any company's internal data."

### Likely questions, with answers

- **"Is this based on BeFiSc's internal data?"** No. It's built from public sources — RBI/SEBI rules, published benchmarks, public app-review themes. My BeFiSc role gives me domain familiarity with KYC/verification for NBFCs and fintechs, which is why I chose the topic, but I haven't used or claimed any internal numbers.
- **"Why not just remove KYC steps?"** Because they're legally mandated — PMLA, RBI KYC Directions, SEBI/KRA rules. The product space is sequencing (value before KYC, minimum-KYC tiers), pre-fill (DigiLocker/CKYC/KRA), error recovery and communication. Anyone proposing to skip KYC in an interview is proposing to lose the licence.
- **"What's the difference between CKYC and KRA?"** CKYC is the central registry (CERSAI) across regulated entities — banks, NBFCs, insurers; KRA is the securities-market equivalent (CVL, NDML, CAMS, KFin, BSE) for demat/mutual funds. Both exist so users verify once and reuse; a good flow fetches before it asks.
- **"How would you measure success?"** North star signup→first-action, stage conversion, first-attempt vs eventual pass rate, failure-reason mix — with fraud, false-accept and compliance guardrails pre-agreed. If completion rises because verification got weaker, that's a failure, not a win.
- **"Which solution first, and why?"** Status tracker + OTP resilience (highest RICE, lowest effort, zero compliance risk), then recoverable failures. They rescue users who already tried — the cheapest activated users available.
- **"What about users without Aadhaar-linked mobile access?"** Design the fallback explicitly: DigiLocker, offline Aadhaar XML/QR, other OVDs (passport, voter ID, driving licence), V-CIP, and assisted flows — and tell users upfront which number the OTP will go to, before they invest effort.

## 9. What I learned

The KYC funnel does not collapse at one step; it bleeds at every step, and the cheapest users to save are the ones who already tried and failed. In India the bleeding is specific — Aadhaar-linked mobiles, name formats across PAN/Aadhaar/bank, low-end devices, language — so generic "reduce friction" advice fails. Product work here is mostly error-state design, status communication and sequencing — unglamorous, and worth more than acquisition spend.

## Sources

- Signicat, *Battle to Onboard* (abandonment research), via secondary reporting.
- RBI KYC Directions (Nov 2025, replacing the 2016 Master Direction) and RBI PPI/wallet limits (minimum-KYC ₹10,000; full-KYC ₹2,00,000), via public summaries: https://www.befisc.com/fintechsherlock/fintechsherlock-online-kyc/ · https://yetlix.com/guides/digital-kyc-india
- SEBI/KRA demat onboarding (PAN, Aadhaar eKYC, IPV, e-sign; five KRAs; ~244M demat accounts Oct 2026; signup-to-KYC ~60–70% public estimates): https://productgrowth.in/insights/fintech/trading-app-onboarding/ · https://onetradejournal.com/glossary/kyc · https://knowyourbrokerage.in/learn/how-to-open-demat-account-online
- Public app-review themes for Indian fintech onboarding (qualitative synthesis; no individual reviews quoted).

*Independent learning case study. Benchmarks are as published by their sources; the funnel model and RICE inputs are illustrative and labelled as such.*
