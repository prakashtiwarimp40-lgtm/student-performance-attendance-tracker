/*
PROJECT: DATA TRANSFORMER - CORPORATE DATA ANALYSIS SYSTEM
DBMS: MySQL 8.0+

Creates the DataTransformer database, three tables, sample records,
and all 17 assignment queries.

WARNING: Re-running this script drops and recreates the three tables.
Back up existing data before running it again.
*/

CREATE DATABASE IF NOT EXISTS DataTransformer;
USE DataTransformer;

DROP TABLE IF EXISTS Orders;
DROP TABLE IF EXISTS Employees;
DROP TABLE IF EXISTS Customers;

-- 1. CUSTOMERS TABLE
CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    FirstName VARCHAR(60) NOT NULL,
    LastName VARCHAR(60) NOT NULL,
    Email VARCHAR(150) NOT NULL UNIQUE,
    RegistrationDate DATE NOT NULL
);

-- 2. EMPLOYEES TABLE
CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY,
    FirstName VARCHAR(60) NOT NULL,
    LastName VARCHAR(60) NOT NULL,
    Department VARCHAR(80) NOT NULL,
    HireDate DATE NOT NULL,
    Salary DECIMAL(12,2) NOT NULL,
    CHECK (Salary >= 0)
);

-- 3. ORDERS TABLE
CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT NOT NULL,
    OrderDate DATE NOT NULL,
    TotalAmount DECIMAL(12,2) NOT NULL,
    CHECK (TotalAmount >= 0),
    CONSTRAINT fk_orders_customers
        FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
        ON UPDATE CASCADE ON DELETE RESTRICT
);

-- SAMPLE DATA: CUSTOMERS
INSERT INTO Customers VALUES
(1, 'John', 'Doe', 'john.doe@email.com', '2022-03-15'),
(2, 'Jane', 'Smith', 'jane.smith@email.com', '2021-11-02'),
(3, 'Robert', 'Brown', 'robert.brown@email.com', '2023-01-10'),
(4, 'Emily', 'Davis', 'emily.davis@email.com', '2023-05-22'),
(5, 'Michael', 'Wilson', 'michael.w@email.com', '2024-02-18'),
(6, 'Olivia', 'Taylor', 'olivia.t@email.com', '2024-06-01');

-- SAMPLE DATA: EMPLOYEES
INSERT INTO Employees VALUES
(1, 'Mark', 'Johnson', 'Sales', '2020-01-15', 50000.00),
(2, 'Susan', 'Lee', 'HR', '2021-03-20', 55000.00),
(3, 'David', 'Miller', 'IT', '2019-07-10', 72000.00),
(4, 'Linda', 'Garcia', 'Finance', '2022-09-05', 48000.00),
(5, 'James', 'Wilson', 'Sales', '2018-11-12', 85000.00),
(6, 'Sophia', 'Anderson', 'Marketing', '2023-04-17', 62000.00);

-- SAMPLE DATA: ORDERS
-- Extra records are included for useful join and analysis results.
INSERT INTO Orders VALUES
(101, 1, '2023-07-01', 150.50),
(102, 2, '2023-07-03', 200.75),
(103, 1, '2023-08-14', 1250.00),
(104, 3, '2024-01-20', 875.25),
(105, 4, '2024-03-11', 520.00),
(106, 2, '2024-06-25', 2100.00),
(107, 5, '2025-02-08', 340.00);

-- =========================================================
-- 4. JOIN QUERIES
-- =========================================================

-- 4.1 INNER JOIN: orders with matching customer details
SELECT o.OrderID, c.CustomerID,
       CONCAT(c.FirstName, ' ', c.LastName) AS CustomerName,
       c.Email, o.OrderDate, o.TotalAmount
FROM Orders o
INNER JOIN Customers c ON o.CustomerID = c.CustomerID
ORDER BY o.OrderID;

-- 4.2 LEFT JOIN: all customers and their orders, if any
SELECT c.CustomerID,
       CONCAT(c.FirstName, ' ', c.LastName) AS CustomerName,
       o.OrderID, o.OrderDate, o.TotalAmount
FROM Customers c
LEFT JOIN Orders o ON c.CustomerID = o.CustomerID
ORDER BY c.CustomerID, o.OrderDate;

-- 4.3 RIGHT JOIN: all orders and corresponding customers, if any
SELECT o.OrderID, o.OrderDate, o.TotalAmount, c.CustomerID,
       CONCAT(c.FirstName, ' ', c.LastName) AS CustomerName
FROM Customers c
RIGHT JOIN Orders o ON c.CustomerID = o.CustomerID
ORDER BY o.OrderID;

-- 4.4 FULL OUTER JOIN equivalent.
-- MySQL has no native FULL OUTER JOIN; combine LEFT and RIGHT JOIN.
SELECT c.CustomerID,
       CONCAT(c.FirstName, ' ', c.LastName) AS CustomerName,
       o.OrderID, o.OrderDate, o.TotalAmount
FROM Customers c
LEFT JOIN Orders o ON c.CustomerID = o.CustomerID
UNION
SELECT c.CustomerID,
       CONCAT(c.FirstName, ' ', c.LastName) AS CustomerName,
       o.OrderID, o.OrderDate, o.TotalAmount
