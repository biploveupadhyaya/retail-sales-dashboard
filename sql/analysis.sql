-- Retail Sales Dashboard — analysis.sql
-- Dataset: UCI Online Retail II (online_retail_II.xlsx), 1,067,371 rows, 2009-2011.
-- These queries were run on 2026-12-01 in SQLite against the cleaned table.
-- Table `cleaned` has: InvoiceNo, StockCode, Description, Quantity,
-- InvoiceDate (YYYY-MM-DD HH:MM:SS), UnitPrice, CustomerID, Country, LineTotal.
-- LineTotal = Quantity * UnitPrice, added during cleaning.
-- Cleaning (done before these queries — see README.md):
--   * removed InvoiceNo starting with 'C' (cancelled invoices, 19,494 rows)
--   * removed Quantity <= 0 or UnitPrice <= 0 (6,207 further rows)
--   * kept rows with no CustomerID in sales totals; excluded them only
--     from the customer-level query (Q5)
--   * renamed the file's columns Invoice -> InvoiceNo, Price -> UnitPrice,
--     Customer ID -> CustomerID
--   * checked duplicates: 45,122 duplicate InvoiceNo+StockCode pairs remain
--     in the cleaned data and were NOT deleted (a product can legitimately
--     appear on more than one line of an invoice; grouping sums them correctly).
-- SQLite note: the starter plan shows MySQL DATE_FORMAT(InvoiceDate, '%Y-%m').
-- The SQLite equivalent used here is strftime('%Y-%m', InvoiceDate).
-- In MySQL, replace strftime('%Y-%m', InvoiceDate) with DATE_FORMAT(InvoiceDate, '%Y-%m').

-- Q1 — Total revenue, total orders, and average order value by month
SELECT
    strftime('%Y-%m', InvoiceDate) AS month,
    SUM(LineTotal) AS revenue,
    COUNT(DISTINCT InvoiceNo) AS orders,
    SUM(LineTotal) / COUNT(DISTINCT InvoiceNo) AS avg_order_value
FROM cleaned
GROUP BY month
ORDER BY month;

-- Q2a — Top 10 products by revenue
SELECT
    Description,
    StockCode,
    SUM(Quantity) AS quantity,
    SUM(LineTotal) AS revenue,
    ROUND(AVG(UnitPrice), 2) AS avg_unit_price,
    COUNT(DISTINCT InvoiceNo) AS orders
FROM cleaned
GROUP BY StockCode, Description
ORDER BY revenue DESC
LIMIT 10;

-- Q2b — Top 10 products by quantity sold
SELECT
    Description,
    StockCode,
    SUM(Quantity) AS quantity,
    SUM(LineTotal) AS revenue,
    ROUND(AVG(UnitPrice), 2) AS avg_unit_price
FROM cleaned
GROUP BY StockCode, Description
ORDER BY quantity DESC
LIMIT 10;

-- Q3 — Revenue by country
SELECT
    Country,
    SUM(LineTotal) AS revenue,
    COUNT(DISTINCT InvoiceNo) AS orders,
    COUNT(*) AS lines
FROM cleaned
GROUP BY Country
ORDER BY revenue DESC;

-- Q4 — Best and worst months, and seasonality
-- Same result as Q1, read from the monthly table: compare the revenue column.
-- Best month: 2011-11 (£1,509,496.33). Worst full month: 2011-02 (£523,631.89).
-- Note: 2011-12 is a partial month (data ends 9 Dec 2011), so it is not
-- treated as the worst month.
SELECT
    strftime('%Y-%m', InvoiceDate) AS month,
    SUM(LineTotal) AS revenue,
    COUNT(DISTINCT InvoiceNo) AS orders
FROM cleaned
GROUP BY month
ORDER BY revenue DESC;

-- Q5 — Repeat vs one-time customers, and the revenue share of each group
-- Customer-level analysis only: rows with no CustomerID are excluded here
-- (they stay in the sales totals in Q1–Q3).
SELECT
    CASE WHEN order_count > 1 THEN 'Repeat (2+ invoices)'
         ELSE 'One-time (1 invoice)' END AS customer_type,
    COUNT(*) AS customers,
    SUM(customer_revenue) AS revenue
FROM (
    SELECT
        CustomerID,
        COUNT(DISTINCT InvoiceNo) AS order_count,
        SUM(LineTotal) AS customer_revenue
    FROM cleaned
    WHERE CustomerID IS NOT NULL
    GROUP BY CustomerID
)
GROUP BY customer_type
ORDER BY revenue DESC;
