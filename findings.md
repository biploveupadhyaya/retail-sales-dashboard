# Retail Sales Dashboard — findings

All numbers below were computed on 2026-12-01 from the cleaned UCI Online Retail II
dataset (see README.md for the source and cleaning steps). No numbers were copied
from anywhere else. Amounts are in pounds sterling (£), as recorded in the dataset.

## At a glance (cleaned data)
- Rows after cleaning: **1,041,670** (from 1,067,371 raw rows)
- Date range: **1 Dec 2009 – 9 Dec 2011**
- Total revenue: **£20,972,594.57**
- Distinct invoices (orders): **40,077**
- Overall average order value: **£523.31** (£20,972,594.57 / 40,077 orders)
- Distinct customers with a CustomerID: **5,878**
- Distinct products (StockCode): **4,917**
- Countries: **43**

## Q1 — Revenue, orders and average order value by month

| month | revenue | orders | avg_order_value |
| --- | --- | --- | --- |
| 2009-12 | £825,685.76 | 1,682 | £490.90 |
| 2010-01 | £652,708.50 | 1,105 | £590.69 |
| 2010-02 | £553,339.74 | 1,201 | £460.73 |
| 2010-03 | £833,570.13 | 1,681 | £495.88 |
| 2010-04 | £681,528.99 | 1,462 | £466.16 |
| 2010-05 | £659,858.86 | 1,500 | £439.91 |
| 2010-06 | £752,270.14 | 1,645 | £457.31 |
| 2010-07 | £650,712.94 | 1,529 | £425.58 |
| 2010-08 | £697,274.91 | 1,425 | £489.32 |
| 2010-09 | £924,333.01 | 1,839 | £502.63 |
| 2010-10 | £1,165,483.91 | 2,301 | £506.51 |
| 2010-11 | £1,470,272.48 | 2,747 | £535.23 |
| 2010-12 | £1,262,598.79 | 1,559 | £809.88 |
| 2011-01 | £691,364.56 | 1,086 | £636.62 |
| 2011-02 | £523,631.89 | 1,100 | £476.03 |
| 2011-03 | £717,639.36 | 1,454 | £493.56 |
| 2011-04 | £537,808.62 | 1,246 | £431.63 |
| 2011-05 | £770,536.02 | 1,681 | £458.38 |
| 2011-06 | £761,739.90 | 1,533 | £496.89 |
| 2011-07 | £719,221.19 | 1,475 | £487.61 |
| 2011-08 | £759,138.38 | 1,361 | £557.78 |
| 2011-09 | £1,058,590.17 | 1,837 | £576.26 |
| 2011-10 | £1,154,979.30 | 2,040 | £566.17 |
| 2011-11 | £1,509,496.33 | 2,769 | £545.14 |
| 2011-12 | £638,810.68 | 819 | £779.99 |

Notes:
- Best month: **November 2011 — £1,509,496.33, 2,769 orders, AOV £545.14**.
- Second best: November 2010 — £1,470,272.48, 2,747 orders.
- Worst full month: **February 2011 — £523,631.89, 1,100 orders, AOV £476.03**.
- December 2011 (£638,810.68, 819 orders) is **not** the worst month — it is a partial
  month, because the data ends on 9 Dec 2011. December 2010 had the highest AOV
  (£809.88), followed by December 2011 (£779.99, partial month).
- Seasonality: revenue rises sharply in October–November in both years (the Q4
  gift peak) and is lowest in February and April. October–December 2010 totalled
  £3,898,355.18.

## Q2a — Top 10 products by revenue

