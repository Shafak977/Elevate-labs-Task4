# Elevate-labs-Task4
📘 Chinook SQL Join Analysis – README
📌 Project Overview

This project demonstrates how to load and analyze the Chinook dataset using SQL joins to answer real business questions.
The focus is on customers, orders, products, and categories, ensuring correct primary key and foreign key relationships, and using JOIN operations to extract insights.

1️⃣ Dataset Loading & Table Design

The Chinook dataset was loaded into a SQL database with the following tables:

Tables Used

customers

orders

products

categories

Primary & Foreign Key Mapping

customers.customer_id → Primary Key

orders.order_id → Primary Key

orders.customer_id → Foreign Key → customers.customer_id

products.product_id → Primary Key

products.category_id → Foreign Key → categories.category_id

order_items.order_id → Foreign Key → orders.order_id

order_items.product_id → Foreign Key → products.product_id

This structure ensures data integrity and supports meaningful join operations.

2️⃣ INNER JOIN: Orders with Customers

An INNER JOIN was used to combine orders with customer details.

Purpose

To view which customers placed orders

To validate that order counts match between tables

Validation

Order counts from the orders table matched the joined result

Confirms no missing or duplicate records after join

3️⃣ LEFT JOIN: Customers With No Orders

A LEFT JOIN was performed between customers and orders.

Purpose

To identify customers who never placed any orders

These customers are important for marketing and retention strategies

Result

Customers where orders.order_id IS NULL were identified as inactive users

4️⃣ Revenue per Product (Orders + Products)

A join between orders, order_items, and products was performed.

Calculation
revenue = quantity × unit_price

Purpose

Calculate total revenue per product

Identify high-performing SKUs

5️⃣ Category-wise Revenue Distribution

Products were joined with categories and order data.

Purpose

Aggregate revenue by category

Support product strategy and portfolio decisions

6️⃣ Filtering with WHERE Clause

Conditions were applied on joined tables using WHERE.

Example Business Questions

Sales in a specific region

Sales between two dates

Revenue for a specific category or product

This allows flexible, real-world analysis.

7️⃣ Use of Aliases

Clear aliases were used throughout all queries for readability:

Table	Alias
customers	c
orders	o
products	p
categories	cat
order_items	oi

This improves scalability and professionalism of SQL queries.

8️⃣ Exporting Results & Business Insights
Export

Final joined query results were exported to CSV format

Used for reporting and visualization

Business Insights (Example)

Top 3 products contribute a significant percentage of total revenue, indicating revenue concentration.

Certain customer segments have never placed orders, representing an opportunity for targeted marketing campaigns.

A small number of categories generate most of the revenue, suggesting focus areas for inventory and promotions.

9️⃣ SQL File Organization

All final working queries were stored in a single SQL file:

📄 chinook_analysis.sql

Contents

Table creation statements

Join queries

Aggregation queries

Filtering queries

Inline comments explaining logic

This ensures:

Reproducibility

Easy review

Professional documentation

✅ Conclusion

This project demonstrates effective use of SQL JOINs, filtering, aggregation, and exports to analyze business data.
The Chinook dataset serves as a strong example of how relational databases support decision-making through structured queries.
