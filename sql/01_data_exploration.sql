-- RETAIL SALES ANALYSIS

-- 01: DATA EXPLORATION

-- Database: MySQL

-- 1. Total number of records
SELECT COUNT(*) AS total_records
FROM retail_sales_dataset;

-- 2. Date range
SELECT
    MIN(Date) AS first_transaction,
    MAX(Date) AS last_transaction
FROM retail_sales_dataset;

-- 3. Product categories
SELECT DISTINCT Product_Category
FROM retail_sales_dataset
ORDER BY Product_Category;

-- 4. Number of unique customers
SELECT COUNT(DISTINCT Customer_ID) AS num_unique_customers
FROM retail_sales_dataset;

-- 5. Check for duplicate transaction IDs
SELECT Transaction_ID, 
  COUNT(*) AS num_occurences
FROM retail_sales_dataset
GROUP BY Transaction_ID
HAVING COUNT(*) > 1;

-- 6. Check for missing values in important columns
SELECT *
FROM retail_sales_dataset
WHERE Transaction_ID IS NULL
   OR Date IS NULL
   OR Customer_ID IS NULL
   OR Product_Category IS NULL
   OR Total_Amount IS NULL;

-- 7. Check for invalid sales values
SELECT *
FROM retail_sales_dataset
WHERE Quantity <= 0
   OR Price_per_Unit <= 0
   OR Total_Amount <= 0;
