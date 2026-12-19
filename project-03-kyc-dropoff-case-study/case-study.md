# Case Study — Reducing KYC Drop-Off in a Fintech Onboarding Flow

*Funnel analysis · user research (public sources) · RICE prioritisation · Dec 2026*

## 1. Problem

In Indian fintech, KYC is a regulatory gate between acquisition spend and the first active user. Published research consistently shows it is also the biggest leak:

- Signicat's *Battle to Onboard* research: 68% of consumers have abandoned a financial-services application mid-onboarding.
- Indian trading-app benchmarks: signup-to-KYC completion roughly 60–70% for leading apps, with a further 20–30% of KYC-completed users never taking a first action.
- Directional Indian fintech estimates put overall onboarding drop-off at 50–68%; a single verification step taking over ~15 seconds measurably spikes abandonment.

Every point of KYC completion is worth more than a point of install growth, because acquisition cost is already spent.

## 2. Funnel definition

Measure activation as **signup → first real action**, not signup → account created.

| Stage | Definition | Typical friction |
|-------|-----------|------------------|
| 1. Signup | Mobile number + OTP | OTP delay, SIM mismatch |
| 2. Profile | PAN, personal details | Long forms, name-format mismatch with PAN records |
| 3. Document upload | Aadhaar/PAN capture or DigiLocker | Blurry images, format/size rejection, camera quality |
| 4. OTP verification | Aadhaar e-KYC OTP | OTP sent to Aadhaar-linked number user no longer uses; gateway latency |
| 5. Selfie / liveness / VKYC | Face match or video call | Agent wait, bandwidth, retakes |
| 6. Approval | Automated or manual review | Silent waiting, opaque rejection, no SLA |
| 7. First action | Fund / transact / invest | No reason to act today |

**Illustrative model (labelled, not measured):** 10,000 signups → 6,500 complete KYC (65%) → 4,900 first action (75% of KYC-completed). A 5-point KYC completion gain (65%→70%) adds ~375 activated users per 10,000 signups at zero extra acquisition cost.

## 3. User research synthesis (public reviews + published research)

Recurring friction themes from public app reviews and onboarding research:

1. **"OTP never came"** — Aadhaar OTP goes to an old/parent's number; users don't know which number is linked until they fail.
2. **Document rejection without a reason** — "upload failed" with no guidance on glare, cropping or format; retry loops.
3. **Dead-end failures** — name mismatch (initials vs full name on PAN), penny-drop name mismatch, face-match failure: each ends the journey instead of routing to a fix.
4. **Silent approval waiting** — manual review with no status, ETA or notification; users assume rejection and uninstall.
5. **Front-loaded effort** — full KYC demanded before the user has seen any product value; motivation is lowest exactly when effort is highest.
6. **Form fatigue** — 10+ questions before value; published polls show majority abandonment at that length.

## 4. Solutions

1. **Value before KYC (progressive activation):** let users explore a limited, compliant preview (watchlists, calculators, sample portfolio) before verification; ask for KYC at the moment of intent.
2. **Pre-fill, don't re-ask:** DigiLocker/Aadhaar e-KYC pre-fill for name, DOB, address; PAN fetch for name verification; inline validation at the field, not at submission.
3. **Guided document capture:** format guidance *before* the upload screen, edge detection, glare/blur checks on-device, camera + file-upload toggle.
4. **Recoverable failures:** every failure state names the cause and the fix ("Name on PAN is 'R. Sharma', you entered 'Rahul Sharma' — use the PAN name or continue to manual review"), with save-and-resume across sessions/devices.
5. **Approval transparency:** live status tracker, expected time, proactive WhatsApp/SMS/push on state change, and a human escalation path after SLA breach.
6. **OTP resilience:** show masked destination number, resend with timer, fallback channels, and early warning if the signup number differs from the Aadhaar-linked number.

## 5. RICE prioritisation

Reach = users affected per quarter (illustrative, per 100k signups); Impact 0.25–3; Confidence %; Effort in person-weeks.

| Solution | Reach | Impact | Confidence | Effort | RICE | Priority |
|----------|-------|--------|-----------|--------|------|----------|
| Recoverable failure states + save/resume | 35k | 2 | 80% | 4 | 14,000 | **1** |
| Approval status tracker + notifications | 20k | 2 | 90% | 2 | 18,000 | **1 (quick win)** |
| Guided document capture | 30k | 2 | 70% | 6 | 7,000 | 2 |
| DigiLocker pre-fill | 60k | 1 | 80% | 8 | 6,000 | 2 |
| OTP resilience (masked number, fallbacks) | 25k | 1 | 90% | 2 | 11,250 | **1 (quick win)** |
| Value-before-KYC preview | 100k | 2 | 50% | 12 | 8,333 | 3 (strategic) |

Sequencing logic: ship the two quick wins and recoverable failures first (they rescue users already motivated), then capture/pre-fill (reduce failure creation), then the strategic preview (raises motivation before the gate).

## 6. Metrics and experiment plan

- **North star:** signup → first-action conversion.
- **Funnel metrics:** stage-by-stage conversion, first-attempt KYC pass rate vs eventual pass rate, median time-to-complete, failure-reason distribution.
- **Guardrails:** fraud/impersonation rate, manual-review overturn rate, compliance audit findings — conversion gains must never come from weaker verification.
- **Experiments:** A/B test failure-state copy and status tracker first (fast, low risk); measure KYC completion and 7-day first-action rate; minimum two-week runtime to cover weekday/weekend mix.

## 7. What I learned

The KYC funnel does not collapse at one step; it bleeds at every step, and the cheapest users to save are the ones who already tried and failed. Product work here is mostly error-state design, status communication and sequencing — unglamorous, and worth more than acquisition spend.

## Sources

- Signicat, *Battle to Onboard* (abandonment research), via secondary reporting.
- Published Indian fintech onboarding analyses and benchmarks (trading-app KYC completion, Aadhaar OTP friction, latency effects), 2026.
- Public app-review themes for Indian fintech onboarding (qualitative synthesis; no individual reviews quoted).
- RBI KYC Directions / Digital Lending Directions context for compliance guardrails.

*Independent learning case study. Benchmarks are as published by their sources; the funnel model and RICE inputs are illustrative and labelled as such.*
