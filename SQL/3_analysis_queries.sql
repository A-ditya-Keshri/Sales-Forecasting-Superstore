-- 3_analysis_queries.sql
USE sales_superstore;

-- 1. Overall total sales
SELECT ROUND(SUM(sales), 2) AS total_sales
FROM superstore_clean;

-- 2. Year-wise total sales
SELECT order_year,
       ROUND(SUM(sales), 2) AS yearly_sales
FROM superstore_clean
GROUP BY order_year
ORDER BY order_year;

-- 3. Region-wise sales
SELECT region,
       ROUND(SUM(sales), 2) AS region_sales
FROM superstore_clean
GROUP BY region
ORDER BY region_sales DESC;

-- 4. Category-wise sales
SELECT category,
       ROUND(SUM(sales), 2) AS category_sales
FROM superstore_clean
GROUP BY category
ORDER BY category_sales DESC;

-- 5. Top 10 products by sales
SELECT product_name,
       ROUND(SUM(sales), 2) AS total_sales
FROM superstore_clean
GROUP BY product_name
ORDER BY total_sales DESC
LIMIT 10;

-- 6. Monthly sales trend (Year-Month)
SELECT
    CONCAT(order_year, '-', LPAD(order_month,2,'0')) AS year_month,
    ROUND(SUM(sales), 2) AS monthly_sales
FROM superstore_clean
GROUP BY order_year, order_month
ORDER BY order_year, order_month;

-- 7. Sales by segment and region
SELECT segment,
       region,
       ROUND(SUM(sales), 2) AS segment_region_sales
FROM superstore_clean
GROUP BY segment, region
ORDER BY segment, segment_region_sales DESC;

-- 8. Day-of-week performance
SELECT order_day_of_week,
       ROUND(SUM(sales), 2) AS total_sales
FROM superstore_clean
GROUP BY order_day_of_week
ORDER BY total_sales DESC;
