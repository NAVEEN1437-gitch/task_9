-- 1. Monthly Revenue and Order Volume
SELECT 
    YEAR(OrderDate) AS year,
    MONTH(OrderDate) AS month,
    DATE_FORMAT(OrderDate, '%Y-%m') AS month_year,
    SUM(TotalPrice) AS total_revenue,
    COUNT(DISTINCT OrderID) AS total_orders
FROM product_retail_sales
GROUP BY YEAR(OrderDate), MONTH(OrderDate), DATE_FORMAT(OrderDate, '%Y-%m')
ORDER BY year, month;

-- 2. Filter for a specific year (example: 2023)
SELECT 
    MONTH(OrderDate) AS month,
    DATE_FORMAT(OrderDate, '%M-%Y') AS month_year,
    SUM(TotalPrice) AS total_revenue,
    COUNT(DISTINCT OrderID) AS total_orders
FROM product_retail_sales
WHERE YEAR(OrderDate) = 2023
GROUP BY MONTH(OrderDate), DATE_FORMAT(OrderDate, '%M-%Y')
ORDER BY month;

-- 3. Identify Top-Performing Months by Revenue
SELECT 
    DATE_FORMAT(OrderDate, '%Y-%m') AS month_year,
    SUM(TotalPrice) AS total_revenue,
    COUNT(DISTINCT OrderID) AS total_orders
FROM product_retail_sales
GROUP BY DATE_FORMAT(OrderDate, '%Y-%m')
ORDER BY total_revenue DESC
LIMIT 5;
