
-- 1. Total Revenue
SELECT
    SUM(total) AS total_revenue
FROM orders;


-- 2. Total Orders
SELECT
    COUNT(DISTINCT order_id) AS total_orders
FROM orders;


-- 3. Average Order Value
SELECT
    SUM(total) / COUNT(DISTINCT order_id) AS average_order_value
FROM orders;


-- 4. Monthly Revenue
SELECT
    YEAR(order_date) AS sales_year,
    MONTH(order_date) AS sales_month,
    SUM(total) AS monthly_revenue
FROM orders
GROUP BY
    YEAR(order_date),
    MONTH(order_date)
ORDER BY
    sales_year,
    sales_month;


-- 5. Top 10 Products by Revenue
SELECT
    product_name,
    SUM(quantity * price) AS product_revenue
FROM order_items
GROUP BY product_name
ORDER BY product_revenue DESC
LIMIT 10;
