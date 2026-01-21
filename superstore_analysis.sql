/* ============================================================
   Project: Superstore SQL Data Analysis
   Database: MySQL
   Description: SQL script for database creation, data validation,
                filtering, aggregation, and analysis.
   ============================================================ */


/* =========================
   1. Create Database
   ========================= */
CREATE DATABASE IF NOT EXISTS superstore;
USE superstore;


/* =========================
   2. Create Table
   ========================= */
CREATE TABLE IF NOT EXISTS item_details (
    row_id INT,
    order_id VARCHAR(255),
    order_date DATE,
    ship_date DATE,
    ship_mode VARCHAR(255),
    customer_id VARCHAR(20),
    customer_name VARCHAR(50),
    segment VARCHAR(255),
    country VARCHAR(80),
    city VARCHAR(100),
    state VARCHAR(100),
    postal_code VARCHAR(20),
    region VARCHAR(50),
    product_id VARCHAR(100),
    category VARCHAR(255),
    sub_category VARCHAR(100),
    product_name VARCHAR(255),
    sales DECIMAL(10,2),
    quantity INT,
    discount DECIMAL(10,4),
    profit DECIMAL(10,2)
);


/* =========================
   3. Verify Table Creation
   ========================= */
SHOW TABLES;


/* =========================
   4. Data Validation
   ========================= */

/* View sample records */
SELECT * 
FROM item_details;

/* Verify record count */
SELECT COUNT(*) AS total_records
FROM item_details;


/* =========================
   5. Filtering & Sorting
   ========================= */

/* Technology category sorted by highest sales */
SELECT *
FROM item_details
WHERE category = 'Technology'
ORDER BY sales DESC;


/* =========================
   6. Aggregation & Grouping
   ========================= */

/* Sales and profit summary by category and region */
SELECT 
    category,
    region,
    SUM(sales) AS total_sales,
    AVG(profit) AS average_profit,
    COUNT(*) AS total_orders
FROM item_details
GROUP BY category, region
ORDER BY category;


/* =========================
   7. HAVING Clause
   ========================= */

/* Categories with total sales greater than 100000 */
SELECT 
    category,
    SUM(sales) AS total_sales
FROM item_details
GROUP BY category
HAVING SUM(sales) > 100000;


/* =========================
   8. Date Range Filtering
   ========================= */

/* Orders placed between 2014 and 2016 */
SELECT *
FROM item_details
WHERE order_date BETWEEN '2014-01-01' AND '2016-01-01';


/* =========================
   9. Pattern Matching (LIKE)
   ========================= */

/* Orders between 2014 and 2016 for customers whose names start with 'A' */
SELECT *
FROM item_details
WHERE order_date BETWEEN '2014-01-01' AND '2016-01-01'
  AND customer_name LIKE 'A%';


/* =========================
   End of Script
   ========================= */
