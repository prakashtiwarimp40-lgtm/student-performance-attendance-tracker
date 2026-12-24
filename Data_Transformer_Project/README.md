# Data Transformer – Corporate Data Analysis System

## Project Overview
**Project:** Data Transformer  
**DBMS:** MySQL 8.0+  
**Type:** Advanced SQL practical project

This project models customer information, sales transactions, and employee performance data. It demonstrates joins, subqueries, date and string functions, window functions, and CASE expressions.

## Database Tables

### Customers
| Column | Type | Description |
|---|---|---|
| CustomerID | INT | Primary key |
| FirstName | VARCHAR(60) | Customer first name |
| LastName | VARCHAR(60) | Customer last name |
| Email | VARCHAR(150) | Unique email |
| RegistrationDate | DATE | Registration date |

### Orders
| Column | Type | Description |
|---|---|---|
| OrderID | INT | Primary key |
| CustomerID | INT | Foreign key referencing Customers |
| OrderDate | DATE | Order date |
| TotalAmount | DECIMAL(12,2) | Transaction amount |

### Employees
| Column | Type | Description |
|---|---|---|
| EmployeeID | INT | Primary key |
| FirstName | VARCHAR(60) | Employee first name |
| LastName | VARCHAR(60) | Employee last name |
| Department | VARCHAR(80) | Department |
| HireDate | DATE | Hiring date |
| Salary | DECIMAL(12,2) | Employee salary |

One customer can place many orders. `Orders.CustomerID` references `Customers.CustomerID`. Employees are stored separately for salary analysis.

## SQL Concepts Covered
- INNER JOIN, LEFT JOIN, RIGHT JOIN, and FULL OUTER JOIN equivalent
- Subqueries and average calculations
- YEAR, MONTH, MONTHNAME, DATEDIFF, CURDATE, DATE_FORMAT
- CONCAT, REPLACE, UPPER, LOWER, TRIM
- Window functions: SUM() OVER() and RANK()
- CASE expressions for discount and salary categories

## Requirements
- MySQL Server 8.0 or later
- MySQL Workbench or another MySQL-compatible SQL client

## How to Run
1. Start MySQL Server.
2. Open MySQL Workbench and connect to your server.
3. Open `Data_Transformer_Project.sql`.
4. Execute the complete script.
5. Refresh Schemas and open the `DataTransformer` database.
6. Run individual query sections to inspect the results.

**Warning:** The script drops and recreates the `Orders`, `Employees`, and `Customers` tables. Re-running it deletes existing data in those tables. Back up important data first.

## Assignment Queries Included

### Joins
1. INNER JOIN – orders with matching customer details.
2. LEFT JOIN – all customers and their orders, if any.
3. RIGHT JOIN – all orders and corresponding customers, if any.
4. FULL OUTER JOIN equivalent – all customers and all orders.

### Subqueries
5. Customers with orders greater than the average order amount.
6. Employees with salaries above the average salary.

### Date and String Functions
7. Extract year and month from OrderDate.
8. Calculate days between OrderDate and current date.
9. Format dates as `DD-MMM-YYYY`.
10. Concatenate employee first and last names.
11. Replace `John` with `Jonathan`.
12. Convert first names to uppercase and last names to lowercase.
13. Trim leading and trailing spaces from Email.

### Window Functions
14. Calculate a running total of order amounts.
15. Rank orders by TotalAmount using RANK().

### CASE Expressions
16. Apply 10% discount above 1000, 5% above 500, otherwise 0%.
17. Categorize employee salaries as High, Medium, or Low.

## Important Notes
- Extra sample records are included to make the queries useful; some customers intentionally have no orders.
- MySQL does not support native `FULL OUTER JOIN`. The SQL script emulates it using LEFT JOIN and RIGHT JOIN combined with UNION.
- Salary thresholds are examples: High is 70,000 or more; Medium is 50,000 to below 70,000; Low is below 50,000.
- Discount conditions follow the assignment: greater than 1,000 receives 10%, greater than 500 receives 5%, otherwise 0%.
- Running totals are ordered by OrderDate and OrderID.

## Project Files
- `Data_Transformer_Project.sql` – database creation, tables, sample data, and assignment queries.
- `README.md` – project overview and execution instructions.

## Conclusion
Data Transformer demonstrates how SQL can join, transform, rank, and summarize relational data for business reporting and analysis.

**Red & White Skill Education**  
*Shaping Skills for Scaling Higher*
