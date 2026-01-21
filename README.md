# Elevate-labs-Task4
# Superstore SQL Data Analysis

## Project Overview

This project demonstrates the use of SQL to analyze a Superstore sales dataset.
The dataset was imported from a CSV file into a MySQL database, and multiple SQL queries were executed to explore, validate, filter, aggregate, and analyze the data. Query results were also exported for reporting purposes.

---

## Tools & Technologies

* Database: **MySQL**
* Tool: **MySQL Workbench**
* Data Source: **Superstore CSV Dataset**

---

## Step 1: Database Creation

```sql
CREATE DATABASE superstore;
USE superstore;
```

**Description:**
A new database schema named `superstore` was created to store and analyze the dataset.

---

## Step 2: Table Creation

```sql
CREATE TABLE item_details (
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
```

**Description:**
The table was created with appropriate data types:

* `DATE` for date columns
* `DECIMAL` for monetary values
* `VARCHAR` for text-based fields

---

## Step 3: Data Import

The CSV dataset was imported into the table using **MySQL Workbench – Table Data Import Wizard**.
Date values were converted to `YYYY-MM-DD` format to ensure compatibility with MySQL.

---

## Step 4: Data Validation Queries

### Show Tables

```sql
SHOW TABLES;
```

**Purpose:** Confirms successful table creation.

---

### View All Records

```sql
SELECT * FROM item_details;
```

**Purpose:** Verifies that data was imported correctly.

---

### Record Count Check

```sql
SELECT COUNT(*) FROM item_details;
```

**Purpose:** Ensures the number of records matches the original CSV file.

---

## Step 5: Filtering and Sorting

### Technology Category – Sorted by Sales

```sql
SELECT *
FROM item_details
WHERE category = 'Technology'
ORDER BY sales DESC;
```

**Purpose:**
Filters products under the *Technology* category and sorts them to identify top-selling items.

---

## Step 6: Aggregation and Grouping

### Sales and Profit Summary by Category and Region

```sql
SELECT 
    SUM(sales) AS total_sales,
    AVG(profit) AS average_profit,
    COUNT(*) AS total_count,
    category,
    region
FROM item_details
GROUP BY category, region
ORDER BY category;
```

**Purpose:**
Generates summary reports using aggregation functions such as `SUM`, `AVG`, and `COUNT`.

---

## Step 7: HAVING Clause

### Categories with Total Sales Greater Than 100,000

```sql
SELECT 
    category,
    SUM(sales) AS total_sales
FROM item_details
GROUP BY category
HAVING SUM(sales) > 100000;
```

**Purpose:**
Filters grouped results to show only categories with high total sales.

---

## Step 8: Date Range Filtering (BETWEEN)

### Orders Between 2014 and 2016

```sql
SELECT *
FROM item_details
WHERE order_date BETWEEN '2014-01-01' AND '2016-01-01';
```

**Purpose:**
Retrieves records within a specific date range.

---

## Step 9: Pattern Search (LIKE)

### Orders for Customers Whose Name Starts with ‘A’

```sql
SELECT *
FROM item_details
WHERE order_date BETWEEN '2014-01-01' AND '2016-01-01'
AND customer_name LIKE 'A%';
```

**Purpose:**
Combines `BETWEEN` and `LIKE` to filter data based on date range and customer name pattern.

---

## Step 10: Exporting Results

Query results were exported into CSV files using **MySQL Workbench’s Export Resultset to CSV** feature for reporting and documentation.

---

## Deliverables

* `item_details` table with cleaned and structured data
* SQL queries saved in a `.sql` file
* Exported CSV result files
* This `README.md` file documenting all SQL operations

---

## Conclusion

This project demonstrates end-to-end SQL data handling, including database creation, data import, validation, filtering, aggregation, grouping, and exporting results. It follows a professional SQL workflow suitable for data analysis and reporting.

---

