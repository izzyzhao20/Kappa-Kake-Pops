# Kappa Kake Pops Fundraiser

This project uses SQL and SQLite to organize and analyze sales data from Kappa Phi Lambda Sorority, Inc. cake pop fundraiser at the University of Connecticut. The goal is to evaluate fundraising performance by tracking transactions, revenue, payment methods, inventory, and expenses.

## Project Contents
- [kappa_kake_pops_v2.db](kappa_kake_pops_v2.db): This is the database used in this project.
- [kappa_kake_pops_v2_db.sql](kappa_kake_pops_v2_db.sql): This is the main file in DB Browser.
- [kappa_sales_for_import.csv](kappa_sales_for_import.csv): This is a list of 107 sales. Each row shows the Customer Name, Total Amount Paid, Quantity Purchased, and Payment Method.
- [Kappa_Kake_Pops_Original.xlsx](Kappa_Kake_Pops_Original.xlsx): This is the first spreadsheet from the sale. The names have been changed to preserve privacy.
- [kappa_kake_pops_analysis_queries.sql](kappa_kake_pops_analysis_queries.sql): This file contains the SQL queries used to evaluate total revenue, total expenses, preferred payment methods, inventory, flavor amounts, and net amount raised. The file uses SQL queries and functions such as:
    - GROUP BY
    - SELECT
    - SUM()
    - COUNT()
    - ORDER BY

## Tables

The database includes tables for:

- Customers
- Products
- Expenses
- Sales

## Table Explanations

Customers includes all of the customer names. Customer_ID is the primary key. In the original file, some customers made multiple purchases. So, the UNIQUE clause is used to prevent the same customer being recorded more than once.

Products includes the price, quantity prepared, and product name. The Product_ID is the primary key. Because each flavor was sold at the same price, flavors were not recorded at the time of each sale. So, Products were not included in the Sales table. The Products table still exists in case new flavors are added in the future.

Expenses includes the item name, quantity, and price. Expense_ID is the primary key.

Sales contains the quantity purchased, total amount paid, and payment method. Sale_ID is the primary key. It contains references to the foreign key Customer_ID and Product_ID.

## Key Findings

- The fundraiser brought in **$364.12** from **107 sales** and **181 cake pops**.
- Supplies cost **$89.82**.
- **Venmo** was the most common payment method, with 67 sales. 19 sales used Zelle and 19 sales used Cash. Two sales were paid with two separate methods.
- The average quantity purchased was **1.69 cake pops**. The median quantity purchased was **1 cake pop**. The median is better for analyzing how many cake pops the average customer bought, because there were a few bulk purchases that brought up the average.
- **188 cake pops** were made: 81 vanilla, 80 chocolate, and 27 strawberry. **7 cake pops** are not accounted for.
- The net amount raised was **$274.30**.

## Additional Information

- Flavor sales were not tracked, so the number sold couldn't be sorted by flavor.
- There were 7 cake pops unaccounted for, which could have been lost, not recorded, or refunded after sales were recorded.
- Two sales have mixed payment methods, and the exact split was not recorded.

## Conclusion
This fundraiser was successful, raising $274.30 for the local philanthropy. This project demonstrates how SQL can be used to organize and analyze financial and operational performance from real-world data. However, it would be more useful if flavors were recorded at the time of the sales. Then, flavor preferences could be evaluated and applied for next time.
