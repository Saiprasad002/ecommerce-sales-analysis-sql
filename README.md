# E-Commerce Sales Analysis Using SQL

## Project Overview
This project analyzes an online retail business using SQL and SQLite. The objective is to explore sales performance, customer purchasing behaviour, product demand, monthly trends, and data quality.

The analysis uses SQL queries to extract meaningful business insights from a large e-commerce transaction dataset.

## Dataset
- **Dataset:** Online Retail Dataset
- **Source:** [UCI Machine Learning Repository](https://archive.ics.uci.edu/dataset/352/online+retail)
- **Total Records:** 541,909
- **Total Columns:** 8
- **Date Range:** December 2010 – December 2011
- **Countries:** 38

### Dataset Columns
- InvoiceNo
- StockCode
- Description
- Quantity
- InvoiceDate
- UnitPrice
- CustomerID
- Country

## Tools and Technologies
- SQL
- SQLite
- Python (Pandas – Excel to CSV conversion)
- VS Code

## Analysis Performed
1. Total revenue and transaction analysis
2. Unique customer and country analysis
3. Top countries by sales revenue
4. Top-selling products by quantity
5. Monthly sales performance
6. Top customers by revenue
7. Average order value analysis
8. Customer repeat-purchase analysis
9. Sales by day of the week
10. Sales by hour
11. Data quality checks for missing values, cancellations, negative quantities, and invalid prices
12. Duplicate record investigation

## Key Findings

- **Total transaction records:** 541,909
- **Unique customers:** 4,373
- **Countries served:** 38
- **Raw calculated revenue:** £9,747,747.93
- **Positive-quantity sales revenue:** £10,666,684.54
- **Top revenue country:** United Kingdom
- **Busiest sales month:** November 2011
- **Busiest sales day:** Thursday
- **Busiest shopping hour:** 12 PM
- **Top-selling product by quantity:** PAPER CRAFT, LITTLE BIRDIE
- **Most frequent customer:** Customer ID 12748, with 209 orders

## Data Quality Checks

The analysis identified:
- 135,080 records with missing Customer IDs
- 1,454 records with missing product descriptions
- 10,624 records with negative quantities
- 2,517 records with zero or negative unit prices
- 9,288 cancelled transaction records

For relevant sales and customer analyses, cancelled invoices and records with non-positive quantities or prices were excluded using SQL filters. The original dataset was preserved.

**Note:** The dataset ends on December 9, 2011, so December represents a partial month. Revenue figures are calculated from the transaction records and are not audited financial statements.

## Project Files

- `analysis_queries.sql` – SQL queries used for the analysis.
- `.gitignore` – Files excluded from GitHub.
- `README.md` – Project documentation.

The original Excel dataset, CSV file, and SQLite database are kept locally and excluded from the GitHub repository.

## Conclusion

This project provided practical experience in SQL-based data analysis, data quality investigation, aggregation, filtering, grouping, and extracting business insights from a large retail dataset.