\-- RETAIL SALES ANALYSIS

\-- 04: MONTHLY SALES TRENDS

\-- Database: MySQL

\-- 1. Monthly sales performance
WITH monthly_sales AS (
SELECT
DATE_FORMAT(Date, '%Y-%m') AS month,
SUM(Total_Amount) AS cur_month_rev,
SUM(Quantity) AS cur_month_qty,
ROUND(SUM(Total_Amount) / SUM(Quantity), 2) AS avg_rev_per_unit
FROM retail_sales_dataset
GROUP BY DATE_FORMAT(Date, '%Y-%m')
)
SELECT \*
FROM monthly_sales
ORDER BY month;

\-- 2. Month-over-month revenue comparison
WITH monthly_sales AS (
SELECT DATE_FORMAT(Date, '%Y-%m') AS month,
SUM(Total_Amount) AS cur_month_rev
FROM retail_sales_dataset
GROUP BY DATE_FORMAT(Date, '%Y-%m')
),
monthly_comparison AS (
SELECT month,
cur_month_rev,
LAG(cur_month_rev, 1, NULL) OVER (ORDER BY month) AS prev_month_rev
FROM monthly_sales
)
SELECT month,
cur_month_rev,
prev_month_rev,
cur_month_rev - prev_month_rev AS abs_revenue_change,
ROUND((cur_month_rev - prev_month_rev) / prev_month_rev \* 100, 2) AS MoM_pct_change
FROM monthly_comparison
ORDER BY month;

\-- 3. Year-over-year revenue comparison
WITH monthly_sales AS (
SELECT DATE_FORMAT(Date, '%Y-%m') AS month,
SUM(Total_Amount) AS cur_month_rev
FROM retail_sales_dataset
GROUP BY DATE_FORMAT(Date, '%Y-%m')
),
yearly_comparison AS (
SELECT month,
cur_month_rev,
LAG(cur_month_rev, 12, NULL) OVER (ORDER BY month) AS prev_year_rev
FROM monthly_sales
)
SELECT month,
cur_month_rev,
prev_year_rev,
ROUND((cur_month_rev - prev_year_rev) / prev_year_rev \* 100, 2) AS YoY_pct_change
FROM yearly_comparison
WHERE prev_year_rev IS NOT NULL
ORDER BY month;

-- ANALYTICAL OBSERVATION:
-- January 2024 recorded a 95.68% decline in revenue compared to January 2023.
-- However, January 2024 contains only 4 transactions, making it an incomplete comparison.
-- Therefore, this should not be interpreted as evidence of a genuine business decline.
