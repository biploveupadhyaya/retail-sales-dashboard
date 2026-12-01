# Power BI dashboard — build guide

There is **no .pbix file in this project yet** — the dashboard below is built
by Biplove in Power BI Desktop following these steps, from the cleaned data.
The charts in `../dashboard.png` (made with Python from the same numbers)
show what the finished page should look like.

## 0. Get the data

1. Download `online_retail_II.xlsx` from
   https://archive.ics.uci.edu/dataset/502/online (43.5 MB, CC BY 4.0).
   Do **not** commit the full file to GitHub — link to UCI instead.
2. The file has two sheets: "Year 2009-2010" and "Year 2010-2011".
   In Power BI: **Home → Get Data → Excel**, pick the file, tick **both**
   sheets, and choose **Transform Data** (not Load) so you can clean first.
   To practise the import quickly, use `../data/cleaned_sample.csv`
   (2,000 cleaned rows) — but build the real dashboard from the full file.

## 1. Clean in Power Query (mirror the SQL cleaning)

In Power Query, for each sheet, then **Append Queries** to combine them:

1. Rename columns: `Invoice` → `InvoiceNo`, `Price` → `UnitPrice`,
   `Customer ID` → `CustomerID`.
2. Filter out cancelled invoices: keep rows where `InvoiceNo` does **not**
   start with "C" (Text Filters → Does Not Begin With → C).
3. Filter out returns: keep rows where `Quantity > 0` **and**
   `UnitPrice > 0`.
4. Add a custom column: `LineTotal = [Quantity] * [UnitPrice]`
   (Add Column → Custom Column).
5. Add a month column: `Month = Date.ToText([InvoiceDate], "yyyy-MM")`
   (or use the Date → Year/Month hierarchy). Keep `CustomerID` blank where
   it is missing — do **not** delete those rows; they count in sales totals.
6. Check the row count after cleaning: it should be **1,041,670 rows**.
   If it is not, re-check steps 2–3.
7. **Close & Apply.**

## 2. Build the one-page dashboard

Create a new blank report page. Use these five visuals, in this layout:

| Visual | Fields | Notes |
|---|---|---|
| KPI card 1 — Total revenue | `SUM(LineTotal)` | Should read **£20,972,594.57** |
| KPI card 2 — Total orders | `DISTINCTCOUNT(InvoiceNo)` | Should read **40,077** |
| KPI card 3 — Average order value | `SUM(LineTotal) / DISTINCTCOUNT(InvoiceNo)` | Should read **£523.31** |
| Line chart — Revenue by month | Axis: `Month`; Values: `SUM(LineTotal)` | Peak Nov 2011 (£1.51m); note Dec 2011 is partial (data ends 9 Dec) |
| Bar chart — Top 10 products by revenue | Axis: `Description`; Values: `SUM(LineTotal)`; Top N filter = 10 | Remember "Manual" and postage are charges, not products — say so when presenting |
| Bar chart / map — Revenue by country | Location/Axis: `Country`; Values: `SUM(LineTotal)` | UK £17.87m (85.2%); next EIRE, Netherlands, Germany, France |
| Table — Top products | `Description`, `SUM(Quantity)`, `SUM(LineTotal)`, `AVERAGE(UnitPrice)` | Sort by revenue descending |

## 3. Add slicers

- **Year** (from `InvoiceDate`) and **Country** — so a manager can filter
  the whole page. Keep product slicers to top items only, so the list stays
  usable.

## 4. Check your numbers before sharing

Your dashboard must match `../findings.md`:

- Total revenue **£20,972,594.57**, orders **40,077**, AOV **£523.31**
- Top product (genuine): **REGENCY CAKESTAND 3 TIER, £344,563.25**
- Top country: **United Kingdom, £17,870,977.78**
- Best month: **November 2011, £1,509,496.33**

If any of these differ, the cleaning in step 1 is the first place to look.

## 5. Save and publish to GitHub

1. Save the report as `powerbi/retail-sales-dashboard.pbix` in this folder.
2. Take a screenshot of the finished page and save it as
   `powerbi/dashboard-screenshot.png`.
3. In the repo README, link the `.pbix` and the screenshot — do not upload
   the 43.5 MB source Excel file.
