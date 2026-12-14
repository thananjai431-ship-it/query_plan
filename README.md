# Query Plans Analysis – Level 2

## Project Overview

This project demonstrates PostgreSQL query execution plans using the `EXPLAIN ANALYZE` command.

The main objective is to understand how PostgreSQL executes SQL queries and how query performance can be analyzed and improved using indexes, joins, and execution cost analysis.

## Technologies Used

- PostgreSQL 19
- SQL
- pgAdmin 4
- GitHub

## Database Structure

This project contains four tables:

1. `qp_customers` – Stores customer information.
2. `qp_products` – Stores product information.
3. `qp_orders` – Stores customer order details.
4. `qp_order_items` – Stores order item details.

## Tasks Completed

### 1. Sequential Scan

Used `EXPLAIN ANALYZE` to understand how PostgreSQL performs a Sequential Scan when reading table records.

### 2. Index Scan

Created indexes and analyzed how PostgreSQL uses indexes to retrieve records efficiently.

### 3. Join Operations

Used INNER JOIN to combine customer and order information.

### 4. Multiple Table Joins

Joined four tables to retrieve customer, product, order, and quantity information.

### 5. Query Cost and Execution Time

Used `EXPLAIN ANALYZE` to examine query execution plans, estimated costs, actual execution time, and row information.

## Indexes Created

- `idx_qp_customers_city`
- `idx_qp_orders_customer`
- `idx_qp_orders_date`

## SQL Concepts Used

- CREATE TABLE
- INSERT INTO
- CREATE INDEX
- ANALYZE
- SELECT
- INNER JOIN
- GROUP BY
- COUNT()
- AVG()
- EXPLAIN ANALYZE

## How to Run the Project

1. Open PostgreSQL using pgAdmin 4.
2. Open the Query Tool.
3. Execute the `query_plans.sql` file.
4. Review the execution plan outputs.
5. Compare Sequential Scan, Index Scan, and Join operations.

## Learning Outcomes

- Understood PostgreSQL query execution plans.
- Learned the difference between Sequential Scan and Index Scan.
- Practiced INNER JOIN and multiple table joins.
- Learned how indexes affect query execution.
- Understood estimated query cost and actual execution time.

## Conclusion

This project helped me understand PostgreSQL query execution and performance analysis using EXPLAIN ANALYZE.

It provided practical experience with indexing, joins, query costs, and execution time in PostgreSQL.

---

**Project:** Query Plans – Level 2  
**Database:** PostgreSQL 19  
**Status:** Completed
