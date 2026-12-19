# Project 2 — Campaign Performance & Inventory Dashboard for an Indian D2C Beauty Brand (SQL + Power BI)

Interactive dashboard analysing campaign performance, click-through rates and inventory trends for an Indian direct-to-consumer (D2C) beauty and personal-care brand, built on SQL-queried data, with defined business KPIs to support data-driven decisions.

## Indian company context (public example)

This project is modelled on how a real Indian D2C beauty company such as **Mamaearth (parent: Honasa Consumer Ltd, listed on NSE/BSE)** operates:

- Digital-first "house of brands" (Mamaearth, The Derma Co, Aqualogica, Dr. Sheth's, BBLUNT) selling skincare, haircare, baby care and colour cosmetics.
- Publicly reported scale: FY26 revenue of about ₹2,392 crore, with roughly **68% of revenue online** (own website/app, marketplaces such as Amazon/Flipkart/Nykaa, and quick commerce) and 32% offline (general trade/kirana and modern trade), expanding into tier-2/tier-3 India.
- Growth historically driven by performance marketing and influencer/creator marketing — which is exactly why channel-level CTR, conversion rate and ROAS, plus inventory availability during sale peaks, are the metrics that matter.

Nykaa (FY25 GMV ₹15,604 crore, 237 beauty stores) is the other natural reference point: an omnichannel beauty retailer where the same campaign-vs-inventory questions apply.

> **Data note — read this first:** the dataset in `data/` is **synthetic and illustrative**. It is modelled on how such an Indian D2C brand runs campaigns and inventory (Indian channels, product categories, regions, INR), but it is **not Mamaearth's, Honasa's or any company's internal data**, and no figure here should be quoted as theirs. 26 weeks × 20 campaigns, 12 products, generated for this portfolio project so the full pipeline — SQL, KPI definitions, dashboard — can be inspected and reproduced.

## Why this is an India-specific problem

- **CTR vs conversion:** in Indian D2C, Meta/YouTube creative (Reels, creator videos) generates cheap clicks, but purchase intent is proven on Google Search and marketplace listings. Optimising on CTR alone shifts budget to curiosity clicks; conversion rate and ROAS decide whether the click was worth paying for.
- **Festive peaks:** demand concentrates around Diwali, Flipkart Big Billion Days and Amazon Great Indian Festival (Sep–Nov), with order volumes reported at 3–4× normal at peak. Campaigns and stock must be planned together — a winning ad for an out-of-stock serum burns money.
- **COD and RTO:** cash on delivery is still roughly half of Indian D2C orders, and COD return-to-origin (RTO) rates are reported many times higher than prepaid (e.g. ~37.5% vs ~5.3% on one large D2C logistics network). Reported revenue is not collected revenue — a mature version of this dashboard would add payment mode and RTO-adjusted ROAS. This synthetic dataset does not model COD/RTO; that is a stated limitation, not a hidden one.
- **Tier-2/3 demand:** growth increasingly comes from beyond the metros, where price sensitivity, vernacular creative and COD preference differ — hence the region and city-tier cuts in the data.
- **INR and unit economics:** spend, CPC, CPA and revenue are in ₹; average order values for beauty D2C are a few hundred rupees, so small CPA movements decide profitability.

## KPIs defined

| KPI | Definition | Why it matters |
|-----|-----------|----------------|
| CTR | clicks ÷ impressions | Creative/audience relevance (Reels/creator thumb-stop power) |
| Campaign conversion rate | conversions ÷ clicks | Landing page + intent match (search vs social intent) |
| CPC / CPA | spend ÷ clicks / conversions (₹) | Acquisition efficiency vs beauty AOV |
| ROAS | revenue ÷ spend | Budget allocation across Google, Meta, YouTube, CRM, creators |
| Inventory turnover | units sold ÷ average stock | Capital efficiency, stock-out risk before festive peaks |

## Contents

- `data/campaign_daily.csv` — 520 rows: week, campaign (e.g. "Vitamin C Serum — Search"), channel (Google Search, Meta (Instagram/Facebook), WhatsApp/Email CRM, YouTube/Display, Influencer/Affiliate), region (North/South/East/West), city tier (Metro/Tier-2/Tier-3), impressions, clicks, conversions, spend_inr, revenue_inr
- `data/inventory_weekly.csv` — 312 rows: week, product (e.g. "Onion Hair Oil 150ml", "Smudge-Proof Kajal"), category (Skincare/Haircare/Makeup/Baby Care/Bath & Body), warehouse (Gurugram/Bengaluru/Kolkata/Mumbai), opening/closing stock, units sold, turnover
- `data/channel_summary.json` — aggregated channel KPIs in INR
- `sql/analysis.sql` — 9 analysis queries: channel KPIs, weekly trends, top/bottom campaigns, CTR-vs-conversion mismatch, inventory turnover, slow movers, week-over-week ROAS (window function), region/city-tier performance, category inventory health
- `power-bi-guide.md` — exact Power BI build steps: data model, DAX measures, INR (Indian digit grouping) formatting, festive-calendar slicer, visuals
- `dashboard/index.html` — a working web version of the dashboard (open in any browser)

## Headline findings (synthetic data — findings about the dataset, not about any real company)

- Google Search has the highest CTR (3.86%); YouTube/Display the lowest (2.39%) but the highest conversion rate (7.01%) and ROAS (5.22) — a reminder that CTR alone misallocates budget. In Indian D2C terms: video/display clicks are fewer but warmer; search captures existing intent.
- Channel ROAS ranges 4.73 (Influencer/Affiliate) to 5.22 (YouTube/Display); the spread is small, so budget shifts should be tested, not assumed.
- Metro campaigns convert clicks best (CTR 3.37%), Tier-3 lowest (2.81%) with the weakest ROAS (4.75) — consistent with higher COD/RTO and price sensitivity outside metros, and a reason to localise creative and offers rather than simply cut spend.
- Inventory: anti-dandruff shampoo turns fastest (avg weekly turnover 0.562); kajal (0.336) and walnut face scrub (0.355) are the slowest movers with high average closing stock (~949 and ~1,017 units) — capital locked in stock ahead of a festive push.
- The SQL flags two decision types: high-CTR/low-conversion campaigns (fix landing page or targeting) and slow-moving inventory (discount, bundle, or stop reordering).

## Interview explanation

### 60-second walkthrough

"I built a campaign and inventory dashboard for an Indian D2C beauty brand, modelled on how a company like Mamaearth actually operates — digital-first, selling serums, hair oil and kajal through Google, Meta, YouTube, WhatsApp CRM and creators, with warehouses across regions. The data is synthetic, and I say so upfront, but the structure is realistic: 26 weeks, 20 campaigns, 12 products, all in rupees, split by region and city tier. I defined five KPIs — CTR, conversion rate, CPC, CPA, ROAS — plus inventory turnover, and wrote nine SQL queries, including a window-function week-over-week ROAS and a query that flags high-CTR, low-conversion campaigns. The headline insight is that Google Search wins CTR at 3.86%, but YouTube/Display, with the lowest CTR, has the best conversion rate and ROAS — so if you allocate budget on CTR, you misallocate. I built the same thing in Power BI with DAX measures and a web version. What I'd add next is COD/RTO-adjusted ROAS, because in India reported revenue isn't collected revenue."

### Likely questions, with answers

- **"Is this real Mamaearth data?"** No — synthetic and labelled as such everywhere. Mamaearth/Honasa is the public context (listed company, ~68% online revenue, house of beauty brands); the numbers are generated so the pipeline is inspectable. Claiming otherwise would be exactly the kind of thing that fails a background check.
- **"Why does CTR vs conversion matter more in India?"** Because discovery is social/video-led (Reels, creators, YouTube) but purchase intent is search/marketplace-led, and COD means a "conversion" may never become collected revenue. CTR measures curiosity; conversion rate and RTO-adjusted ROAS measure money.
- **"How would you handle festive peaks?"** Add a festive-calendar dimension (Diwali, Big Billion Days, Great Indian Festival), plan stock cover by SKU/warehouse before the peak, and judge campaigns on peak vs non-peak baselines separately — ROAS naturally inflates during sale weeks. The current synthetic data doesn't model seasonality; that's a known limitation I'd fix first with real data.
- **"What would you do about Tier-3's lower ROAS?"** Not cut it blindly — tier-2/3 is where growth is. I'd test vernacular creative, smaller pack sizes/lower price points, prepaid incentives to reduce COD RTO, and check delivery-time promises by pin code before blaming the ads.
- **"How did you define inventory turnover, and what's a slow mover?"** Units sold divided by average stock, weekly. Slow movers are high average closing stock with low turnover — in this data, kajal and face scrub. The decision it drives: bundle/discount/stop reordering before festive stocking locks more capital.
- **"What are the limitations?"** Synthetic data, no COD/RTO or payment-mode split, no seasonality, no returns, no repeat-purchase/LTV view, and attribution is last-click by construction. Each maps to a concrete next query.