FROM Customers c
RIGHT JOIN Orders o ON c.CustomerID = o.CustomerID
ORDER BY CustomerID, OrderID;

-- =========================================================
-- 5. SUBQUERIES
-- =========================================================

-- 5.1 Customers who have placed orders worth more than average order amount
SELECT c.CustomerID, c.FirstName, c.LastName, o.OrderID, o.TotalAmount
FROM Customers c
JOIN Orders o ON c.CustomerID = o.CustomerID
WHERE o.TotalAmount > (SELECT AVG(TotalAmount) FROM Orders)
ORDER BY o.TotalAmount DESC;

-- 5.2 Employees whose salary is above average salary
SELECT EmployeeID, FirstName, LastName, Department, Salary
FROM Employees
WHERE Salary > (SELECT AVG(Salary) FROM Employees)
ORDER BY Salary DESC;

-- =========================================================
-- 6. DATE AND STRING FUNCTIONS
-- =========================================================

-- 6.1 Extract year and month from OrderDate
SELECT OrderID, OrderDate,
       YEAR(OrderDate) AS OrderYear,
       MONTH(OrderDate) AS OrderMonth,
       MONTHNAME(OrderDate) AS OrderMonthName
FROM Orders
ORDER BY OrderDate;

-- 6.2 Days between OrderDate and current date
SELECT OrderID, OrderDate,
       DATEDIFF(CURDATE(), OrderDate) AS DaysSinceOrder
FROM Orders
ORDER BY OrderDate;

-- 6.3 Format OrderDate as DD-MMM-YYYY
SELECT OrderID, OrderDate,
       UPPER(DATE_FORMAT(OrderDate, '%d-%b-%Y')) AS FormattedOrderDate
FROM Orders
ORDER BY OrderDate;

-- 6.4 Concatenate employee first and last names
SELECT EmployeeID,
       CONCAT(FirstName, ' ', LastName) AS FullName
FROM Employees;

-- 6.5 Replace John with Jonathan
SELECT CustomerID, FirstName,
       REPLACE(FirstName, 'John', 'Jonathan') AS UpdatedFirstName
FROM Customers
WHERE FirstName = 'John';

-- 6.6 FirstName uppercase and LastName lowercase
SELECT EmployeeID,
       UPPER(FirstName) AS FirstNameUppercase,
       LOWER(LastName) AS LastNameLowercase
FROM Employees;

-- 6.7 Remove leading and trailing spaces from Email
SELECT CustomerID, Email AS OriginalEmail,
       TRIM(Email) AS TrimmedEmail
FROM Customers;

-- =========================================================
-- 7. WINDOW FUNCTIONS
-- =========================================================

-- 7.1 Running total of order amounts
SELECT OrderID, CustomerID, OrderDate, TotalAmount,
       SUM(TotalAmount) OVER (
           ORDER BY OrderDate, OrderID
           ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
       ) AS RunningTotal
FROM Orders
ORDER BY OrderDate, OrderID;

-- 7.2 Rank orders by TotalAmount (largest amount gets rank 1)
SELECT OrderID, CustomerID, TotalAmount,
       RANK() OVER (ORDER BY TotalAmount DESC) AS OrderRank
FROM Orders
ORDER BY OrderRank, OrderID;

-- =========================================================
-- 8. CASE EXPRESSIONS
-- =========================================================

-- 8.1 Discount: >1000 = 10%; >500 = 5%; otherwise 0%
SELECT OrderID, TotalAmount,
       CASE
           WHEN TotalAmount > 1000 THEN '10% Discount'
           WHEN TotalAmount > 500 THEN '5% Discount'
           ELSE '0% Discount'
       END AS DiscountCategory,
       CASE
           WHEN TotalAmount > 1000 THEN ROUND(TotalAmount * 0.10, 2)
           WHEN TotalAmount > 500 THEN ROUND(TotalAmount * 0.05, 2)
           ELSE 0.00
       END AS DiscountAmount
FROM Orders
ORDER BY OrderID;

-- 8.2 Salary category: High, Medium, or Low (example thresholds)
SELECT EmployeeID,
       CONCAT(FirstName, ' ', LastName) AS EmployeeName,
       Salary,
       CASE
           WHEN Salary >= 70000 THEN 'High'
           WHEN Salary >= 50000 THEN 'Medium'
           ELSE 'Low'
       END AS SalaryCategory
FROM Employees
ORDER BY Salary DESC;

-- =========================================================
-- 9. OPTIONAL SUMMARY REPORTS
-- =========================================================

SELECT COUNT(*) AS TotalOrders,
       SUM(TotalAmount) AS TotalSales,
       AVG(TotalAmount) AS AverageOrderAmount,
       MAX(TotalAmount) AS HighestOrderAmount,
       MIN(TotalAmount) AS LowestOrderAmount
FROM Orders;

SELECT c.CustomerID,
       CONCAT(c.FirstName, ' ', c.LastName) AS CustomerName,
       COUNT(o.OrderID) AS NumberOfOrders,
       COALESCE(SUM(o.TotalAmount), 0) AS TotalSpent
FROM Customers c
LEFT JOIN Orders o ON c.CustomerID = o.CustomerID
GROUP BY c.CustomerID, c.FirstName, c.LastName
ORDER BY TotalSpent DESC;

-- END OF DATA TRANSFORMER PROJECT
