# Power BI Build Guide

## 1. Load data
Get Data → Text/CSV → `data/campaign_daily.csv` and `data/inventory_weekly.csv`.
(Production version: Get Data → SQL Server, using the queries in `sql/analysis.sql` as views.)

## 2. Data model
- `campaign_daily` and `inventory_weekly` are fact tables.
- Add a `DimWeek` table (week 1–26) and relate both facts to it for shared time slicers.
- Add `DimChannel` and `DimProduct` if you want clean slicer panels.

## 3. DAX measures
```dax
CTR % = DIVIDE(SUM(campaign_daily[clicks]), SUM(campaign_daily[impressions]))
Conversion Rate % = DIVIDE(SUM(campaign_daily[conversions]), SUM(campaign_daily[clicks]))
CPC = DIVIDE(SUM(campaign_daily[spend_inr]), SUM(campaign_daily[clicks]))
CPA = DIVIDE(SUM(campaign_daily[spend_inr]), SUM(campaign_daily[conversions]))
ROAS = DIVIDE(SUM(campaign_daily[revenue_inr]), SUM(campaign_daily[spend_inr]))
Avg Turnover = AVERAGE(inventory_weekly[inventory_turnover])
Low Stock Weeks = CALCULATE(COUNTROWS(inventory_weekly), inventory_weekly[closing_stock] < 100)
```

## 4. Report pages
**Page 1 — Campaign overview:** KPI cards (impressions, clicks, CTR, conversions, conversion rate, ROAS); line chart of CTR and conversion rate by week; bar chart ROAS by channel; table of top/bottom campaigns.
**Page 2 — Inventory:** KPI cards (units sold, avg turnover, low-stock weeks); bar chart turnover by product; scatter of avg closing stock vs turnover to spot slow movers; stock trend by category.
**Slicers on both pages:** week range, channel, category.

## 5. Publish
Publish to Power BI Service, or export the web version in `dashboard/index.html` for a shareable link.
