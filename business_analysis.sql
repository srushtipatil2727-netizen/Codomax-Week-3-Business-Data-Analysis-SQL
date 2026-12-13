
-- ==========================================
-- CODOMAX INTERNSHIP - WEEK 3
-- BUSINESS DATA ANALYSIS USING SQL
-- ==========================================

-- 1. Create and select database

CREATE DATABASE IF NOT EXISTS Codomax;

USE Codomax;


-- 2. Create Customers Table

CREATE TABLE IF NOT EXISTS Customers (
    Customer_ID INT PRIMARY KEY,
    Customer_Name VARCHAR(100),
    City VARCHAR(50),
    Region VARCHAR(50)
);


-- 3. Create Products Table

CREATE TABLE IF NOT EXISTS Products (
    Product_ID INT PRIMARY KEY,
    Product_Name VARCHAR(100),
    Category VARCHAR(50),
    Price DECIMAL(10,2)
);


-- 4. Create Orders Table

CREATE TABLE IF NOT EXISTS Orders (
    Order_ID INT PRIMARY KEY,
    Customer_ID INT,
    Product_ID INT,
    Quantity INT,
    Order_Date DATE,
    FOREIGN KEY (Customer_ID)
        REFERENCES Customers(Customer_ID),
    FOREIGN KEY (Product_ID)
        REFERENCES Products(Product_ID)
);


-- 5. Insert Customers Data

INSERT IGNORE INTO Customers VALUES
(1, 'Rahul Patil', 'Kolhapur', 'West'),
(2, 'Priya Sharma', 'Pune', 'West'),
(3, 'Amit Kumar', 'Mumbai', 'West'),
(4, 'Sneha Joshi', 'Nashik', 'North'),
(5, 'Rohan Desai', 'Sangli', 'West');


-- 6. Insert Products Data

INSERT IGNORE INTO Products VALUES
(101, 'Laptop', 'Electronics', 50000),
(102, 'Mobile', 'Electronics', 20000),
(103, 'Tablet', 'Electronics', 15000),
(104, 'Headphones', 'Accessories', 2000),
(105, 'Keyboard', 'Accessories', 1000);


-- 7. Insert Orders Data

INSERT IGNORE INTO Orders VALUES
(1001, 1, 101, 1, '2026-01-05'),
(1002, 2, 102, 2, '2026-01-10'),
(1003, 3, 103, 1, '2026-02-03'),
(1004, 1, 104, 2, '2026-02-15'),
(1005, 4, 101, 1, '2026-03-01'),
(1006, 5, 105, 3, '2026-03-12'),
(1007, 2, 101, 1, '2026-03-20'),
(1008, 3, 102, 2, '2026-04-05'),
(1009, 4, 104, 1, '2026-04-15'),
(1010, 5, 103, 2, '2026-04-25');


-- 8. Display All Tables

SHOW TABLES;


-- 9. Display Customer Records

SELECT * FROM Customers;


-- 10. Display Product Records

SELECT * FROM Products;


-- 11. Display Order Records

SELECT * FROM Orders;


-- 12. WHERE Clause

SELECT *
FROM Products
WHERE Price > 10000;


-- 13. ORDER BY Clause

SELECT *
FROM Products
ORDER BY Price DESC;


-- 14. GROUP BY - Orders by Customer

SELECT
    Customer_ID,
    COUNT(Order_ID) AS Total_Orders
FROM Orders
GROUP BY Customer_ID;


-- 15. Aggregate Functions

SELECT
    SUM(Quantity) AS Total_Quantity,
    COUNT(*) AS Total_Orders,
    AVG(Quantity) AS Average_Quantity,
    MAX(Quantity) AS Maximum_Quantity,
    MIN(Quantity) AS Minimum_Quantity
FROM Orders;


-- 16. JOIN - Customer Order Details

SELECT
    Orders.Order_ID,
    Customers.Customer_Name,
    Products.Product_Name,
    Orders.Quantity,
    Products.Price,
    (Orders.Quantity * Products.Price) AS Total_Amount,
    Orders.Order_Date
FROM Orders
INNER JOIN Customers
    ON Orders.Customer_ID = Customers.Customer_ID
INNER JOIN Products
    ON Orders.Product_ID = Products.Product_ID;


-- 17. Total Business Sales

SELECT
    SUM(Orders.Quantity * Products.Price) AS Total_Sales
FROM Orders
INNER JOIN Products
    ON Orders.Product_ID = Products.Product_ID;


-- 18. Sales by Product

SELECT
    Products.Product_Name,
    SUM(Orders.Quantity) AS Units_Sold,
    SUM(Orders.Quantity * Products.Price) AS Total_Sales
FROM Orders
INNER JOIN Products
    ON Orders.Product_ID = Products.Product_ID
GROUP BY Products.Product_ID, Products.Product_Name
ORDER BY Total_Sales DESC;


-- 19. Sales by Customer

SELECT
    Customers.Customer_Name,
    SUM(Orders.Quantity * Products.Price) AS Total_Purchase
FROM Orders
INNER JOIN Customers
    ON Orders.Customer_ID = Customers.Customer_ID
INNER JOIN Products
    ON Orders.Product_ID = Products.Product_ID
GROUP BY Customers.Customer_ID, Customers.Customer_Name
ORDER BY Total_Purchase DESC;


-- 20. Sales by Region

SELECT
    Customers.Region,
    SUM(Orders.Quantity * Products.Price) AS Regional_Sales
FROM Orders
INNER JOIN Customers
    ON Orders.Customer_ID = Customers.Customer_ID
INNER JOIN Products
    ON Orders.Product_ID = Products.Product_ID
GROUP BY Customers.Region
ORDER BY Regional_Sales DESC;


-- 21. Monthly Sales Analysis

SELECT
    DATE_FORMAT(Orders.Order_Date, '%Y-%m') AS Sales_Month,
    SUM(Orders.Quantity * Products.Price) AS Monthly_Sales
FROM Orders
INNER JOIN Products
    ON Orders.Product_ID = Products.Product_ID
GROUP BY DATE_FORMAT(Orders.Order_Date, '%Y-%m')
ORDER BY Sales_Month;


-- 22. Best Selling Product

SELECT
    Products.Product_Name,
    SUM(Orders.Quantity) AS Total_Units_Sold
FROM Orders
INNER JOIN Products
    ON Orders.Product_ID = Products.Product_ID
GROUP BY Products.Product_ID, Products.Product_Name
ORDER BY Total_Units_Sold DESC
LIMIT 1;


-- 23. Final Business Summary

SELECT
    COUNT(DISTINCT Orders.Customer_ID) AS Total_Customers,
    COUNT(Orders.Order_ID) AS Total_Orders,
    SUM(Orders.Quantity) AS Total_Units_Sold,
    SUM(Orders.Quantity * Products.Price) AS Total_Revenue
FROM Orders
INNER JOIN Products
    ON Orders.Product_ID = Products.Product_ID;


-- END OF PROJECT
