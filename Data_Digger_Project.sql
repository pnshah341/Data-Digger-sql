-- Data Digger - E-Commerce Store Database
-- MySQL project
-- This file contains table creation, sample data and the required queries.

-- --------------------------------------------------
-- 1. Create and select database
-- --------------------------------------------------

CREATE DATABASE IF NOT EXISTS DataDigger;
USE DataDigger;

-- --------------------------------------------------
-- 2. Create Customers table
-- --------------------------------------------------

CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    Name VARCHAR(100),
    Email VARCHAR(100),
    Address VARCHAR(200)
);

-- Add sample customers
INSERT INTO Customers (CustomerID, Name, Email, Address) VALUES
(1, 'Alice', 'alice@gmail.com', 'Surat'),
(2, 'Rahul', 'rahul@gmail.com', 'Ahmedabad'),
(3, 'Neha', 'neha@gmail.com', 'Vadodara'),
(4, 'Amit', 'amit@gmail.com', 'Rajkot'),
(5, 'Alice', 'alice2@gmail.com', 'Navsari');

-- Show all customer details
SELECT * FROM Customers;
+------------+-------+------------------+-----------+
| CustomerID | Name  | Email            | Address   |
+------------+-------+------------------+-----------+
|          1 | Alice | alice@gmail.com  | Surat     |
|          2 | Rahul | rahul@gmail.com  | Ahmedabad |
|          3 | Neha  | neha@gmail.com   | Vadodara  |
|          4 | Amit  | amit@gmail.com   | Rajkot    |
|          5 | Alice | alice2@gmail.com | Navsari   |
+------------+-------+------------------+-----------+

-- Change the address of customer 2
UPDATE Customers
SET Address = 'Mumbai'
WHERE CustomerID = 2;

-- Show customers whose name is Alice
SELECT * FROM Customers
WHERE Name = 'Alice';
+------------+-------+------------------+---------+
| CustomerID | Name  | Email            | Address |
+------------+-------+------------------+---------+
|          1 | Alice | alice@gmail.com  | Surat   |
|          5 | Alice | alice2@gmail.com | Navsari |
+------------+-------+------------------+---------+

-- Delete customer 5 (this customer has no orders)
DELETE FROM Customers
WHERE CustomerID = 5;


-- --------------------------------------------------
-- 3. Create Orders table
-- --------------------------------------------------

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    OrderDate DATE,
    TotalAmount DECIMAL(10,2),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

-- Add sample orders
INSERT INTO Orders (OrderID, CustomerID, OrderDate, TotalAmount) VALUES
(101, 1, DATE_SUB(CURDATE(), INTERVAL 5 DAY), 3250.00),
(102, 2, DATE_SUB(CURDATE(), INTERVAL 12 DAY), 2500.00),
(103, 3, DATE_SUB(CURDATE(), INTERVAL 20 DAY), 2550.00),
(104, 4, DATE_SUB(CURDATE(), INTERVAL 35 DAY), 2000.00),
(105, 1, DATE_SUB(CURDATE(), INTERVAL 2 DAY), 1200.00);

-- Show all orders placed by customer 1
SELECT * FROM Orders
WHERE CustomerID = 1;

+---------+------------+------------+-------------+
| OrderID | CustomerID | OrderDate  | TotalAmount |
+---------+------------+------------+-------------+
|     101 |          1 | 2026-12-23 |     3300.00 |
+---------+------------+------------+-------------+
-- Update the total amount of order 101
UPDATE Orders
SET TotalAmount = 3300.00
WHERE OrderID = 101;

-- Delete order 105
DELETE FROM Orders
WHERE OrderID = 105;

-- Show orders placed in the last 30 days
SELECT * FROM Orders
WHERE OrderDate >= DATE_SUB(CURDATE(), INTERVAL 30 DAY);

+---------+------------+------------+-------------+
| OrderID | CustomerID | OrderDate  | TotalAmount |
+---------+------------+------------+-------------+
|     101 |          1 | 2026-12-23 |     3300.00 |
|     102 |          2 | 2026-12-16 |     2500.00 |
|     103 |          3 | 2026-12-08 |     2550.00 |
+---------+------------+------------+-------------+

-- Find highest, lowest and average order amount
SELECT
    MAX(TotalAmount) AS HighestAmount,
    MIN(TotalAmount) AS LowestAmount,
    AVG(TotalAmount) AS AverageAmount
FROM Orders;

+---------------+--------------+---------------+
| HighestAmount | LowestAmount | AverageAmount |
+---------------+--------------+---------------+
|       3300.00 |      2000.00 |   2587.500000 |
+---------------+--------------+---------------+

-- --------------------------------------------------
-- 4. Create Products table
-- --------------------------------------------------

CREATE TABLE Products (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(100),

      Price DECIMAL(10,2),
    Stock INT
);

-- Add sample products
INSERT INTO Products (ProductID, ProductName, Price, Stock) VALUES
(201, 'Keyboard', 1200.00, 25),
(202, 'Mouse', 800.00, 40),
(203, 'Monitor', 2500.00, 10),
(204, 'Headphones', 500.00, 30),
(205, 'Webcam', 1500.00, 0);

-- Show products from highest price to lowest price
SELECT * FROM Products
ORDER BY Price DESC;

