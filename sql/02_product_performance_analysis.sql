-- RETAIL SALES ANALYSIS

-- 02: PRODUCT PERFORMANCE ANALYSIS

-- Database: MySQL

-- 1. Total revenue by product category
SELECT
    Product_Category,
    SUM(Total_Amount) AS Total_Revenue
FROM retail_sales_dataset
GROUP BY Product_Category
ORDER BY Total_Revenue DESC;


-- 2. Total quantity sold or sales volume by product category
SELECT
    Product_Category,
    SUM(Quantity) AS Total_Quantity_Sold
FROM retail_sales_dataset
GROUP BY Product_Category
ORDER BY Total_Quantity_Sold DESC;


-- 3. Revenue, quantity and average revenue per unit
SELECT
    Product_Category,
    SUM(Total_Amount) AS Total_Revenue,
    SUM(Quantity) AS Total_Quantity_Sold,
    ROUND(AVG(Price_per_Unit), 2) AS Average_Unit_Price,
    ROUND(SUM(Total_Amount) / SUM(Quantity), 2) AS Average_Revenue_Per_Unit
FROM retail_sales_dataset
GROUP BY Product_Category
ORDER BY Total_Revenue DESC;
