/*
PROJECT: DATA DIGGER - E-COMMERCE STORE
DBMS: MySQL 8.0+

Run this script in MySQL Workbench or another MySQL client.
It creates a database, four related tables, sample data, and the
queries requested in the assignment.

Note:
- Customer deletion cascades to that customer's orders and order details.
- A product can be deleted only when it is out of stock and is not
  referenced by an order detail, preserving referential integrity.
*/

-- =========================================================
-- 1. DATABASE
-- =========================================================
CREATE DATABASE IF NOT EXISTS DataDigger;
USE DataDigger;

-- Drop tables in child-to-parent order so the script can be rerun.
DROP TABLE IF EXISTS OrderDetails;
DROP TABLE IF EXISTS Orders;
DROP TABLE IF EXISTS Products;
DROP TABLE IF EXISTS Customers;

-- =========================================================
-- 2. TABLE CREATION
-- =========================================================

CREATE TABLE Customers (
    CustomerID INT AUTO_INCREMENT PRIMARY KEY,
    Name       VARCHAR(100) NOT NULL,
    Email      VARCHAR(150) NOT NULL UNIQUE,
    Address    VARCHAR(255)
);

CREATE TABLE Products (
    ProductID   INT AUTO_INCREMENT PRIMARY KEY,
    ProductName VARCHAR(120) NOT NULL,
    Price       DECIMAL(10,2) NOT NULL,
    Stock       INT NOT NULL DEFAULT 0,
    CHECK (Price >= 0),
    CHECK (Stock >= 0)
);

