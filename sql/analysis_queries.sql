-- =========================================================
-- Sales Performance Dashboard
-- SQL Analysis
-- Database: sales_analysis
-- =========================================================
-- =========================================================
-- 1. Database Setup
-- =========================================================
CREATE DATABASE IF NOT EXISTS sales_analysis;

USE sales_analysis;

-- =========================================================
-- 2. Data Exploration
-- =========================================================
-- Total Records
SELECT
    COUNT(*) AS total_rows
FROM
    sales_data;

-- Preview Dataset
SELECT
    *
FROM
    sales_data
LIMIT
    5;

-- Dataset Structure
DESCRIBE sales_data;

-- =========================================================
-- 3. Data Quality Checks
-- =========================================================
-- Missing Values
SELECT
    SUM(
        CASE
            WHEN SALES IS NULL THEN 1
            ELSE 0
        END
    ) AS null_sales,
    SUM(
        CASE
            WHEN ORDERDATE IS NULL THEN 1
            ELSE 0
        END
    ) AS null_orderdate,
    SUM(
        CASE
            WHEN COUNTRY IS NULL THEN 1
            ELSE 0
        END
    ) AS null_country,
    SUM(
        CASE
            WHEN STATUS IS NULL THEN 1
            ELSE 0
        END
    ) AS null_status,
    SUM(
        CASE
            WHEN PRODUCTLINE IS NULL THEN 1
            ELSE 0
        END
    ) AS null_productline
FROM
    sales_data;

-- Order Status Distribution
SELECT DISTINCT
    STATUS
FROM
    sales_data;

-- =========================================================
-- 4. KPI Analysis
-- =========================================================
-- Total Revenue, Orders & Average Order Value
SELECT
    ROUND(SUM(SALES), 2) AS total_revenue,
    COUNT(DISTINCT ORDERNUMBER) AS total_orders,
    ROUND(AVG(SALES), 2) AS average_order_value
FROM
    sales_data
WHERE
    STATUS = 'Shipped';

-- =========================================================
-- 5. Time Analysis
-- =========================================================
-- Revenue by Year
SELECT
    YEAR_ID,
    ROUND(SUM(SALES), 2) AS revenue
FROM
    sales_data
WHERE
    STATUS = 'Shipped'
GROUP BY
    YEAR_ID
ORDER BY
    YEAR_ID;

-- Revenue by Month
SELECT
    MONTH_ID,
    ROUND(SUM(SALES), 2) AS revenue
FROM
    sales_data
WHERE
    STATUS = 'Shipped'
GROUP BY
    MONTH_ID
ORDER BY
    MONTH_ID;

-- Monthly Revenue by Year
SELECT
    YEAR_ID,
    MONTH_ID,
    ROUND(SUM(SALES), 2) AS revenue
FROM
    sales_data
WHERE
    STATUS = 'Shipped'
GROUP BY
    YEAR_ID,
    MONTH_ID
ORDER BY
    YEAR_ID,
    MONTH_ID;

-- Best Sales Month
SELECT
    MONTH_ID,
    ROUND(SUM(SALES), 2) AS revenue
FROM
    sales_data
WHERE
    STATUS = 'Shipped'
GROUP BY
    MONTH_ID
ORDER BY
    revenue DESC;

-- Quarterly Revenue
SELECT
    QTR_ID,
    ROUND(SUM(SALES), 2) AS revenue
FROM
    sales_data
WHERE
    STATUS = 'Shipped'
GROUP BY
    QTR_ID
ORDER BY
    QTR_ID;

-- =========================================================
-- 6. Product Analysis
-- =========================================================
-- Revenue by Product Line
SELECT
    PRODUCTLINE,
    ROUND(SUM(SALES), 2) AS revenue
FROM
    sales_data
WHERE
    STATUS = 'Shipped'
GROUP BY
    PRODUCTLINE
ORDER BY
    revenue DESC;

-- Top 10 Products by Revenue
SELECT
    PRODUCTCODE,
    ROUND(SUM(SALES), 2) AS revenue
FROM
    sales_data
WHERE
    STATUS = 'Shipped'
GROUP BY
    PRODUCTCODE
ORDER BY
    revenue DESC
LIMIT
    10;

-- Product Line Performance
SELECT
    PRODUCTLINE,
    COUNT(DISTINCT ORDERNUMBER) AS total_orders,
    ROUND(SUM(SALES), 2) AS revenue,
    ROUND(AVG(SALES), 2) AS average_sale
FROM
    sales_data
WHERE
    STATUS = 'Shipped'
GROUP BY
    PRODUCTLINE
ORDER BY
    revenue DESC;

-- =========================================================
-- 7. Geographic Analysis
-- =========================================================
-- Revenue by Country
SELECT
    COUNTRY,
    ROUND(SUM(SALES), 2) AS revenue
FROM
    sales_data
WHERE
    STATUS = 'Shipped'
GROUP BY
    COUNTRY
ORDER BY
    revenue DESC;

-- Revenue by Territory
SELECT
    TERRITORY,
    ROUND(SUM(SALES), 2) AS revenue
FROM
    sales_data
WHERE
    STATUS = 'Shipped'
GROUP BY
    TERRITORY
ORDER BY
    revenue DESC;

-- =========================================================
-- 8. Deal Size Analysis
-- =========================================================
-- Revenue by Deal Size
SELECT
    DEALSIZE,
    ROUND(SUM(SALES), 2) AS revenue,
    COUNT(DISTINCT ORDERNUMBER) AS total_orders
FROM
    sales_data
WHERE
    STATUS = 'Shipped'
GROUP BY
    DEALSIZE
ORDER BY
    revenue DESC;

-- =========================================================
-- 9. Customer Analysis
-- =========================================================
--Top 10 Customers
SELECT
    CUSTOMERNAME,
    ROUND(SUM(SALES), 2) AS revenue
FROM
    sales_data
WHERE
    STATUS = 'Shipped'
GROUP BY
    CUSTOMERNAME
ORDER BY
    revenue DESC
LIMIT
    10;

-- =========================================================
-- 10. Order Status Analysis
-- =========================================================
--Revenue by Status
SELECT
    STATUS,
    COUNT(*) AS total_orders,
    ROUND(SUM(SALES), 2) AS revenue
FROM
    sales_data
GROUP BY
    STATUS
ORDER BY
    total_orders DESC;

-- =========================================================
-- 11. Customer Segmentation (RFM Analysis)
-- =========================================================
SELECT
    CUSTOMERNAME,
    MAX(STR_TO_DATE (ORDERDATE, '%c/%e/%Y %H:%i')) AS last_order_date,
    DATEDIFF (
        (
            SELECT
                MAX(STR_TO_DATE (ORDERDATE, '%c/%e/%Y %H:%i'))
            FROM
                sales_data
        ),
        MAX(STR_TO_DATE (ORDERDATE, '%c/%e/%Y %H:%i'))
    ) AS recency_days,
    COUNT(DISTINCT ORDERNUMBER) AS frequency,
    ROUND(SUM(SALES), 2) AS monetary_value
FROM
    sales_data
WHERE
    STATUS = 'Shipped'
GROUP BY
    CUSTOMERNAME
ORDER BY
    monetary_value DESC;

-- =========================================================
-- Summary of Findings
-- =========================================================
-- • Total shipped revenue exceeded $9.29M.
-- • 2004 was the highest-performing year.
-- • Classic Cars generated the most revenue.
-- • USA was the highest-revenue market.
-- • Medium deal sizes contributed the largest share of revenue.
-- • Euro Shopping Channel was the top customer by revenue.