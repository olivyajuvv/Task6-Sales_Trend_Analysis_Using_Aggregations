Online Sales Analysis

Project Overview
This project demonstrates monthly sales trend analysis using MySQL. It calculates monthly revenue and order volume from the `online_sales` table.
Database and Table
- Database: sales_db  
- Table: online_sales  
- Columns:  
     -order_id (INT, Primary Key) — Unique order ID  
     -order_date (DATE) — Date of the order  
     -amount (DECIMAL) — Revenue for the order  
     -product_id (INT) — Product identifier  

 SQL Queries
- Extract Year and Month: `EXTRACT(YEAR FROM order_date), EXTRACT(MONTH FROM order_date)`  
- Group By Year and Month: `GROUP BY order_year, order_month`  
- Calculate Total Revenue: `SUM(amount) AS total_revenue`  
- Count Distinct Orders (Volume): `COUNT(DISTINCT order_id) AS order_volume`  
- Sort Results: `ORDER BY order_year, order_month`  
- Filter Specific Periods: `WHERE order_date BETWEEN '2025-01-01' AND '2025-12-31'`

