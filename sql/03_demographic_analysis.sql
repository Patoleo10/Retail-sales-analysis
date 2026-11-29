-- RETAIL SALES ANALYSIS

-- 03: DEMOGRAPHIC ANALYSIS

-- Database: MySQL


-- 1. Total revenue by age group
SELECT SUM(Total_Amount) AS Total_Revenue,
    CASE
        WHEN Age BETWEEN 18 AND 25 THEN 'GROUP_1'
        WHEN Age BETWEEN 26 AND 35 THEN 'GROUP_2'
        WHEN Age BETWEEN 36 AND 45 THEN 'GROUP_3'
        WHEN Age BETWEEN 46 AND 55 THEN 'GROUP_4'
        WHEN Age > 55 THEN 'GROUP_5'
    END AS Age_group    
FROM retail_sales_dataset
GROUP BY Age_group
ORDER BY Total_Revenue DESC;


-- 2. Average transaction value by age group
SELECT ROUND(AVG(Total_Amount), 2) AS Average_Transaction_Value,
  COUNT(*) AS Num_Transaction,
    CASE
        WHEN Age BETWEEN 18 AND 25 THEN 'GROUP_1'
        WHEN Age BETWEEN 26 AND 35 THEN 'GROUP_2'
        WHEN Age BETWEEN 36 AND 45 THEN 'GROUP_3'
        WHEN Age BETWEEN 46 AND 55 THEN 'GROUP_4'
        WHEN Age > 55 THEN 'GROUP_5'
    END AS Age_group
FROM retail_sales_dataset
GROUP BY Age_group
ORDER BY Average_Transaction_Value DESC;


-- 3. Revenue by age group and product category
SELECT Product_Category,
    COUNT(*) AS Num_Transaction,
    SUM(Total_Amount) AS Total_Revenue,
    ROUND(AVG(Total_Amount), 2) AS Average_Transaction_Value,
    CASE
        WHEN Age BETWEEN 18 AND 25 THEN 'GROUP_1'
        WHEN Age BETWEEN 26 AND 35 THEN 'GROUP_2'
        WHEN Age BETWEEN 36 AND 45 THEN 'GROUP_3'
        WHEN Age BETWEEN 46 AND 55 THEN 'GROUP_4'
        WHEN Age > 55 THEN 'GROUP_5'
    END AS Age_group
FROM retail_sales_dataset
GROUP BY Product_Category, Age_group
ORDER BY Age_group, Total_Revenue DESC;
