# SuperMart T-SQL Capstone Project

A capstone project for an Introduction to T-SQL course. I built a database for a fictional retail company, SuperMart, and wrote SQL queries to answer business questions from the sales, marketing, finance and operations teams.

## Business scenario

SuperMart is opening a new branch in Johannesburg. As a Junior Database Developer, I was asked to build a small database and produce reports to support the sales department before the system goes live.

## Database design

The database `SuperMart_Db` has two related tables.

| Table | Contents |
|---|---|
| `Customers` | Customer ID, first name, last name, country, city, phone (optional) and email |
| `Orders` | Order ID, customer ID, order date, status code, total amount |

- Both tables have primary keys.
- `Orders` is linked to `Customers` by a foreign key on `CustomerID`.
- Only the phone number can be empty. All other columns are required.
- Order status codes: **P** = Pending, **D** = Delivered, **C** = Cancelled.

The sample data has 7 customers and 10 orders placed during 2026. It includes customers with no phone number, different order amounts and statuses, and customers who have not placed any orders.

## What the project covers

| Activity | Topic | What it shows |
|---|---|---|
| 1 | Create the database | Tables, data types, primary and foreign keys |
| 2 | Populate the database | Inserting sample customers and orders |
| 3 | Basic retrieval | Customer contact report using aliases, concatenation and `COALESCE` |
| 4 | Filtering | `IN` for Gauteng customers and `BETWEEN` for first-quarter orders |
| 5 | Joins | `INNER`, `LEFT`, `RIGHT` and `FULL` joins |
| 6 | Sorting and aggregation | `ORDER BY`, `GROUP BY`, `COUNT`, `AVG`, `MAX`, `MIN`, plus date and string functions |
| 7 | Advanced queries | Subqueries, a view, a CTE and a stored procedure |
| Extra | Reliable code | `IF...ELSE` logic, transactions and `TRY...CATCH` error handling |

## Skills demonstrated

- Creating and changing tables (DDL) and adding, updating and deleting records (DML)
- Filtering with `WHERE`, `IN`, `BETWEEN`, `LIKE` and `IS NULL`
- Combining tables with joins and subqueries
- Summarising data with aggregate functions
- Using date and string functions
- Writing reusable code with views, CTEs and stored procedures
- Protecting data with transactions and error handling

## Repository contents

| File | Description |
|---|---|
| `SuperMart_Capstone.sql` | One documented script containing the database, tables, sample data, all queries, view, CTE, stored procedure, transactions and error handling |
| `README.md` | This file |

## How to run

1. Open SQL Server Management Studio (SSMS).
2. Open `SuperMart_Capstone.sql`.
3. Run the script from the top, one section at a time.
4. Check the results of each query in the output window.

## Tools

SQL Server, T-SQL, SQL Server Management Studio (SSMS), GitHub.

## Notes

- All names, emails and phone numbers in the sample data are made up.
- The script is written for SQL Server. Some functions work differently in other database systems.

## Author

**Vinoliah Molemane**
Business Intelligence and Strategic Business Analysis | South Africa

[LinkedIn](https://www.linkedin.com/in/masi-vinoliah-molemane-b14541243/) | [GitHub](https://github.com/vinoliahmolemane)
