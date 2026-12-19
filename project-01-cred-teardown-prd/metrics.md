# Metrics — CRED Rewards Transparency

## Metric tree

**North star (for this feature):** members who pay their bill in CRED *and* understand what they earned — operationalised as 3-cycle bill-payment retention among members exposed to the rewards statement.

- **Activation:** % of new members viewing rewards statement in first cycle; % who can correctly state coin floor value (survey).
- **Engagement:** statement open rate; redemption rate (members redeeming / members with balance); share of redemptions via floor vs partner offers.
- **Retention:** bill-payment retention at cycles 1→2→3; MTU churn proxy (no bill paid in 45 days).
- **Monetisation:** rewards cost per MTU; cross-sell conversion among redeemers vs non-redeemers (lending/insurance/wealth).
- **Trust:** support tickets tagged "coins/rewards value" per 10k MTU; NPS detractor verbatims mentioning rewards.

## Guardrails

- Rewards cost per MTU must not exceed the pre-agreed cap (finance-set) in any month.
- Partner-offer redemption volume must not fall more than X% (partner-relationship guardrail; X set with partnerships team).
- No increase in payment failure rate or time-to-pay.

## Experiment design

- **Unit:** member-level randomisation, stratified by coin balance band and tenure.
- **Arms:** control (current rewards UI) vs statement-only vs statement + floor redemption.
- **Duration:** minimum two full bill cycles (bill behaviour is monthly; shorter tests measure novelty, not habit).
- **Primary read:** 3-cycle retention difference; secondary: redemption rate, cost/MTU, trust tickets.
- **Decision rule:** ship if retention is neutral-or-better at 95% confidence *and* cost/MTU within cap. If retention rises but cost breaches cap, retest with a lower floor rate rather than killing transparency.

## SQL sketch (illustrative schema)

```sql
-- 3-cycle bill-payment retention by experiment arm
WITH payments AS (
  SELECT member_id, DATE_TRUNC('month', paid_at) AS cycle
  FROM bill_payments
  WHERE status = 'success'
),
cohort AS (
  SELECT member_id, arm, MIN(cycle) AS first_cycle
  FROM experiment_assignments
  GROUP BY member_id, arm
)
SELECT c.arm,
       COUNT(DISTINCT c.member_id) AS members,
       COUNT(DISTINCT CASE WHEN p.cycle = c.first_cycle + INTERVAL '2 months'
                           THEN c.member_id END) * 1.0
         / COUNT(DISTINCT c.member_id) AS retention_cycle_3
FROM cohort c
LEFT JOIN payments p ON p.member_id = c.member_id
GROUP BY c.arm;
```