| Description | StockCode | quantity | revenue | avg_unit_price | orders |
| --- | --- | --- | --- | --- | --- |
| REGENCY CAKESTAND 3 TIER | 22423 | 27,577 | £344,563.25 | £14.18 | 3,918 |
| Manual | M | 10,050 | £340,716.28 | £381.98 | 784 |
| DOTCOM POSTAGE | DOT | 1,436 | £322,657.48 | £224.69 | 1,415 |
| WHITE HANGING HEART T-LIGHT HOLDER | 85123A | 96,086 | £262,931.16 | £3.07 | 5,356 |
| PAPER CRAFT , LITTLE BIRDIE | 23843 | 80,995 | £168,469.60 | £2.08 | 1 |
| PARTY BUNTING | 47566 | 28,378 | £149,187.05 | £5.72 | 2,674 |
| JUMBO BAG RED RETROSPOT | 85099B | 78,860 | £148,823.92 | £2.37 | 3,245 |
| ASSORTED COLOUR BIRD ORNAMENT | 84879 | 81,809 | £132,187.92 | £1.86 | 2,807 |
| POSTAGE | POST | 5,461 | £127,597.42 | £29.29 | 1,851 |
| PAPER CHAIN KIT 50'S CHRISTMAS  | 22086 | 36,581 | £123,141.54 | £3.36 | 2,018 |

Important: the #2 and #3 rows are not products. "Manual" (StockCode M, £340,716.28)
is a manual adjustment code and "DOTCOM POSTAGE" (£322,657.48) and "POSTAGE"
(£127,597.42) are postage charges. The top genuine product is
**REGENCY CAKESTAND 3 TIER — £344,563.25, 27,577 units, 3,918 orders**.
Also note "PAPER CRAFT, LITTLE BIRDIE" (£168,469.60) comes from 80,995 units in a
single order — one bulk order, not steady demand.

## Q2b — Top 10 products by quantity sold

| Description | StockCode | quantity | revenue | avg_unit_price |
| --- | --- | --- | --- | --- |
| WORLD WAR 2 GLIDERS ASSTD DESIGNS | 84077 | 110,138 | £25,259.90 | £0.28 |
| WHITE HANGING HEART T-LIGHT HOLDER | 85123A | 96,086 | £262,931.16 | £3.07 |
| ASSORTED COLOUR BIRD ORNAMENT | 84879 | 81,809 | £132,187.92 | £1.86 |
| PAPER CRAFT , LITTLE BIRDIE | 23843 | 80,995 | £168,469.60 | £2.08 |
| JUMBO BAG RED RETROSPOT | 85099B | 78,860 | £148,823.92 | £2.37 |
| MEDIUM CERAMIC TOP STORAGE JAR | 23166 | 78,033 | £81,700.92 | £1.47 |
| BROCADE RING PURSE  | 17003 | 71,430 | £14,959.19 | £0.30 |
| PACK OF 60 PINK PAISLEY CAKE CASES | 21977 | 56,794 | £28,490.98 | £0.71 |
| 60 TEATIME FAIRY CAKE CASES | 84991 | 54,716 | £27,404.22 | £0.66 |
| SMALL POPCORN HOLDER | 22197 | 49,948 | £44,090.13 | £1.04 |

Top by quantity is **WORLD WAR 2 GLIDERS ASSTD DESIGNS — 110,138 units**,
but only £25,259.90 of revenue (average £0.28 each). High volume does not mean
high revenue: the quantity leaders are mostly cheap items under £1.

## Q3 — Revenue by country

