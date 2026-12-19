# Project 2 — Campaign Performance & Inventory Dashboard (SQL + Power BI)

Interactive dashboard analysing campaign performance, click-through rates and inventory trends, built on SQL-queried data, with defined business KPIs to support data-driven decisions.

> **Data note:** the dataset in `data/` is synthetic (generated for this portfolio project, 26 weeks × 20 campaigns, 12 products) so the full pipeline — SQL, KPI definitions, dashboard — can be inspected and reproduced. It is not client or employer data.

## KPIs defined

| KPI | Definition | Why it matters |
|-----|-----------|----------------|
| CTR | clicks ÷ impressions | Creative/audience relevance |
| Campaign conversion rate | conversions ÷ clicks | Landing page + intent match |
| CPC / CPA | spend ÷ clicks / conversions | Acquisition efficiency |
| ROAS | revenue ÷ spend | Budget allocation decisions |
| Inventory turnover | units sold ÷ average stock | Capital efficiency, stock-out risk |

## Contents

- `data/campaign_daily.csv` — 520 rows: week, campaign, channel, impressions, clicks, conversions, spend, revenue
- `data/inventory_weekly.csv` — 312 rows: week, product, category, opening/closing stock, units sold, turnover
- `data/channel_summary.json` — aggregated channel KPIs
- `sql/analysis.sql` — 7 analysis queries: channel KPIs, weekly trends, top/bottom campaigns, CTR-vs-conversion mismatch, inventory turnover, slow movers, week-over-week ROAS (window function)
- `power-bi-guide.md` — exact Power BI build steps: data model, DAX measures, visuals, slicers
- `dashboard/index.html` — a working web version of the dashboard (open in any browser)

## Headline findings (synthetic data)

- Search has the highest CTR (3.86%); Display the lowest (2.39%) but the highest conversion rate (7.01%) and ROAS (5.22) — a reminder that CTR alone misallocates budget.
- Channel ROAS ranges 4.73–5.22; the spread is small, so budget shifts should be tested, not assumed.
- The SQL flags two decision types: high-CTR/low-conversion campaigns (fix landing page or targeting) and slow-moving inventory (capital locked in stock).
