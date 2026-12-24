# SQL-PowerBI-Data-Analysis
Data Analysis project using SQL Server and Power BI, including data exploration, SQL queries, and interactive dashboard visualization.
Bakery Cafe – Data Analysis Project
# Bakery Cafe - Data Analysis Project

An end-to-end data analysis project on a bakery cafe dataset. The data was explored and queried in SQL Server, then modeled and visualized in an interactive Power BI dashboard.

## Project Overview

The goal of this project was to take a raw relational dataset and turn it into something a business owner could act on: understand how the branches are performing, where the revenue comes from, and who the most valuable customers are.

## Tools

- SQL Server
- T-SQL
- Power BI
- DAX

## Repository Structure

```
bakery_cafe_queries.sql      -- all SQL queries and views used in the project
bakery_cafe_dashboard.pbix   -- Power BI dashboard file
screenshots/                 -- dashboard page previews
README.md
```

## What I Did

### 1. SQL Server

- Explored 6 tables (orders, order items, products, customers, branches, employees) to understand the schema, grain, and data quality issues.
- Wrote 38 queries covering filtering and sorting, aggregation with GROUP BY and HAVING, joins, subqueries, CASE WHEN logic, CTEs, window functions, and LAG/LEAD.
- Built 4 reusable views that feed the dashboard:
  - `vw_sales_detail` - order-level detail joined with product, customer, branch and date attributes
  - `vw_monthly_kpis` - monthly revenue, orders, customers and AOV
  - `vw_customer_360` - one row per customer with revenue, order count, recency and segment
  - `vw_branch_performance` - revenue and order metrics per branch

### 2. Power BI

- Connected to the SQL Server views in Import mode.
- Built a Date table and defined the relationships with the fact views.
- Created DAX measures including Total Revenue, Total Orders, Customers, AOV, YoY %, and VIP Revenue %.
- Designed 3 dashboard pages:
  - **Executive Overview** - revenue KPIs, monthly trend, revenue by branch, channel and city
  - **Menu & Timing** - revenue by category and product, orders by hour and by weekday
  - **Customers** - customer segments, average spend, VIP share, and top customers

## Key Insights

- Total revenue is **6.36M** across **34K orders** from **2K customers**, with an average order value of **187**.
- Revenue is concentrated: the top two branches generate close to half of the total (**838K** and **742K**), while the lowest branch makes **238K**.
- **Pastries** are the highest-revenue category (**1.73M**), followed by Hot Drinks and Bread.
- Orders peak in the late morning and early afternoon, and **Friday** is the busiest day of the week.
- **VIP** customers are a small share of the customer base but generate **22.8%** of revenue.

## Recommendations

- Build a retention plan around VIP customers, since a small group drives a large share of revenue.
- Align staffing and stock with the morning and early-afternoon peaks.
- Review the lowest-performing branch to understand whether the gap is traffic, product mix, or operations.

## Screenshots

### Executive Overview
![Executive Overview](screenshots/executive-overview.png)

### Menu & Timing
![Menu & Timing](screenshots/menu-and-timing.png)

### Customers
![Customers](screenshots/customers.png)

## Author

**Tasneem Ali**
Aspiring Data Analyst
