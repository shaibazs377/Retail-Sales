-- ============================================
-- RETAIL ANALYTICS DATA WAREHOUSE - FINAL SCRIPT
-- ============================================

-- 1. RENAME RAW TABLE TO STAGING
RENAME TABLE sales TO staging_sales;

-- 2. CREATE DATA WAREHOUSE DATABASE
CREATE DATABASE analytics_dw;
USE analytics_dw;

-- 3. CREATE FACT TABLE
CREATE TABLE fact_sales ENGINE=InnoDB AS
SELECT
    Invoice AS invoice_id,
    DATE(InvoiceDate) AS order_date,
    StockCode AS product_id,
    Customer_ID AS customer_id,
    Country AS country,
    Quantity,
    Price,
    TotalSales AS revenue
FROM assignment.staging_sales;

-- 4. CREATE DIMENSION TABLES

-- Customers
CREATE TABLE dim_customers ENGINE=InnoDB AS
SELECT
    customer_id,
    MAX(country) AS country
FROM fact_sales
GROUP BY customer_id;

-- Products
CREATE TABLE dim_products ENGINE=InnoDB AS
SELECT
    StockCode AS product_id,
    MAX(Description) AS description
FROM assignment.staging_sales
GROUP BY StockCode;

-- Countries
CREATE TABLE dim_country ENGINE=InnoDB AS
SELECT DISTINCT country FROM fact_sales;

-- Date Dimension
CREATE TABLE dim_date ENGINE=InnoDB AS
SELECT DISTINCT
    DATE(InvoiceDate) AS full_date,
    InvoiceYear AS year,
    InvoiceMonth AS month,
    YearMonth
FROM assignment.staging_sales;

-- 5. FIX DATA TYPES
ALTER TABLE fact_sales
MODIFY product_id VARCHAR(20),
MODIFY customer_id VARCHAR(20),
MODIFY country VARCHAR(100);

ALTER TABLE dim_customers MODIFY customer_id VARCHAR(20);
ALTER TABLE dim_products MODIFY product_id VARCHAR(20);
ALTER TABLE dim_country MODIFY country VARCHAR(100);

-- 6. ADD PRIMARY KEYS
ALTER TABLE dim_customers ADD PRIMARY KEY (customer_id);
ALTER TABLE dim_products ADD PRIMARY KEY (product_id);
ALTER TABLE dim_country ADD PRIMARY KEY (country);
ALTER TABLE dim_date ADD PRIMARY KEY (full_date);

-- 7. ADD FOREIGN KEYS
ALTER TABLE fact_sales
ADD CONSTRAINT fk_customer
FOREIGN KEY (customer_id)
REFERENCES dim_customers(customer_id),
ADD CONSTRAINT fk_product
FOREIGN KEY (product_id)
REFERENCES dim_products(product_id);

-- 8. ADD INDEXES
CREATE INDEX idx_sales_date ON fact_sales(order_date);
CREATE INDEX idx_sales_customer ON fact_sales(customer_id);
CREATE INDEX idx_sales_product ON fact_sales(product_id);

-- 9. KPI QUERIES
SELECT SUM(revenue) AS total_revenue FROM fact_sales;

SELECT
    YEAR(order_date) AS year,
    MONTH(order_date) AS month,
    SUM(revenue) AS monthly_revenue
FROM fact_sales
GROUP BY year, month
ORDER BY year, month;

SELECT
    product_id,
    SUM(revenue) AS total_revenue
FROM fact_sales
GROUP BY product_id
ORDER BY total_revenue DESC
LIMIT 10;

SELECT
    country,
    SUM(revenue) AS country_revenue
FROM fact_sales
GROUP BY country
ORDER BY country_revenue DESC;

-- 10. BI VIEWS
CREATE VIEW vw_monthly_revenue AS
SELECT DATE_FORMAT(order_date, '%Y-%m') AS month,
       SUM(revenue) AS revenue
FROM fact_sales
GROUP BY month;

CREATE VIEW vw_top_customers AS
SELECT customer_id,
       SUM(revenue) AS lifetime_value
FROM fact_sales
GROUP BY customer_id;

CREATE VIEW vw_country_sales AS
SELECT country,
       SUM(revenue) AS revenue
FROM fact_sales
GROUP BY country;

-- 11. ADVANCED ANALYTICS
SELECT order_date,
       SUM(revenue) AS daily_revenue,
       SUM(SUM(revenue)) OVER (ORDER BY order_date) AS running_total
FROM fact_sales
GROUP BY order_date;

SELECT order_date,
       SUM(revenue) AS daily_revenue,
       AVG(SUM(revenue)) OVER (
           ORDER BY order_date
           ROWS BETWEEN 6 PRECEDING AND CURRENT ROW
       ) AS moving_avg_7d
FROM fact_sales
GROUP BY order_date;

-- 12. FORECAST TABLE
CREATE TABLE sales_forecast (
    forecast_date DATE,
    predicted_revenue DECIMAL(12,2)
);

SELECT
    f.forecast_date,
    f.predicted_revenue,
    COALESCE(SUM(s.revenue),0) AS actual_revenue
FROM sales_forecast f
LEFT JOIN fact_sales s
    ON f.forecast_date = s.order_date
GROUP BY f.forecast_date, f.predicted_revenue;
