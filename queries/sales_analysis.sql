-- SQL SALES ANALYSIS PROJECT
-- Database: MyDatabase

USE MyDatabase;
GO

-- 1. View All Sales
SELECT * FROM sales;
GO

-- 2. Total Revenue
SELECT SUM(quantity * price) AS Total_Revenue
FROM sales;
GO

-- 3. Category-wise Revenue
SELECT category,
       SUM(quantity * price) AS Total_Revenue
FROM sales
GROUP BY category
ORDER BY Total_Revenue DESC;
GO

-- 4. City-wise Revenue
SELECT city,
       SUM(quantity * price) AS Total_Revenue
FROM sales
GROUP BY city
ORDER BY Total_Revenue DESC;
GO

-- 5. Product-wise Revenue
SELECT product,
       SUM(quantity) AS Total_Quantity,
       SUM(quantity * price) AS Total_Revenue
FROM sales
GROUP BY product
ORDER BY Total_Revenue DESC;
GO

-- 6. Monthly Revenue
SELECT FORMAT(order_date, 'yyyy-MM') AS Sales_Month,
       SUM(quantity * price) AS Monthly_Revenue
FROM sales
GROUP BY FORMAT(order_date, 'yyyy-MM')
ORDER BY Sales_Month;
GO