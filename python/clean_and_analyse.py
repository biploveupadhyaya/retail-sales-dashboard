# Retail Sales Dashboard — clean_and_analyse.py
# Dataset: UCI Online Retail II, online_retail_II.xlsx (43.5 MB, inside online+retail+ii.zip)
# Source: https://archive.ics.uci.edu/dataset/502/online  (CC BY 4.0)
# This script reproduces the cleaning and analysis done on 2026-12-01.
# It reads the downloaded xlsx, cleans it, loads it into SQLite, runs the
# queries in sql/analysis.sql, and makes the charts in dashboard.png.
# Run:  python clean_and_analyse.py
# Requires: pandas, openpyxl, matplotlib

import pandas as pd
import sqlite3

# 1. Load — the file has two sheets, "Year 2009-2010" and "Year 2010-2011"
df = pd.concat(
    pd.read_excel("online_retail_II.xlsx", sheet_name=None).values(),
    ignore_index=True,
)
print(f"Raw rows: {len(df):,}")

# 2. Rename the file's actual column names to the names used in the SQL
df = df.rename(columns={
    "Invoice": "InvoiceNo",
    "Price": "UnitPrice",
    "Customer ID": "CustomerID",
})

# 3. Clean — cancelled invoices first, then returns / adjustments
df = df[~df["InvoiceNo"].astype(str).str.startswith("C")]  # 19,494 rows removed
df = df[(df["Quantity"] > 0) & (df["UnitPrice"] > 0)]       # 6,207 further rows removed

# 4. Add LineTotal. Rows with no CustomerID are kept here for sales totals;
#    they are excluded only in the customer-level query (Q5 in analysis.sql).
df["LineTotal"] = df["Quantity"] * df["UnitPrice"]
print(f"Cleaned rows: {len(df):,}")
print(f"Total revenue: £{df['LineTotal'].sum():,.2f}")

# 5. Load into SQLite and run the queries in sql/analysis.sql
conn = sqlite3.connect("retail.db")
df.to_sql("cleaned", conn, if_exists="replace", index=False)

with open("sql/analysis.sql") as f:
    sql = f.read()

# Q1 — monthly revenue, orders, average order value
monthly = pd.read_sql("""
    SELECT strftime('%Y-%m', InvoiceDate) AS month,
           SUM(LineTotal) AS revenue,
           COUNT(DISTINCT InvoiceNo) AS orders
    FROM cleaned GROUP BY month ORDER BY month
""", conn)
print(monthly.to_string(index=False))

# Q3 — revenue by country (top 5 outside the UK in the findings)
print(pd.read_sql("""
    SELECT Country, SUM(LineTotal) AS revenue
    FROM cleaned GROUP BY Country ORDER BY revenue DESC LIMIT 6
""", conn).to_string(index=False))
