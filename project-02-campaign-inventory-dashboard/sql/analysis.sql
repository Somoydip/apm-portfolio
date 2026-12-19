-- Campaign Performance & Inventory Dashboard — SQL analysis
-- Context: Indian D2C beauty brand (modelled on the public example of
-- Mamaearth / Honasa Consumer). SYNTHETIC, ILLUSTRATIVE data in INR —
-- not any company's internal data.
-- Tables: campaign_daily(week, campaign_id, campaign_name, channel,
--   region, city_tier, impressions, clicks, conversions, spend_inr, revenue_inr)
--         inventory_weekly(week, product_id, product_name, category, warehouse,
--   opening_stock, units_sold, closing_stock, inventory_turnover)
-- Channels: Google Search, Meta (Instagram/Facebook), WhatsApp/Email CRM,
--   YouTube/Display, Influencer/Affiliate.

-- 1. KPI summary by channel: CTR, conversion rate, CPC, CPA, ROAS
--    (search captures intent; Meta/YouTube create demand — compare both)
SELECT channel,
       SUM(impressions)                                   AS impressions,
       SUM(clicks)                                        AS clicks,
       ROUND(100.0 * SUM(clicks) / SUM(impressions), 2)   AS ctr_pct,
       SUM(conversions)                                   AS conversions,
       ROUND(100.0 * SUM(conversions) / SUM(clicks), 2)   AS conversion_rate_pct,
       ROUND(SUM(spend_inr) / SUM(clicks), 2)             AS cpc_inr,
       ROUND(SUM(spend_inr) / SUM(conversions), 2)        AS cpa_inr,
       ROUND(SUM(revenue_inr) / SUM(spend_inr), 2)        AS roas
FROM campaign_daily
GROUP BY channel
ORDER BY roas DESC;

-- 2. Weekly trend for the dashboard line charts
--    (with real data, overlay the festive calendar: Diwali / Big Billion
--     Days / Great Indian Festival weeks inflate both spend and ROAS)
SELECT week,
       SUM(impressions) AS impressions,
       ROUND(100.0 * SUM(clicks) / SUM(impressions), 2)  AS ctr_pct,
       ROUND(100.0 * SUM(conversions) / SUM(clicks), 2)  AS conversion_rate_pct,
       ROUND(SUM(revenue_inr) / SUM(spend_inr), 2)       AS roas
FROM campaign_daily
GROUP BY week
ORDER BY week;

-- 3. Top and bottom campaigns by ROAS (minimum spend filter avoids noise)
SELECT campaign_id, campaign_name, channel, region, city_tier,
       SUM(spend_inr) AS spend_inr, SUM(revenue_inr) AS revenue_inr,
       ROUND(SUM(revenue_inr) / SUM(spend_inr), 2) AS roas,
       ROUND(100.0 * SUM(clicks) / SUM(impressions), 2) AS ctr_pct
FROM campaign_daily
GROUP BY campaign_id, campaign_name, channel, region, city_tier
HAVING SUM(spend_inr) > 100000
ORDER BY roas DESC;

-- 4. Campaigns with high CTR but weak conversion (landing-page / intent
--    mismatch — classic Reels curiosity clicks that never buy)
SELECT campaign_id, campaign_name, channel,
       ROUND(100.0 * SUM(clicks) / SUM(impressions), 2) AS ctr_pct,
       ROUND(100.0 * SUM(conversions) / SUM(clicks), 2) AS conversion_rate_pct
FROM campaign_daily
GROUP BY campaign_id, campaign_name, channel
HAVING ctr_pct > 3.0 AND conversion_rate_pct < 6.2
ORDER BY ctr_pct DESC;

-- 5. Inventory turnover and stock risk by product
SELECT product_id, product_name, category, warehouse,
       SUM(units_sold) AS units_sold,
       ROUND(AVG(inventory_turnover), 3) AS avg_weekly_turnover,
       MIN(closing_stock) AS min_closing_stock,
       SUM(CASE WHEN closing_stock < 100 THEN 1 ELSE 0 END) AS low_stock_weeks
FROM inventory_weekly
GROUP BY product_id, product_name, category, warehouse
ORDER BY avg_weekly_turnover DESC;

-- 6. Slow movers: high stock, low turnover (capital locked in inventory —
--    bundle/discount/stop reordering before festive stocking)
SELECT product_id, product_name, category,
       ROUND(AVG(closing_stock)) AS avg_closing_stock,
       ROUND(AVG(inventory_turnover), 3) AS avg_weekly_turnover
FROM inventory_weekly
GROUP BY product_id, product_name, category
HAVING avg_closing_stock > 700 AND avg_weekly_turnover < 0.35
ORDER BY avg_closing_stock DESC;

-- 7. Week-over-week change in ROAS (window function)
WITH weekly AS (
  SELECT week, SUM(revenue_inr) / SUM(spend_inr) AS roas
  FROM campaign_daily GROUP BY week
)
SELECT week, ROUND(roas, 2) AS roas,
       ROUND(roas - LAG(roas) OVER (ORDER BY week), 2) AS roas_change_wow
FROM weekly
ORDER BY week;

-- 8. Region and city-tier performance (tier-2/3 growth vs metro efficiency;
--    weaker tier-3 ROAS usually means COD/RTO + price sensitivity, not
--    necessarily bad ads, localise before cutting)
SELECT region, city_tier,
       SUM(impressions) AS impressions,
       ROUND(100.0 * SUM(clicks) / SUM(impressions), 2)  AS ctr_pct,
       ROUND(100.0 * SUM(conversions) / SUM(clicks), 2)  AS conversion_rate_pct,
       ROUND(SUM(spend_inr) / SUM(conversions), 2)       AS cpa_inr,
       ROUND(SUM(revenue_inr) / SUM(spend_inr), 2)       AS roas
FROM campaign_daily
GROUP BY region, city_tier
ORDER BY roas DESC;

-- 9. Category inventory health (which beauty categories earn their shelf
--    and warehouse space ahead of a festive push)
SELECT category,
       SUM(units_sold) AS units_sold,
       ROUND(AVG(inventory_turnover), 3) AS avg_weekly_turnover,
       ROUND(AVG(closing_stock)) AS avg_closing_stock
FROM inventory_weekly
GROUP BY category
ORDER BY avg_weekly_turnover DESC;
