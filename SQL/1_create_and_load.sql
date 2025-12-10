-- 1_create_and_load.sql
-- Run these commands in MySQL Workbench

-- Create a new database for the project
CREATE DATABASE IF NOT EXISTS sales_superstore;
USE sales_superstore;

-- Create table structure for the Superstore dataset
-- Columns based on the Kaggle Superstore Sales dataset
CREATE TABLE IF NOT EXISTS superstore_raw (
    `Row ID` INT,
    `Order ID` VARCHAR(30),
    `Order Date` VARCHAR(20),
    `Ship Date` VARCHAR(20),
    `Ship Mode` VARCHAR(50),
    `Customer ID` VARCHAR(30),
    `Customer Name` VARCHAR(100),
    `Segment` VARCHAR(50),
    `Country` VARCHAR(50),
    `City` VARCHAR(50),
    `State` VARCHAR(50),
    `Postal Code` VARCHAR(20),
    `Region` VARCHAR(30),
    `Product ID` VARCHAR(50),
    `Category` VARCHAR(50),
    `Sub-Category` VARCHAR(50),
    `Product Name` VARCHAR(255),
    `Sales` DECIMAL(10,2)
);

-- NOTE:
-- After running the above, use the MySQL Workbench GUI to import the CSV:
-- 1) Right-click on the 'sales_superstore' schema → Table Data Import Wizard
-- 2) Choose: data/superstore_sales.csv
-- 3) Select table: superstore_raw
-- 4) Next → Next → Finish

-- After import, you can check:
SELECT * FROM superstore_raw LIMIT 5;
