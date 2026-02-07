RETAIL SALES ANALYTICS & BUSINESS INTELLIGENCE PROJECT
======================================================

PROJECT OVERVIEW
----------------
This project focuses on transforming raw retail sales data into meaningful business insights using Python, MySQL, and Power BI.
The goal was to clean, analyze, model, and visualize sales data to help stakeholders understand revenue trends, customer behavior, and product performance.

------------------------------------------------------

PROBLEM STATEMENT
-----------------
Retail businesses often struggle with:
- Unstructured and inconsistent raw sales data
- Lack of centralized data storage
- Difficulty tracking KPIs like revenue, orders, and customer value
- No clear visibility into product and customer performance

This project solves these challenges by building an end-to-end data analytics pipeline.

------------------------------------------------------

TECH STACK
----------
Python  - Data cleaning, preprocessing, EDA, KPI analysis, forecasting
MySQL   - Data warehousing, schema design, structured storage
Power BI - Interactive dashboards and business reporting

------------------------------------------------------

PROJECT WORKFLOW
----------------

1) Data Cleaning & Preparation (Python)
   - Removed duplicates and null values
   - Standardized column formats (dates, currency, categories)
   - Created new calculated fields like Revenue
   - Performed Exploratory Data Analysis (EDA)

2) Database Design (MySQL)
   - Created structured schemas for sales analytics
   - Designed fact and dimension tables:
       Fact Table: fact_sales
       Dimension Tables: dim_customers, dim_products, dim_date, dim_country
   - Loaded cleaned data into MySQL for structured querying

3) Data Analysis & KPI Building
   Key KPIs developed:
   - Total Revenue
   - Total Orders
   - Total Customers
   - Average Order Value (AOV)
   - Customer Lifetime Value

4) Power BI Dashboards
   Two interactive dashboards were created:

   A) Sales Performance Overview
      - Monthly revenue trends
      - Revenue vs Orders comparison
      - Country-wise sales performance
      - Top products by revenue

   B) Customer & Product Analysis
      - Top customers by revenue
      - Top products by quantity sold
      - Geographic sales distribution

------------------------------------------------------

KEY INSIGHTS
------------
- Identified best-selling products and top-performing regions
- Found seasonal revenue patterns
- Discovered high-value customer segments
- Analyzed relationship between order volume and revenue

------------------------------------------------------

BUSINESS IMPACT
---------------
This project helps decision-makers:
- Monitor sales KPIs in real time
- Identify growth opportunities
- Optimize inventory and marketing strategies
- Improve customer targeting

------------------------------------------------------

PROJECT FILES
-------------
- Data Cleaning Notebook (Python)
- EDA & KPI Analysis Notebook
- Forecasting Notebook
- MySQL Schema & Queries
- Power BI Dashboards

------------------------------------------------------

AUTHOR
------
Shaibaj Shaikh
Retail Sales Analytics Project
