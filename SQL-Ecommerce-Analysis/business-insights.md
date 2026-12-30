# E-commerce Sales Analysis – Business Insights

## Project Overview
This project analyzes e-commerce sales data using MySQL 8.0 to identify revenue trends, customer spending patterns, product performance, and business opportunities.

## Key Business Metrics

| KPI | Result |
|---|---:|
| Total Revenue | ₹156,000 |
| Total Orders | 5 |
| Average Order Value | ₹31,200 |

## Key Findings

### 1. Monthly Revenue Performance
- January revenue: ₹84,000
- February revenue: ₹17,000
- March revenue: ₹55,000
- March revenue recovered by ₹38,000 compared with February, but remained below January's performance.

### 2. Customer Performance
- Rahul generated ₹61,000 in revenue.
- Sneha generated ₹55,000 in revenue.
- These customers represent important high-value customer segments.

### 3. Product Performance
- Laptop is the leading revenue-generating product.
- Mobile is another major contributor.
- Electronics generates more revenue than Accessories.

### 4. Customer Segmentation
Customers were classified into High Value, Medium Value, and Low Value segments using SQL CASE WHEN.

### 5. Revenue Growth Analysis
CTEs and the LAG() window function were used to calculate month-over-month revenue changes and growth percentages.

## Business Recommendations

1. Focus on retaining high-value customers through targeted loyalty campaigns.
2. Investigate the February revenue decline and identify the reasons.
3. Promote top-performing products to improve revenue.
4. Develop marketing campaigns for lower-performing product categories.
5. Monitor monthly revenue trends to identify growth opportunities.

## Tools and Technologies
- MySQL 8.0
- SQL
- DB Fiddle
- GitHub

## Skills Demonstrated
- Data querying and manipulation
- Joins and aggregations
- Subqueries and CTEs
- CASE WHEN statements
- Window functions (LAG)
- Business analysis and insight generation