CREATE TABLE Orders (
    OrderID    INT AUTO_INCREMENT PRIMARY KEY,
    CustomerID INT NOT NULL,
    OrderDate  DATE NOT NULL,
    TotalAmount DECIMAL(12,2) NOT NULL DEFAULT 0,
    CHECK (TotalAmount >= 0),
    CONSTRAINT fk_orders_customers
        FOREIGN KEY (CustomerID)
        REFERENCES Customers(CustomerID)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

CREATE TABLE OrderDetails (
    OrderDetailID INT AUTO_INCREMENT PRIMARY KEY,
    OrderID       INT NOT NULL,
    ProductID     INT NOT NULL,
    Quantity      INT NOT NULL,
    SubTotal      DECIMAL(12,2) NOT NULL,
    CHECK (Quantity > 0),
    CHECK (SubTotal >= 0),
    CONSTRAINT fk_details_orders
        FOREIGN KEY (OrderID)
        REFERENCES Orders(OrderID)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT fk_details_products
        FOREIGN KEY (ProductID)
        REFERENCES Products(ProductID)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

-- =========================================================
-- 3. INSERT SAMPLE DATA
-- =========================================================

-- Customers: at least 5 records
INSERT INTO Customers (Name, Email, Address) VALUES
('Alice',  'alice@example.com',  'Adajan, Surat'),
('Rahul',  'rahul@example.com',  'Vesu, Surat'),
('Priya',  'priya@example.com',  'City Light, Surat'),
('Amit',   'amit@example.com',   'Varachha, Surat'),
('Neha',   'neha@example.com',   'Piplod, Surat');

-- Products: at least 5 records
INSERT INTO Products (ProductName, Price, Stock) VALUES
('Laptop',       55000.00, 10),
('Smartphone',   18000.00, 25),
('Headphones',    1500.00, 40),
('Keyboard',       800.00, 30),
('Office Chair',  4500.00, 0);

-- Orders: at least 5 records
-- Dates are relative to the day the script is run.
INSERT INTO Orders (CustomerID, OrderDate, TotalAmount) VALUES
(1, CURDATE() - INTERVAL 2 DAY, 56500.00),
(2, CURDATE() - INTERVAL 5 DAY, 18800.00),
(3, CURDATE() - INTERVAL 12 DAY,  2300.00),
(4, CURDATE() - INTERVAL 40 DAY, 55000.00),
(5, CURDATE() - INTERVAL 1 DAY,  4500.00);

-- OrderDetails: at least 5 records
INSERT INTO OrderDetails (OrderID, ProductID, Quantity, SubTotal) VALUES
(1, 1, 1, 55000.00),
(1, 3, 1,  1500.00),
(2, 2, 1, 18000.00),
(2, 4, 1,   800.00),
(3, 3, 1,  1500.00),
(3, 4, 1,   800.00),
(4, 1, 1, 55000.00),
(5, 5, 1,  4500.00);

-- =========================================================
-- 4. CUSTOMERS TABLE - REQUIRED QUERIES
-- =========================================================

-- 4.1 Retrieve all customer details.
SELECT * FROM Customers;

-- 4.2 Update a customer's address.
UPDATE Customers
SET Address = 'Pal, Surat'
WHERE CustomerID = 1;

-- 4.3 Display customers whose name is Alice.
SELECT *
FROM Customers
WHERE Name = 'Alice';

-- 4.4 Delete a customer using CustomerID.
-- WARNING: With the configured cascade, this also deletes that
-- customer's orders and their order details.
-- Uncomment to execute:
-- DELETE FROM Customers WHERE CustomerID = 5;

-- =========================================================
-- 5. ORDERS TABLE - REQUIRED QUERIES
-- =========================================================

-- 5.1 Retrieve all orders.
SELECT * FROM Orders;

-- 5.2 Retrieve orders made by a specific customer.
SELECT *
FROM Orders
WHERE CustomerID = 1;

-- 5.3 Update an order's total amount.
UPDATE Orders
SET TotalAmount = 57000.00
WHERE OrderID = 1;

-- 5.4 Delete an order using OrderID.
-- Its order-detail rows are deleted automatically.
-- Uncomment to execute:
-- DELETE FROM Orders WHERE OrderID = 5;

-- 5.5 Retrieve orders placed in the last 30 days.
SELECT *
FROM Orders
WHERE OrderDate >= CURDATE() - INTERVAL 30 DAY
  AND OrderDate <= CURDATE()
ORDER BY OrderDate DESC;

-- 5.6 Highest, lowest, and average order amount.
SELECT
    MAX(TotalAmount) AS HighestOrderAmount,
    MIN(TotalAmount) AS LowestOrderAmount,
    AVG(TotalAmount) AS AverageOrderAmount
FROM Orders;

-- =========================================================
-- 6. PRODUCTS TABLE - REQUIRED QUERIES
-- =========================================================

-- 6.1 Retrieve all products.
SELECT * FROM Products;

-- 6.2 Retrieve products sorted by price in descending order.
SELECT *
FROM Products
ORDER BY Price DESC;

-- 6.3 Update the price of a specific product.
UPDATE Products
SET Price = 1600.00
WHERE ProductID = 3;

-- 6.4 Delete a product if it is out of stock and not used
-- in any order detail. This avoids breaking foreign keys.
DELETE FROM Products
WHERE Stock = 0
  AND NOT EXISTS (
      SELECT 1
      FROM OrderDetails
      WHERE OrderDetails.ProductID = Products.ProductID
  );

-- 6.5 Retrieve products whose price is between ₹500 and ₹2000.
SELECT *
FROM Products
WHERE Price BETWEEN 500 AND 2000;

-- 6.6 Retrieve the most expensive and cheapest product prices.
SELECT
    MAX(Price) AS MostExpensivePrice,
    MIN(Price) AS CheapestPrice
FROM Products;

-- =========================================================
-- 7. ORDERDETAILS TABLE - REQUIRED QUERIES
-- =========================================================

-- 7.1 Retrieve all order details.
SELECT * FROM OrderDetails;

-- 7.2 Retrieve all order details for a specific order.
SELECT *
FROM OrderDetails
WHERE OrderID = 1;

-- 7.3 Calculate total revenue generated from all order details.
SELECT SUM(SubTotal) AS TotalRevenue
FROM OrderDetails;

-- 7.4 Retrieve the top 3 most ordered products by total quantity.
SELECT
    p.ProductID,
    p.ProductName,
    SUM(od.Quantity) AS TotalQuantityOrdered
FROM OrderDetails AS od
JOIN Products AS p
    ON p.ProductID = od.ProductID
GROUP BY p.ProductID, p.ProductName
ORDER BY TotalQuantityOrdered DESC
LIMIT 3;

-- 7.5 Count how many order-detail records include a specific product.
-- Change 3 to the ProductID you want to check.
SELECT
    ProductID,
    COUNT(*) AS TimesSold
FROM OrderDetails
WHERE ProductID = 3
GROUP BY ProductID;

-- =========================================================
-- 8. OPTIONAL JOIN: CUSTOMER ORDER REPORT
-- =========================================================
SELECT
    c.CustomerID,
    c.Name AS CustomerName,
    o.OrderID,
    o.OrderDate,
    o.TotalAmount
FROM Customers AS c
JOIN Orders AS o
    ON o.CustomerID = c.CustomerID
ORDER BY o.OrderDate DESC;

-- =========================================================
-- END OF DATA DIGGER PROJECT
-- =========================================================
