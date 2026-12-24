# DATA DIGGER – E-COMMERCE SQL PROJECT

## 1. Project Overview

**Project Name:** Data Digger  
**Database Management System:** MySQL 8.0+  
**Project Type:** Practical SQL Database Project

Data Digger is a practical SQL project that demonstrates how to create and manage a relational database for an e-commerce store. It provides hands-on practice with table creation, relationships, data insertion, CRUD operations, filtering, sorting, joins, and aggregate functions.

## 2. Project Objectives

- Create and manage a MySQL database.
- Design four related tables for an e-commerce store.
- Define primary keys and foreign keys.
- Insert and retrieve sample records.
- Perform insert, update, delete, and select operations.
- Practice SQL clauses and aggregate functions.
- Retrieve useful information about customers, orders, products, and sales.

## 3. Database Structure

The project creates a database named `DataDigger` with the following four tables:

### Customers

| Column | Data type | Description |
|---|---|---|
| CustomerID | INT, AUTO_INCREMENT | Primary key |
| Name | VARCHAR(100) | Customer name |
| Email | VARCHAR(150) | Customer email; unique |
| Address | VARCHAR(255) | Customer address |

### Orders

| Column | Data type | Description |
|---|---|---|
| OrderID | INT, AUTO_INCREMENT | Primary key |
| CustomerID | INT | Foreign key referencing Customers |
| OrderDate | DATE | Date of order |
| TotalAmount | DECIMAL(12,2) | Total order amount |

### Products

| Column | Data type | Description |
|---|---|---|
| ProductID | INT, AUTO_INCREMENT | Primary key |
| ProductName | VARCHAR(120) | Product name |
| Price | DECIMAL(10,2) | Product price |
| Stock | INT | Available stock quantity |

### OrderDetails

| Column | Data type | Description |
|---|---|---|
| OrderDetailID | INT, AUTO_INCREMENT | Primary key |
| OrderID | INT | Foreign key referencing Orders |
| ProductID | INT | Foreign key referencing Products |
| Quantity | INT | Quantity ordered |
| SubTotal | DECIMAL(12,2) | Subtotal for the detail row |

## 4. Table Relationships

- One customer can place many orders.
- Each order belongs to one customer.
- One order can contain multiple order-detail records.
- Each order-detail record refers to one product.
- A product can appear in multiple order-detail records.

**Relationship summary:**

`Customers (1) ---- (Many) Orders`

`Orders (1) ---- (Many) OrderDetails`

`Products (1) ---- (Many) OrderDetails`

## 5. SQL Concepts Used

- `CREATE DATABASE` and `CREATE TABLE`
- Primary keys and foreign keys
- `INSERT`, `SELECT`, `UPDATE`, and `DELETE`
- `WHERE`, `ORDER BY`, and `BETWEEN`
- `JOIN` and `GROUP BY`
- `SUM()`, `AVG()`, `MAX()`, `MIN()`, and `COUNT()`
- `LIMIT`
- Date filtering with `CURDATE()` and `INTERVAL`

## 6. Requirements

- MySQL Server 8.0 or later
- MySQL Workbench or another MySQL-compatible SQL client

## 7. How to Run the Project

1. Install and start MySQL Server.
2. Open MySQL Workbench and connect to your MySQL server.
3. Open the file `Data_Digger_Ecommerce_Project.sql`.
4. Review the script, then execute it.
5. Refresh the Schemas panel.
6. Select the `DataDigger` database and inspect the four tables.
7. Run individual queries to view and test their results.

The script creates the database if it does not exist, then drops and recreates the four project tables before inserting sample data. **Running it again will erase and recreate data in those four tables.** Back up any data you need before rerunning it.

## 8. Queries Included

### Customers
- Insert at least five sample customers.
- Retrieve all customer details.
- Update a customer's address.
- Delete a customer using CustomerID.
- Display customers named Alice.

### Orders
- Insert at least five sample orders.
- Retrieve all orders.
- Retrieve orders for a specific customer.
- Update an order's total amount.
- Delete an order using OrderID.
- Retrieve orders placed in the last 30 days.
- Find the highest, lowest, and average order amount.

### Products
- Insert at least five sample products.
- Retrieve products in descending order of price.
- Update a product's price.
- Delete a product if it is out of stock and not referenced by an order detail.
- Retrieve products priced between ₹500 and ₹2000.
- Find the highest and lowest product prices.

### OrderDetails
- Insert at least five sample order-detail records.
- Retrieve all order details.
- Retrieve details for a specific order.
- Calculate total revenue using `SUM()`.
- Find the top three most ordered products.
- Count order-detail records for a specific product using `COUNT()`.

## 9. Important Notes

- The sample order dates are generated relative to the date the SQL script is executed.
- The customer deletion statement is commented out. If enabled, deleting a customer also deletes that customer's orders and related order details because of `ON DELETE CASCADE`.
- The order deletion statement is commented out. Deleting an order also deletes its order-detail records.
- Product deletion is restricted when the product is referenced by an order detail. The supplied delete query removes only out-of-stock products that are not referenced.
- The revenue query totals `OrderDetails.SubTotal`. The sample data is illustrative and the order totals are entered separately.
- The project uses sample data for learning and demonstration; it is not intended as a production e-commerce system.

## 10. Project Files

- `Data_Digger_Ecommerce_Project.sql` – SQL script containing database creation, table definitions, sample data, and assignment queries.
- `README.md` – Project overview, database structure, requirements, and execution instructions.

## 11. Conclusion

The Data Digger project demonstrates the fundamentals of relational database management using MySQL. By working with customers, orders, products, and order details, students gain practical experience in SQL queries, table relationships, CRUD operations, and aggregate functions.

---

**Project:** Data Digger – E-Commerce SQL Project  
**Tagline:** Shaping Skills for Scaling Higher
