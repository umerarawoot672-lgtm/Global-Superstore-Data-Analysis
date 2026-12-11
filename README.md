# Global-Superstore-Data-Analysis(SQL)

## Project Overview
This project analyzes the Global Superstore dataset using SQL. I wrote queries to answer real business questions about sales, profit, customers, products and regions. A second table, customer_details, was added to practice joining tables and working with relational data.

## Objective
- Apply SQL on a real-world retail dataset
- Analyze sales and profit performance
- Understand customer behavior and top-performing products and regions
- Work with multiple tables using joins and window functions

## Tools & Technologies
- *SQL (MySQL)*: querying and data analysis
- *MySQL Workbench*: writing and running queries
- *CSV files*: source datasets

## Dataset
- *superstore*: Global Superstore sales data with order, customer, product, region, sales, profit and discount details. Customer ID is unique per customer.
- *customer_details*: customer contact table with Customer ID, Customer Name, Phone_Number and Email (500 rows). It is linked to the superstore table using Customer ID.

## Work Done
1. Imported both datasets into MySQL and created the tables
2. Used ALTER TABLE to modify table structure
3. Wrote queries on sales and profit analysis, customer analysis and product and region performance
4. Used `JOIN`s to combine superstore and customer_details
5. Applied aggregate functions, GROUP BY, HAVING, ORDER BY and subqueries
6. Used window functions such as RANK and ROW_NUMBER for ranking and comparisons

## SQL Concepts Covered
- Filtering and sorting (WHERE, ORDER BY, LIMIT)
- Aggregate functions (SUM, AVG, COUNT, MAX, MIN)
- GROUP BY and HAVING
- INNER JOIN and LEFT JOIN
- Subqueries
- Window functions
- ALTER TABLE

## Files in this Repository
- SQL Queries.sql: all SQL queries
- superstore.csv: main dataset
- customer_details.csv: customer contact dataset

## Conclusion
This project strengthened my SQL skills through hands-on analysis of a retail dataset. From basic queries to joins and window functions, it shows how SQL can turn raw sales data into useful business insights.


