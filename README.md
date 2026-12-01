# Retail Sales Dashboard

A first Data Analyst project by **Biplove Upadhyaya** — B.S. Computer Science,
Wilmington University (2023).

**Question:** How did this online retailer perform between December 2009 and
December 2011 — which months, products, countries and customers drove revenue?

**Tools used:** SQL (SQLite — the queries in `sql/analysis.sql` use standard SQL
and note the MySQL equivalent), Excel / Power BI (see `powerbi/BUILD_GUIDE.md`
for the one-page dashboard), Python (pandas, matplotlib for the charts in
`dashboard.png`).

## Dataset

- **Source:** UCI Machine Learning Repository, Online Retail II —
  https://archive.ics.uci.edu/dataset/502/online
- **File:** `online_retail_II.xlsx` (43.5 MB, inside `online+retail+ii.zip`),
  downloaded 2026-12-01. The full dataset file is **not** committed here —
  download it from the link above. A 2,000-row cleaned sample for testing is
  in `data/cleaned_sample.csv`.
- **Licence:** CC BY 4.0, with attribution to Chen, D. (2012).
  *Online Retail II [Dataset]. UCI Machine Learning Repository.
  https://doi.org/10.24432/C5CG6D.*
- **What it is:** real transactions for a UK-based, non-store online retailer
  selling all-occasion gift-ware, 1 Dec 2009 – 9 Dec 2011. Many customers are
  wholesalers.
- **Size:** 1,067,371 rows across two sheets ("Year 2009-2010" and
  "Year 2010-2011"). Columns: InvoiceNo, StockCode, Description, Quantity,
  InvoiceDate, UnitPrice, CustomerID, Country.
  (In the downloaded file the columns are actually named `Invoice`, `Price`
  and `Customer ID`; they were renamed to `InvoiceNo`, `UnitPrice` and
  `CustomerID` during cleaning — see below.)

## Cleaning

Applied exactly as planned, before any analysis:

1. **Removed cancelled invoices** — InvoiceNo starting with "C": 19,494 rows.
2. **Removed returns / adjustments** — Quantity <= 0 or UnitPrice <= 0:
   25,700 such rows in the raw file, 19,493 of them already cancelled, so
   6,207 further rows removed. Total removed: 25,701 rows.
3. **Missing CustomerID** — kept for sales totals, excluded only from
   customer-level analysis, and stated wherever it matters. In the cleaned
   data 236,121 lines (22.67%) have no CustomerID, worth £3,229,165.39
   across 3,108 orders.
4. **Added `LineTotal = Quantity * UnitPrice`** for every row.
5. **Checked duplicates** — 45,122 duplicate InvoiceNo + StockCode pairs
   (12,061 fully duplicate rows) remain in the cleaned data and were **not**
   deleted: the same product can legitimately appear on more than one line
   of an invoice, and grouping by product sums them correctly, so deleting
   them would understate revenue. They are reported in `findings.md`.

After cleaning: **1,041,670 rows**, 1 Dec 2009 – 9 Dec 2011, 40,077 distinct
invoices, 5,878 customers with a CustomerID, 4,917 products, 43 countries.

## 3 key findings

All numbers were computed from the downloaded file on 2026-12-01. Full tables
for all five questions are in `findings.md`; the charts are in `dashboard.png`.

1. **Revenue is £20.97m, and it peaks in November.** Total revenue was
   **£20,972,594.57** across 40,077 orders (average order value **£523.31**).
   The best month was **November 2011 (£1,509,496.33, 2,769 orders)**,
   followed by November 2010 (£1,470,272.48). Revenue rises sharply every
   October–November — the Q4 gift peak — and is lowest in February
   (worst full month: February 2011, £523,631.89). December 2011 looks low
   (£638,810.68) only because the data ends on 9 December, so it is a
   partial month.
2. **The UK dominates, and the top "products" need a second look.**
   The **United Kingdom drove £17,870,977.78 — 85.21% of revenue**.
   Outside the UK, the biggest markets are EIRE (£664,431.78), the
   Netherlands (£554,232.34), Germany (£431,262.46) and France (£356,944.60).
   The top product by revenue is **REGENCY CAKESTAND 3 TIER (£344,563.25)**,
   but the #2 and #3 rows — "Manual" (£340,716.28) and "DOTCOM POSTAGE"
   (£322,657.48) — are an adjustment code and a postage charge, not products.
   By quantity, the leader is WORLD WAR 2 GLIDERS (110,138 units, only
   £25,259.90) — high volume, low price.
3. **This is a repeat-buyer business.** Of the 5,878 identified customers,
   **4,255 (72.39%) bought more than once**, and repeat customers drove
   **£17,175,255.35 — 96.80% of the revenue from identified customers**
   (81.89% of total revenue). One-time customers drove only £568,173.83.
   Keeping existing customers matters far more than winning one-off buyers.

## Files

```
retail-sales-dashboard/
  README.md            # this file
  findings.md          # full results tables for all 5 SQL questions
  dashboard.png        # monthly revenue, top 10 products, revenue by country
  sql/analysis.sql     # the 5 queries, with comments
  powerbi/BUILD_GUIDE.md  # step-by-step: build the one-page Power BI dashboard
  data/cleaned_sample.csv # 2,000 cleaned rows, for testing the Power BI import
  data/README.md       # where to get the full dataset (not committed)
  resume_bullets.md    # resume bullets using only the real numbers above
```

## How to reproduce

1. Download `online_retail_II.xlsx` from the UCI link above.
2. Apply the cleaning steps listed above (they are also the first section of
   `sql/analysis.sql` comments).
3. Run the queries in `sql/analysis.sql` — in SQLite, MySQL (replace
   `strftime('%Y-%m', InvoiceDate)` with `DATE_FORMAT(InvoiceDate, '%Y-%m')`),
   or any SQL engine — and compare with `findings.md`.
4. Follow `powerbi/BUILD_GUIDE.md` to build the one-page dashboard.

## Interview script (30 seconds)

"I used real UCI retail transactions — about 1.04 million cleaned rows.
First I removed cancelled invoices and returns, then I used SQL to find
monthly trends, top products, and which countries drove revenue. The UK was
85% of revenue, November was the peak month, and repeat customers drove
almost 97% of identified-customer revenue. I built the dashboard in Power BI
so a manager could see revenue, orders, and top products on one page."