+-----------+-------------+---------+-------+
| ProductID | ProductName | Price   | Stock |
+-----------+-------------+---------+-------+
|       203 | Monitor     | 2500.00 |    10 |
|       201 | Keyboard    | 1200.00 |    25 |
|       202 | Mouse       |  850.00 |    40 |
|       204 | Headphones  |  500.00 |    30 |
+-----------+-------------+---------+-------+

-- Update the price of product 202
UPDATE Products
SET Price = 850.00
WHERE ProductID = 202;

-- Delete products which are out of stock
DELETE FROM Products
WHERE Stock = 0;

-- Show products whose price is between 500 and 2000
SELECT * FROM Products
WHERE Price BETWEEN 500 AND 2000;

+-----------+-------------+---------+-------+
| ProductID | ProductName | Price   | Stock |
+-----------+-------------+---------+-------+
|       201 | Keyboard    | 1200.00 |    25 |
|       202 | Mouse       |  850.00 |    40 |
|       204 | Headphones  |  500.00 |    30 |
+-----------+-------------+---------+-------+
-- Find the most expensive and cheapest product price

SELECT
    MAX(Price) AS HighestPrice,
    MIN(Price) AS LowestPrice
FROM Products;

+--------------+-------------+
| HighestPrice | LowestPrice |
+--------------+-------------+
|      2500.00 |      500.00 |
+--------------+-------------+


-- --------------------------------------------------
-- 5. Create OrderDetails table
-- --------------------------------------------------

CREATE TABLE OrderDetails (
    OrderDetailID INT PRIMARY KEY,
    OrderID INT,
    ProductID INT,
    Quantity INT,
    SubTotal DECIMAL(10,2),
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);

-- Add sample order details
INSERT INTO OrderDetails
(OrderDetailID, OrderID, ProductID, Quantity, SubTotal) VALUES
(1, 101, 201, 2, 2400.00),
(2, 101, 202, 1, 850.00),
(3, 102, 203, 1, 2500.00),
(4, 103, 202, 3, 2550.00),
(5, 104, 204, 4, 2000.00);

-- Show all details for order 101
SELECT * FROM OrderDetails
WHERE OrderID = 101;

+---------------+---------+-----------+----------+----------+
| OrderDetailID | OrderID | ProductID | Quantity | SubTotal |
+---------------+---------+-----------+----------+----------+
|             1 |     101 |       201 |        2 |  2400.00 |
|             2 |     101 |       202 |        1 |   850.00 |
+---------------+---------+-----------+----------+----------+

-- Calculate total revenue from all order details
SELECT SUM(SubTotal) AS TotalRevenue
FROM OrderDetails;
+--------------+
| TotalRevenue |
+--------------+
|     10300.00 |
+--------------+
-- Find top 3 most ordered products
SELECT ProductID, SUM(Quantity) AS TotalQuantity
FROM OrderDetails
GROUP BY ProductID
ORDER BY TotalQuantity DESC
LIMIT 3;

+-----------+---------------+
| ProductID | TotalQuantity |
+-----------+---------------+
|       202 |             4 |
|       204 |             4 |
|       201 |             2 |
+-----------+---------------+
-- Count how many order records contain product 202
SELECT COUNT(*) AS TimesSold
FROM OrderDetails
WHERE ProductID = 202;
+-----------+
| TimesSold |
+-----------+
|         2 |
+-----------+

-- --------------------------------------------------
-- 6. Display final table data
-- --------------------------------------------------

SELECT * FROM Customers;
+------------+-------+-----------------+----------+
| CustomerID | Name  | Email           | Address  |
+------------+-------+-----------------+----------+
|          1 | Alice | alice@gmail.com | Surat    |
|          2 | Rahul | rahul@gmail.com | Mumbai   |
|          3 | Neha  | neha@gmail.com  | Vadodara |
|          4 | Amit  | amit@gmail.com  | Rajkot   |
+------------+-------+-----------------+----------+
SELECT * FROM Orders;
+---------+------------+------------+-------------+
| OrderID | CustomerID | OrderDate  | TotalAmount |
+---------+------------+------------+-------------+
|     101 |          1 | 2026-12-23 |     3300.00 |
|     102 |          2 | 2026-12-16 |     2500.00 |
|     103 |          3 | 2026-12-08 |     2550.00 |
|     104 |          4 | 2026-11-23 |     2000.00 |
+---------+------------+------------+-------------+
SELECT * FROM Products;
+-----------+-------------+---------+-------+
| ProductID | ProductName | Price   | Stock |
+-----------+-------------+---------+-------+
|       201 | Keyboard    | 1200.00 |    25 |
|       202 | Mouse       |  850.00 |    40 |
|       203 | Monitor     | 2500.00 |    10 |
|       204 | Headphones  |  500.00 |    30 |
+-----------+-------------+---------+-------+
SELECT * FROM OrderDetails;

+---------------+---------+-----------+----------+----------+
| OrderDetailID | OrderID | ProductID | Quantity | SubTotal |
+---------------+---------+-----------+----------+----------+
|             1 |     101 |       201 |        2 |  2400.00 |
|             2 |     101 |       202 |        1 |   850.00 |
|             3 |     102 |       203 |        1 |  2500.00 |
|             4 |     103 |       202 |        3 |  2550.00 |
|             5 |     104 |       204 |        4 |  2000.00 |
+---------------+---------+-----------+----------+----------+
