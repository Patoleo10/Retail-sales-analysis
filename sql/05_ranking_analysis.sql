-- RETAIL SALES ANALYSIS

-- 05: RANKING ANALYSIS

-- Database: MySQL

-- 1. Rank product categories by revenue within each month
WITH monthly_category_sales AS (
    SELECT DATE_FORMAT(Date, '%Y-%m') AS month,
        Product_Category,
        SUM(Total_Amount) AS total_revenue
    FROM retail_sales_dataset
    GROUP BY DATE_FORMAT(Date, '%Y-%m'), Product_Category
)
SELECT month,
    Product_Category,
    total_revenue,
    RANK() OVER (PARTITION BY month ORDER BY total_revenue DESC) AS revenue_rank
FROM monthly_category_sales
ORDER BY month, revenue_rank;


-- 2. Rank customers by total spending
SELECT Customer_ID,
    SUM(Total_Amount) AS Total_Spending,
    RANK() OVER (ORDER BY SUM(Total_Amount) DESC) AS spending_rank
FROM retail_sales_dataset
GROUP BY Customer_ID
ORDER BY spending_rank;


-- 3. Rank customers by spending using ROW_NUMBER
SELECT Customer_ID,
    SUM(Total_Amount) AS Total_Spending,
    ROW_NUMBER() OVER (ORDER BY SUM(Total_Amount) DESC, Customer_ID) AS Row_rnk
FROM retail_sales_dataset
GROUP BY Customer_ID
ORDER BY Row_rnk;


-- 4. Top 10 Highest Spending Customers
WITH customer_rank AS (
SELECT Customer_ID,
SUM(Total_amount) AS Total_spending,
ROW_NUMBER() OVER(ORDER BY SUM(Total_Amount) DESC) AS Row_rnk
FROM retail_sales_dataset
GROUP BY Customer_ID)
SELECT * FROM customer_rank 
WHERE Row_rnk <= 10;
