# E-commerce Sales Analysis Using SQL

## Project Overview
An end-to-end SQL analytics project focused on analyzing e-commerce sales, customer behavior, product performance, and monthly revenue trends using MySQL 8.0.

The project demonstrates how SQL can transform raw transactional data into meaningful business insights.

## Business Objectives
- Calculate total revenue, order volume, and Average Order Value (AOV).
- Identify top-performing products and customers.
- Analyze monthly revenue trends and growth.
- Compare customer spending patterns.
- Segment customers based on their spending behavior.
- Identify high-value orders and products priced above average.

## Database Structure

The project uses four relational tables:

| Table | Description |
|---|---|
| Customers | Customer details and registration information |
| Products | Product names, categories, and prices |
| Orders | Order dates, customers, and order status |
| Order_Items | Product quantities and transaction values |

## SQL Concepts Used
- CREATE TABLE and INSERT INTO
- Primary Keys and Foreign Keys
- SELECT, WHERE and ORDER BY
- INNER JOIN and LEFT JOIN
- GROUP BY and HAVING
- Aggregate functions: SUM, COUNT, AVG
- CASE WHEN
- Subqueries
- Common Table Expressions (CTEs)
- Window functions: LAG()
- Monthly revenue and growth calculations

## Key Results

| Metric | Result |
|---|---:|
| Completed Revenue | ₹156,000 |
| Completed Orders | 5 |
| Average Order Value | ₹31,200 |
| Pending Orders | 1 |
| Pending Order Value | ₹12,000 |

All sales performance analysis uses completed orders only.

## Key Business Insights

- January recorded the highest monthly revenue at ₹84,000.
- February revenue declined to ₹17,000.
- March revenue recovered to ₹55,000, growing 223.53% month over month.
- Laptop generated the highest product revenue at ₹110,000.
- Rahul was the highest-spending customer at ₹61,000.
- Electronics contributed 94.2% of completed revenue.
- High-value customers contributed 74.4% of completed revenue.

## Tools Used
- MySQL 8.0
- DB Fiddle
- GitHub

## Project Files
- `ecommerce_analysis.sql` – SQL queries for business analysis.
- `business-insights.md` – Key findings and business recommendations.

## Business Value
This project demonstrates practical SQL skills and the ability to translate sales data into actionable insights that support business decisions.

## Author
**Mohasweta Moharana**

Power BI Developer | SQL | Data Analytics | Business Intelligence
