# PRD — "What are my coins actually worth?" (Rewards Transparency Layer)

**Author:** Somoydip Chakraborty · **Status:** Draft v1 · **Date:** Dec 2026

## 1. Problem

Members earn roughly one CRED coin per rupee of credit card bill paid, but coin redemption value is variable and opaque, and spin/scratch outcomes are typically a few rupees against jackpot-led marketing. Members accumulate large coin balances they cannot value. *(Assumption to validate: a meaningful share of members overestimate coin value at earn time and feel misled at redemption.)*

Why it matters: CRED's asset is trust with a premium, creditworthy audience. Opaque rewards convert that trust into short-term margin. As BBPS makes bill payment free everywhere and rivals offer predictable rewards (e.g. fixed-percentage chips), opacity becomes a churn reason.

## 2. Users

- **Primary:** active members paying at least one bill/month with a coin balance above 10,000.
- **Secondary:** new members in their first three bill cycles (expectation-setting moment).

## 3. Goals and non-goals

**Goals**
1. Every member can see, in rupees, what they earned, redeemed and hold.
2. A guaranteed, always-available redemption path at a published floor rate.
3. No increase in total rewards cost per transacting user beyond an agreed cap.

**Non-goals**
- Changing earn rates or spin prize pools in v1.
- Cash withdrawal of coins.
- Redesigning the store or partner campaigns.

## 4. Solution

### 4.1 Rewards statement
A monthly statement (in-app + optional email): bills paid, coins earned, spin outcomes, value redeemed in ₹, current balance with estimated ₹ range, and expiry (if any) stated plainly.

### 4.2 Floor redemption ("Kill the Bill, guaranteed")
Members can always redeem coins against their own card bill at a published floor rate (illustrative: 100 coins = ₹1, i.e. 1% of bill value back at earn parity of 1 coin/₹ — final rate set by finance against the cost cap). Partner offers may beat the floor; they may never be the only option.

### 4.3 Honest earn-time labelling
At payment confirmation, show expected value honestly: "You earned 10,000 coins (worth at least ₹100 off a future bill; more in partner offers)." Spin screens show the prize distribution summary ("most spins win ₹1–₹10") before the spin.

## 5. User stories

- As a member, I want to see my coin balance in rupees so I can decide whether to redeem now or save for an offer.
- As a member, I want a guaranteed way to use coins against my bill so my balance never feels worthless.
- As a new member, I want to know what coins are worth before I earn them so my expectations are set correctly.
- As CRED, I want redemption cost to be predictable so rewards stop being an open-ended liability.

## 6. Prioritisation (RICE, illustrative)

| Item | Reach | Impact | Confidence | Effort | Call |
|------|-------|--------|-----------|--------|------|
| Rewards statement | All MTU | Medium | High | Low | **Ship first** |
| Floor redemption | Coin holders | High | Medium | Medium | **Ship second** |
| Earn-time labelling | All payers | Medium | High | Low | Ship with statement |
| Spin distribution disclosure | All payers | Low–Med | Medium | Low | Ship if legal agrees |

## 7. Success metrics

See metrics.md. Headline: bill-payment retention at 3 cycles, rewards redemption rate, and rewards cost per MTU within cap; guardrail: support tickets tagged "coins value" and app-store rating mentions of rewards.

## 8. Risks and mitigations

- **Cost spike** if floor redemption is too generous → cap by rate-setting + monthly redemption ceiling per member, modelled before launch.
- **Partner offers look worse** next to a clear floor → partners must beat the floor to list; that is a feature, not a bug, for member trust.
- **Regulatory review** of coin liability/accounting → involve finance/legal at design stage.

## 9. Rollout

1. Statement to 10% of MTU, measure comprehension (survey) and support-ticket change.
2. Floor redemption to 10%, watch cost/MTU and redemption mix for one full bill cycle.
3. Full rollout only if retention is neutral-or-better and cost stays within cap.
