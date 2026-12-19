# Power BI Build Guide — Indian D2C Beauty Brand

> Data is synthetic and illustrative (modelled on an Indian D2C beauty brand
> such as Mamaearth/Honasa); it is not any company's internal data.

## 1. Load data
Get Data → Text/CSV → `data/campaign_daily.csv` and `data/inventory_weekly.csv`.
(Production version: Get Data → SQL Server, using the queries in `sql/analysis.sql` as views.)

## 2. Data model
- `campaign_daily` and `inventory_weekly` are fact tables.
- Add a `DimWeek` table (week 1–26) and relate both facts to it for shared time slicers.
- Add a **festive-calendar dimension** to `DimWeek`: flag Diwali, Flipkart Big
  Billion Days, Amazon Great Indian Festival, Rakhi, wedding season and
  monsoon weeks. Indian D2C demand is festive-led (peak sale volumes reported
  at 3–4× normal), so every trend chart needs a "festive vs normal" slicer —
  otherwise sale-week ROAS inflation looks like campaign skill.
- Add `DimChannel`, `DimRegion` (North/South/East/West), `DimCityTier`
  (Metro/Tier-2/Tier-3) and `DimProduct` for clean slicer panels.

## 3. DAX measures
```dax
CTR % = DIVIDE(SUM(campaign_daily[clicks]), SUM(campaign_daily[impressions]))
Conversion Rate % = DIVIDE(SUM(campaign_daily[conversions]), SUM(campaign_daily[clicks]))
CPC (INR) = DIVIDE(SUM(campaign_daily[spend_inr]), SUM(campaign_daily[clicks]))
CPA (INR) = DIVIDE(SUM(campaign_daily[spend_inr]), SUM(campaign_daily[conversions]))
ROAS = DIVIDE(SUM(campaign_daily[revenue_inr]), SUM(campaign_daily[spend_inr]))
Avg Turnover = AVERAGE(inventory_weekly[inventory_turnover])
Low Stock Weeks = CALCULATE(COUNTROWS(inventory_weekly), inventory_weekly[closing_stock] < 100)
```

## 4. INR formatting
- Set currency measures to ₹ with **Indian digit grouping** (lakh/crore style:
  ₹51,42,575, not ₹5,142,575). In Power BI: select the measure → Format →
  Currency → Hindi (India), or use a custom format string with Indian grouping.
- Show spend/revenue cards in ₹ lakh for readability (e.g. ₹51.4 L) with the
  full ₹ value in tooltips.

## 5. Report pages
**Page 1 — Campaign overview:** KPI cards (impressions, clicks, CTR, conversions, conversion rate, ROAS); line chart of CTR and conversion rate by week with festive weeks shaded; bar chart ROAS by channel (Google Search, Meta, WhatsApp/Email CRM, YouTube/Display, Influencer/Affiliate); table of top/bottom campaigns.
**Page 2 — Region & tier:** ROAS/CPA by region and city tier (Metro vs Tier-2 vs Tier-3); map or bar by North/South/East/West. Talking point: tier-3 ROAS trails metros — check COD/RTO and price points before cutting spend.
**Page 3 — Inventory:** KPI cards (units sold, avg turnover, low-stock weeks); bar chart turnover by product (serum, hair oil, kajal, sunscreen…); scatter of avg closing stock vs turnover to spot slow movers; stock trend by category and warehouse (Gurugram/Bengaluru/Kolkata/Mumbai).
**Slicers on all pages:** week range, festive vs normal, channel, region, city tier, category.

## 6. Publish
Publish to Power BI Service, or export the web version in `dashboard/index.html` for a shareable link.
