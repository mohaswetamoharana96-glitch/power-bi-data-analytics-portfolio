
-- E-commerce Sales Analysis Using SQL
-- Database: MySQL 8.0

-- 1. Total Completed Revenue
SELECT
    SUM(oi.Quantity * oi.Unit_Price) AS Total_Revenue
FROM Orders o
JOIN Order_Items oi
    ON o.Order_id = oi.Order_id
WHERE o.Order_status = 'Completed';


-- 2. Total Completed Orders
SELECT
    COUNT(*) AS Total_Orders
FROM Orders
WHERE Order_status = 'Completed';


-- 3. Average Order Value (Completed Orders)
SELECT
    SUM(oi.Quantity * oi.Unit_Price) /
    COUNT(DISTINCT o.Order_id) AS Average_Order_Value
FROM Orders o
JOIN Order_Items oi
    ON o.Order_id = oi.Order_id
WHERE o.Order_status = 'Completed';


-- 4. Top 5 Products by Revenue
SELECT
    p.Product_name,
    SUM(oi.Quantity * oi.Unit_Price) AS Product_Revenue
FROM Order_Items oi
JOIN Products p
    ON oi.Product_id = p.Product_id
JOIN Orders o
    ON oi.Order_id = o.Order_id
WHERE o.Order_status = 'Completed'
GROUP BY p.Product_name
ORDER BY Product_Revenue DESC
LIMIT 5;
-- 5. Top Customers by Revenue
SELECT
    c.Customer_name,
    SUM(oi.Quantity * oi.Unit_Price) AS Customer_Revenue
FROM Customers c
JOIN Orders o
    ON c.Customer_id = o.Customer_id
JOIN Order_Items oi
    ON o.Order_id = oi.Order_id
WHERE o.Order_status = 'Completed'
GROUP BY c.Customer_id, c.Customer_name
ORDER BY Customer_Revenue DESC;


-- 6. Monthly Revenue
SELECT
    DATE_FORMAT(o.Order_date, '%Y-%m') AS Month,
    SUM(oi.Quantity * oi.Unit_Price) AS Monthly_Revenue
FROM Orders o
JOIN Order_Items oi
    ON o.Order_id = oi.Order_id
WHERE o.Order_status = 'Completed'
GROUP BY DATE_FORMAT(o.Order_date, '%Y-%m')
ORDER BY Month;


-- 7. Month-over-Month Revenue Growth
WITH Monthly_Sales AS (
    SELECT
        DATE_FORMAT(o.Order_date, '%Y-%m') AS Month,
        SUM(oi.Quantity * oi.Unit_Price) AS Revenue
    FROM Orders o
    JOIN Order_Items oi
        ON o.Order_id = oi.Order_id
    WHERE o.Order_status = 'Completed'
    GROUP BY DATE_FORMAT(o.Order_date, '%Y-%m')
)
SELECT
    Month,
    Revenue,
    LAG(Revenue) OVER (ORDER BY Month) AS Previous_Month_Revenue,
    Revenue - LAG(Revenue) OVER (ORDER BY Month) AS Revenue_Change,
    ROUND(
        (Revenue - LAG(Revenue) OVER (ORDER BY Month))
        / NULLIF(LAG(Revenue) OVER (ORDER BY Month), 0) * 100,
        2
    ) AS MoM_Growth_Percentage
FROM Monthly_Sales
ORDER BY Month;


-- 8. Revenue by Product Category
SELECT
    p.Category,
    SUM(oi.Quantity * oi.Unit_Price) AS Category_Revenue,
    SUM(oi.Quantity) AS Units_Sold
FROM Products p
JOIN Order_Items oi
    ON p.Product_id = oi.Product_id
JOIN Orders o
    ON oi.Order_id = o.Order_id
WHERE o.Order_status = 'Completed'
GROUP BY p.Category
ORDER BY Category_Revenue DESC;


-- 9. High-Value Orders (Above 20,000)
SELECT
    o.Order_id,
    SUM(oi.Quantity * oi.Unit_Price) AS Total_Order_Value
FROM Orders o
JOIN Order_Items oi
    ON o.Order_id = oi.Order_id
WHERE o.Order_status = 'Completed'
GROUP BY o.Order_id
HAVING SUM(oi.Quantity * oi.Unit_Price) > 20000
ORDER BY Total_Order_Value DESC;


-- 10. Customer Spending Segmentation
SELECT
    c.Customer_name,
    SUM(oi.Quantity * oi.Unit_Price) AS Total_Spent,
    CASE
        WHEN SUM(oi.Quantity * oi.Unit_Price) >= 50000
            THEN 'High Value'
        WHEN SUM(oi.Quantity * oi.Unit_Price) >= 20000
            THEN 'Medium Value'
        ELSE 'Low Value'
    END AS Customer_Segment
FROM Customers c
JOIN Orders o
    ON c.Customer_id = o.Customer_id
JOIN Order_Items oi
    ON o.Order_id = oi.Order_id
WHERE o.Order_status = 'Completed'
GROUP BY c.Customer_id, c.Customer_name
ORDER BY Total_Spent DESC;


-- 11. Products Priced Above Average
SELECT
    Product_name,
    Price
FROM Products
WHERE Price > (
    SELECT AVG(Price)
    FROM Products
);


-- 12. Customers Spending Above Average
SELECT
    c.Customer_name,
    SUM(oi.Quantity * oi.Unit_Price) AS Total_Spent
FROM Customers c
JOIN Orders o
    ON c.Customer_id = o.Customer_id
JOIN Order_Items oi
    ON o.Order_id = oi.Order_id
WHERE o.Order_status = 'Completed'
GROUP BY c.Customer_id, c.Customer_name
HAVING SUM(oi.Quantity * oi.Unit_Price) > (
    SELECT AVG(Customer_Total)
    FROM (
        SELECT
            SUM(oi2.Quantity * oi2.Unit_Price) AS Customer_Total
        FROM Orders o2
        JOIN Order_Items oi2
            ON o2.Order_id = oi2.Order_id
        WHERE o2.Order_status = 'Completed'
        GROUP BY o2.Customer_id
    ) AS Customer_Spending
)
ORDER BY Total_Spent DESC;

