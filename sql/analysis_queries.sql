CREATE DATABASE sales_analysis;
USE sales_analysis;
-- Check total rows
SELECT COUNT(*) FROM sales_data;

-- Preview first 5 rows
SELECT * FROM sales_data LIMIT 5;

-- Check column names and data types
DESCRIBE sales_data;

-- Check for nulls in important columns
SELECT 
    SUM(CASE WHEN SALES IS NULL THEN 1 ELSE 0 END) AS null_sales,
    SUM(CASE WHEN ORDERDATE IS NULL THEN 1 ELSE 0 END) AS null_date,
    SUM(CASE WHEN COUNTRY IS NULL THEN 1 ELSE 0 END) AS null_country,
    SUM(CASE WHEN STATUS IS NULL THEN 1 ELSE 0 END) AS null_status,
    SUM(CASE WHEN PRODUCTLINE IS NULL THEN 1 ELSE 0 END) AS null_productline
FROM sales_data;

-- Check distinct order statuses
SELECT DISTINCT STATUS FROM sales_data;

-- 1. Total Revenue, Orders, Avg Order Value
SELECT 
    ROUND(SUM(SALES), 2) AS total_revenue,
    COUNT(DISTINCT ORDERNUMBER) AS total_orders,
    ROUND(AVG(SALES), 2) AS avg_order_value
FROM sales_data
WHERE STATUS = 'Shipped';

-- 2. Revenue by Year
SELECT 
    YEAR_ID,
    ROUND(SUM(SALES), 2) AS revenue
FROM sales_data
WHERE STATUS = 'Shipped'
GROUP BY YEAR_ID
ORDER BY YEAR_ID;

-- 3. Revenue by Product Line
SELECT 
    PRODUCTLINE,
    ROUND(SUM(SALES), 2) AS revenue
FROM sales_data
WHERE STATUS = 'Shipped'
GROUP BY PRODUCTLINE
ORDER BY revenue DESC;

-- 4. Revenue by Country
SELECT 
    COUNTRY,
    ROUND(SUM(SALES), 2) AS revenue
FROM sales_data
WHERE STATUS = 'Shipped'
GROUP BY COUNTRY
ORDER BY revenue DESC;

-- 5. Revenue by Deal Size
SELECT 
    DEALSIZE,
    ROUND(SUM(SALES), 2) AS revenue,
    COUNT(DISTINCT ORDERNUMBER) AS total_orders
FROM sales_data
WHERE STATUS = 'Shipped'
GROUP BY DEALSIZE
ORDER BY revenue DESC;