-- 2_cleaning_and_features.sql
USE sales_superstore;

-- Create a cleaned table from the raw table
DROP TABLE IF EXISTS superstore_clean;
CREATE TABLE superstore_clean AS
SELECT
    `Row ID`                           AS row_id,
    `Order ID`                         AS order_id,
    `Order Date`                       AS order_date_str,
    `Ship Date`                        AS ship_date_str,
    `Ship Mode`                        AS ship_mode,
    `Customer ID`                      AS customer_id,
    `Customer Name`                    AS customer_name,
    `Segment`                          AS segment,
    `Country`                          AS country,
    `City`                             AS city,
    `State`                            AS state,
    `Postal Code`                      AS postal_code,
    `Region`                           AS region,
    `Product ID`                       AS product_id,
    `Category`                         AS category,
    `Sub-Category`                     AS sub_category,
    `Product Name`                     AS product_name,
    `Sales`                            AS sales
FROM superstore_raw;

-- Add proper DATE columns for order and ship dates
ALTER TABLE superstore_clean
    ADD COLUMN order_date DATE,
    ADD COLUMN ship_date DATE,
    ADD COLUMN order_year INT,
    ADD COLUMN order_month INT,
    ADD COLUMN order_day_of_week VARCHAR(15);

-- Convert string dates (format like 08/11/2017) to DATE.
-- If your CSV is already like 2017-08-11 this still works.
UPDATE superstore_clean
SET
    order_date = STR_TO_DATE(order_date_str, '%d/%m/%Y'),
    ship_date  = STR_TO_DATE(ship_date_str,  '%d/%m/%Y');

-- If the above UPDATE sets order_date to NULL (because your format is yyyy-mm-dd),
-- run this instead ONCE:
-- UPDATE superstore_clean
-- SET
--     order_date = STR_TO_DATE(order_date_str, '%Y-%m-%d'),
--     ship_date  = STR_TO_DATE(ship_date_str,  '%Y-%m-%d');

-- Remove any rows where order_date is still NULL
DELETE FROM superstore_clean
WHERE order_date IS NULL
   OR sales IS NULL;

-- Fill derived date features
UPDATE superstore_clean
SET
    order_year        = YEAR(order_date),
    order_month       = MONTH(order_date),
    order_day_of_week = DAYNAME(order_date);
