-- PHASE 11: SQL VIEWS
-- Project: Superstore Sales Analytics System

-- 1. Sales Summary View

CREATE OR REPLACE VIEW vw_sales_summary AS
SELECT
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    COUNT(DISTINCT order_key) AS total_orders,
    COUNT(DISTINCT customer_key) AS total_customers,
    ROUND((SUM(profit) / SUM(sales)) * 100, 2) AS profit_margin_pct
FROM fact_sales;


-- 2. Category Summary View

CREATE OR REPLACE VIEW vw_category_summary AS
SELECT
    p.category,
    ROUND(SUM(f.sales), 2) AS total_sales,
    ROUND(SUM(f.profit), 2) AS total_profit,
    ROUND((SUM(f.profit) / SUM(f.sales)) * 100, 2) AS profit_margin_pct
FROM fact_sales f
JOIN dim_products p
    ON f.product_key = p.product_key
GROUP BY p.category;


-- 3. Regional Summary View

CREATE OR REPLACE VIEW vw_regional_summary AS
SELECT
    l.region,
    ROUND(SUM(f.sales), 2) AS total_sales,
    ROUND(SUM(f.profit), 2) AS total_profit,
    ROUND((SUM(f.profit) / SUM(f.sales)) * 100, 2) AS profit_margin_pct
FROM fact_sales f
JOIN dim_locations l
    ON f.location_key = l.location_key
GROUP BY l.region;


-- 4. Customer Summary View

CREATE OR REPLACE VIEW vw_customer_summary AS
SELECT
    c.customer_name,
    c.segment,
    ROUND(SUM(f.sales), 2) AS total_sales,
    ROUND(SUM(f.profit), 2) AS total_profit,
    COUNT(DISTINCT f.order_key) AS total_orders
FROM fact_sales f
JOIN dim_customers c
    ON f.customer_key = c.customer_key
GROUP BY c.customer_name, c.segment;


-- 5. Product Summary View

CREATE OR REPLACE VIEW vw_product_summary AS
SELECT
    p.product_name,
    p.category,
    p.sub_category,
    ROUND(SUM(f.sales), 2) AS total_sales,
    ROUND(SUM(f.profit), 2) AS total_profit
FROM fact_sales f
JOIN dim_products p
    ON f.product_key = p.product_key
GROUP BY p.product_name, p.category, p.sub_category;


-- 6. Yearly Summary View

CREATE OR REPLACE VIEW vw_yearly_summary AS
SELECT
    o.year,
    ROUND(SUM(f.sales), 2) AS total_sales,
    ROUND(SUM(f.profit), 2) AS total_profit
FROM fact_sales f
JOIN dim_orders o
    ON f.order_key = o.order_key
GROUP BY o.year;