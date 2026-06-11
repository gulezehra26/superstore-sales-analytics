-- PHASE 12: DASHBOARD ANALYTICS TABLES
-- Project: Superstore Sales Analytics System

-- 1. Sales Summary Table

DROP TABLE IF EXISTS sales_summary;

CREATE TABLE sales_summary AS
SELECT
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    COUNT(DISTINCT order_key) AS total_orders,
    COUNT(DISTINCT customer_key) AS total_customers,
    ROUND((SUM(profit) / SUM(sales)) * 100, 2) AS profit_margin_pct
FROM fact_sales;


-- 2. Category Summary Table

DROP TABLE IF EXISTS category_summary;

CREATE TABLE category_summary AS
SELECT
    p.category,
    ROUND(SUM(f.sales), 2) AS total_sales,
    ROUND(SUM(f.profit), 2) AS total_profit,
    ROUND((SUM(f.profit) / SUM(f.sales)) * 100, 2) AS profit_margin_pct
FROM fact_sales f
JOIN dim_products p
    ON f.product_key = p.product_key
GROUP BY p.category;


-- 3. Regional Summary Table

DROP TABLE IF EXISTS regional_summary;

CREATE TABLE regional_summary AS
SELECT
    l.region,
    ROUND(SUM(f.sales), 2) AS total_sales,
    ROUND(SUM(f.profit), 2) AS total_profit,
    ROUND((SUM(f.profit) / SUM(f.sales)) * 100, 2) AS profit_margin_pct
FROM fact_sales f
JOIN dim_locations l
    ON f.location_key = l.location_key
GROUP BY l.region;


-- 4. Yearly Summary Table

DROP TABLE IF EXISTS yearly_summary;

CREATE TABLE yearly_summary AS
SELECT
    o.year,
    ROUND(SUM(f.sales), 2) AS total_sales,
    ROUND(SUM(f.profit), 2) AS total_profit
FROM fact_sales f
JOIN dim_orders o
    ON f.order_key = o.order_key
GROUP BY o.year
ORDER BY o.year;


-- 5. Top Customers Table

DROP TABLE IF EXISTS top_customers;

CREATE TABLE top_customers AS
SELECT
    c.customer_name,
    c.segment,
    ROUND(SUM(f.sales), 2) AS total_sales,
    ROUND(SUM(f.profit), 2) AS total_profit
FROM fact_sales f
JOIN dim_customers c
    ON f.customer_key = c.customer_key
GROUP BY c.customer_name, c.segment
ORDER BY total_sales DESC
LIMIT 10;


-- 6. Top Products Table

DROP TABLE IF EXISTS top_products;

CREATE TABLE top_products AS
SELECT
    p.product_name,
    p.category,
    p.sub_category,
    ROUND(SUM(f.sales), 2) AS total_sales,
    ROUND(SUM(f.profit), 2) AS total_profit
FROM fact_sales f
JOIN dim_products p
    ON f.product_key = p.product_key
GROUP BY p.product_name, p.category, p.sub_category
ORDER BY total_sales DESC
LIMIT 10;