| Country | revenue | orders | lines |
| --- | --- | --- | --- |
| United Kingdom | £17,870,977.78 | 36,535 | 958,501 |
| EIRE | £664,431.78 | 626 | 17,349 |
| Netherlands | £554,232.34 | 228 | 5,088 |
| Germany | £431,262.46 | 789 | 16,694 |
| France | £356,944.60 | 622 | 13,940 |
| Australia | £169,968.11 | 95 | 1,812 |
| Spain | £109,178.53 | 154 | 3,719 |
| Switzerland | £101,011.29 | 93 | 3,136 |
| Sweden | £91,903.72 | 105 | 1,338 |
| Denmark | £69,862.19 | 43 | 798 |
| Belgium | £65,753.42 | 149 | 3,068 |
| Norway | £60,109.62 | 45 | 1,436 |
| Portugal | £58,016.65 | 95 | 2,562 |
| Japan | £47,138.39 | 33 | 485 |
| Channel Islands | £44,996.76 | 55 | 1,569 |
| Italy | £32,550.42 | 65 | 1,468 |
| Finland | £29,925.54 | 57 | 1,032 |
| Singapore | £25,317.06 | 11 | 339 |
| Cyprus | £24,980.13 | 37 | 1,155 |
| Hong Kong | £23,894.32 | 15 | 358 |
| Austria | £23,613.01 | 45 | 922 |
| Greece | £19,096.19 | 18 | 657 |
| Israel | £11,334.66 | 10 | 369 |
| United Arab Emirates | £11,097.63 | 16 | 467 |
| Unspecified | £10,936.01 | 24 | 752 |
| Poland | £10,902.45 | 28 | 512 |
| USA | £8,366.86 | 20 | 409 |
| Malta | £8,099.09 | 9 | 282 |
| Lithuania | £6,553.74 | 6 | 189 |
| Iceland | £5,633.32 | 8 | 253 |
| Canada | £4,883.04 | 8 | 228 |
| RSA | £4,804.32 | 4 | 167 |
| Bahrain | £3,109.79 | 10 | 124 |
| Thailand | £3,070.54 | 2 | 76 |
| Lebanon | £1,905.58 | 2 | 57 |
| Brazil | £1,411.87 | 2 | 94 |
| European Community | £1,300.25 | 4 | 60 |
| Bermuda | £1,253.14 | 1 | 34 |
| Korea | £1,118.51 | 2 | 53 |
| Czech Republic | £826.74 | 2 | 25 |
| West Indies | £536.41 | 1 | 54 |
| Saudi Arabia | £145.92 | 1 | 9 |
| Nigeria | £140.39 | 2 | 30 |

- **United Kingdom: £17,870,977.78 — 85.21% of revenue, 36,535 orders.**
- All other countries combined: £3,101,616.79 — 14.79%.
- Top countries outside the UK: **EIRE £664,431.78, Netherlands £554,232.34,
  Germany £431,262.46, France £356,944.60**, then Australia £169,968.11.
- The business is overwhelmingly UK-based, with EIRE, the Netherlands, Germany
  and France as the next markets.

## Q4 — Best / worst months and seasonality

See Q1. Best month November 2011 (£1,509,496.33); worst full month February 2011
(£523,631.89). The pattern repeats in both years: a clear October–November peak,
a December AOV spike, and a February–April dip.

## Q5 — Repeat vs one-time customers

Customer-level analysis uses only the 5,878 customers with a CustomerID.
Rows with no CustomerID (236,121 lines, £3,229,165.39, 15.40% of revenue) are
kept in the sales totals above but excluded here, as stated in the README.

| customer_type | customers | revenue |
| --- | --- | --- |
| Repeat (2+ invoices) | 4,255 | £17,175,255.35 |
| One-time (1 invoice) | 1,623 | £568,173.83 |

- Repeat customers (2+ invoices): **4,255 of 5,878 customers (72.39%)**.
- One-time customers (1 invoice): **1,623 (27.61%)**.
- Repeat customers drive **£17,175,255.35 — 96.80% of the revenue from
  identified customers, and 81.89% of total revenue**.
- One-time customers drive £568,173.83 — 3.20% of identified-customer revenue.
- Takeaway: this is a repeat-buyer business. Keeping existing wholesale/retail
  customers matters far more than winning one-off buyers.

## Data-quality notes (found while cleaning)
- Cancelled invoices (InvoiceNo starting with "C"): 19,494 rows removed.
- Rows with Quantity <= 0 or UnitPrice <= 0: 25,700 rows in the raw file;
  19,493 of those were also cancelled, so 6,207 additional rows were removed.
  Total removed: 25,701 rows (1,067,371 → 1,041,670).
- Missing CustomerID in the cleaned data: 236,121 lines (22.67%), worth
  £3,229,165.39 across 3,108 orders. Kept in sales totals, excluded from
  customer-level analysis.
- Duplicate InvoiceNo + StockCode pairs in the cleaned data: 45,122, and
  12,061 fully duplicate rows. These were checked and **not** deleted: the same
  product can legitimately appear on more than one line of an invoice, and
  grouping by product sums them correctly, so deleting them would understate
  revenue. They are reported here so the choice is visible.
- Column names in the downloaded file are `Invoice`, `Price` and `Customer ID`;
  they were renamed to `InvoiceNo`, `UnitPrice` and `CustomerID` to match the
  starter plan and the SQL in `sql/analysis.sql`.
- Amounts are in £ as recorded; no currency conversion was applied.
