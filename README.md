# Kappa Kake Pops Fundraiser

This project uses SQL and SQLite to organize and analyze sales data from Kappa Phi Lambda Sorority, Inc. cake pop fundraiser at the University of Connecticut. The goal is to evaluate fundraising performance by tracking transactions, revenue, payment methods, inventory, and expenses.

## Project Contents
- kappa_kake_pops_v2_db.sql: This is the main file in DB Browser.
- kappa_sales_for_import.csv: This is a list of 107 sales. Each row shows the Customer Name, Total Amount Paid, Quantity Purchased, and Payment Method.
- Kappa_Kake_Pops_Original.xlsx: This is the first spreadsheet from the sale. The names have been changed to preserve privacy.
- kappa_kake_pops_analysis_queries.sql: This file contains the SQL queries used to evaluate total revenue, total expenses, preferred payment methods, inventory, flavor amounts, and net amount raised. The file uses SQL queries and functions such as:
    -SELECT
    - GROUP BY
    - SUM()
    - COUNT()
    - ORDER BY

## Tables

The database includes tables for:

Customers
Products
Expenses
Sales

## Table Explanations

Customers includes all of the customer names. Customer_ID is the primary key. In the original file, some customers made multiple purchases. So, the UNIQUE clause is used to prevent the same customer being recorded more than once.

Products includes the price, quantity prepared, and product name. The Product_ID is the primary key. Because each flavor was sold at the same price, flavors were not recorded at the time of each sale. So, Products were not included in the Sales table. The Products table still exists in case new flavors are added in the future.

Expenses includes the item name, quantity, and price. Expense_ID is the primary key.

Sales contains the quantity purchased, total amount paid, and payment method. Sale_ID is the primary key. It contains references to the foreign key Customer_ID and Product_ID.

# SQL Queries

## Key Findings

- The fundraiser brought in **$364.12** from **107 sales** and **181 cake pops**.
- Supplies cost **$89.82** (one Walmart trip), leaving **$274.30** before any refunds.
- **Venmo** was the most common payment method: 67 sales worth $216.12. Cash brought in $52.00 and Zelle brought in $74.00. Two sales were paid with two methods.
- The average sale was **$3.40**, ranging from $2 to $20.
- **188 cake pops** were made: 81 vanilla, 80 chocolate, and 27 strawberry. Each flavor sold for $2.
- **7 cake pops** are not accounted for. Two may have been refunded.

## Limitations

- Flavor sales are not tracked, so the number sold can't be split by flavor.
- The net amount does not subtract refunds, since the exact refund amount is not recorded.
- Two sales have mixed payment methods, and the exact split is unknown.

## Future Improvements

- Record the flavor for each sale.
- Record refunds in their own table.
- Keep the receipt date for each expense.
