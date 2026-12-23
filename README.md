# BharatCart – E-Commerce Sales & Business Performance Analysis

## Project Overview

BharatCart is an end-to-end E-Commerce Data Analytics project developed to analyze business performance using Microsoft Excel, MySQL and Power BI.

The project focuses on transforming raw e-commerce data into meaningful business insights through data cleaning, SQL analysis, data modeling, KPI development and interactive dashboard visualization.

The main objective is to understand sales performance, profitability, customer purchasing behavior, product performance, payment transactions, returns and delivery operations.

## Tools & Technologies

- **Microsoft Excel:** Data cleaning, data validation, PivotTables and exploratory analysis.
- **MySQL:** Database creation, data importing, SQL queries and business analysis.
- **Power BI:** Data modeling, DAX calculations, KPI development and interactive dashboards.
- **SQL:** Data retrieval, aggregation, filtering and analytical queries.
- **DAX:** Business metrics and performance calculations.

## Dataset Information

The project contains six interconnected datasets with 21,458 total records.

| Dataset | Records | Description |
|---|---:|---|
| Customers | 2,012 | Customer details and loyalty information |
| Products | 250 | Product information and categories |
| Orders | 5,015 | Order and delivery information |
| Order Items | 8,768 | Product quantities, pricing and revenue |
| Payments | 5,000 | Payment transaction details |
| Returns | 413 | Product return and refund information |
| **Total** | **21,458** | **Six datasets** |

## Project Objectives

1. Analyze overall sales and revenue performance.
2. Calculate total profit and profit margin.
3. Identify top-performing product categories.
4. Analyze sales performance across different regions.
5. Understand customer purchasing and repeat purchase behavior.
6. Evaluate customer loyalty tier performance.
7. Analyze payment success and refund performance.
8. Evaluate delivery performance and on-time delivery.
9. Identify data-quality issues and improve data consistency.
10. Build interactive dashboards for business decision-making.

## Data Cleaning & Preparation

Performed data-quality checks and preparation using Microsoft Excel.

Key issues identified:

| Data Quality Issue | Records Identified |
|---|---:|
| Duplicate customer IDs | 12 |
| Duplicate order IDs | 15 |
| Duplicate item IDs | 25 |
| Missing customer emails | 35 |
| Missing customer phone numbers | 18 |
| Missing product brands | 8 |
| Missing shipping cities | 12 |
| Missing promised delivery dates | 15 |
| Missing discount percentages | 20 |
| Zero-quantity records | 8 |
| Negative selling prices | 7 |
| Missing payment statuses | 12 |

Additional cleaning activities:
- Standardized inconsistent text formatting and unnecessary spaces.
- Identified duplicate records and checked them before removal.
- Validated missing and abnormal transactional values.
- Preserved missing values instead of automatically replacing them with zero.
- Flagged suspicious negative prices and quantities for investigation.

## MySQL Database & SQL Analysis

Imported the cleaned datasets into MySQL and performed SQL-based analysis.

Key SQL activities:
- Database and table creation.
- Data importing and validation.
- Primary key and foreign key relationships.
- INNER JOIN and LEFT JOIN operations.
- GROUP BY and aggregate functions.
- WHERE and HAVING conditions.
- Subqueries and analytical queries.
- Sales and customer performance analysis.

## Power BI Data Modeling

Created relationships between six datasets to support accurate business analysis.

Main relationships:
- Customers → Orders
- Products → Order Items
- Orders → Order Items
- Orders → Payments
- Orders → Returns

Created a separate Date table and an Order Date column to support time-based reporting.

Developed DAX measures for business KPIs and interactive reporting.

## Key Performance Indicators (DAX Measures)

### Sales Performance
- Total Revenue
- Total Cost
- Total Profit
- Profit Margin %
- Average Order Value
- Total Discount

### Order Performance
- Total Orders
- Delivered Orders
- Cancelled Orders
- Returned Orders
- In Transit Orders
- Delivery Success Rate %
- Cancellation Rate %

### Customer Performance
- Total Customers
- Active Customers
- Average Revenue Per Customer
- Repeat Customers
- Repeat Customer Rate %

### Product Performance
- Total Products
- Units Sold
- Average Selling Price
- Average Discount %

### Payment Performance
- Total Payment Amount
- Successful Payments
- Payment Success Rate %

### Return Performance
- Total Returns
- Total Refund Amount
- Refunded Returns
- Return Rate %

### Delivery Performance
- Average Delivery Days
- On-Time Delivered Orders
- On-Time Delivery Rate %

## Power BI Dashboard Pages
### Page 1: Executive Sales Overview
### Page 2: Customer & Product Analysis
### Page 3: Operations & Payments


## Business Questions Addressed

1. How much revenue and profit does the business generate?
2. Which product categories contribute most to sales?
3. Which regions generate the highest revenue?
4. How many customers make repeat purchases?
5. Which customer loyalty tiers perform better?
6. What percentage of orders are successfully delivered?
7. What is the payment success rate?
8. How many products are returned?
9. What is the average delivery duration?
10. How effectively does the business deliver orders on time?

## Key Learning Outcomes

- Practical experience working with relational datasets.
- Improved Excel data cleaning and PivotTable skills.
- Hands-on experience with MySQL and SQL queries.
- Understanding of data modeling and table relationships.
- Experience creating DAX measures and business KPIs.
- Development of interactive Power BI dashboards.
- Understanding how to identify and handle real-world data-quality problems.

## Repository Structure

```text
BharatCart-Ecommerce-Analytics/
│
├── Dataset/
│   ├── customers.csv
│   ├── products.csv
│   ├── orders.csv
│   ├── order_items.csv
│   ├── payments.csv
│   └── returns.csv
│
├── Excel/
│   └── BharatCart_Analysis.xlsx
│
├── SQL/
│   ├── database_creation.sql
│   ├── data_cleaning.sql
│   └── business_analysis.sql
│
├── PowerBI/
│   └── BharatCart_Dashboard.pbix
│
├── Screenshots/
│   ├── executive_sales_overview.png
│   ├── customer_product_analysis.png
│   └── operations_payments.png
│
└── README.md
```

## Conclusion

This project demonstrates an end-to-end data analytics workflow, starting from raw data preparation and database management to business analysis and interactive visualization.

By integrating Excel, MySQL and Power BI, BharatCart provides a structured approach to analyzing e-commerce business performance and supporting data-driven decision-making.

**Project Category:** Data Analytics | E-Commerce | Business Intelligence

**Tools:** Excel | MySQL | SQL | Power BI | DAX

## Author

### Jayaprakash

Aspiring Data Analyst

Skills: Excel | MySQL | Power BI
