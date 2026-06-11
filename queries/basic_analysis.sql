-- BASIC ANALYSIS
-- Project: Superstore Sales Analytics System


-- 1. Total Sales
SELECT
    ROUND(SUM(sales), 2) AS total_sales
FROM fact_sales;

-- 2. Total Profit
SELECT
    ROUND(SUM(profit), 2) AS total_profit
FROM fact_sales;

-- 3. Total Orders
SELECT
    COUNT(DISTINCT order_key) AS total_orders
FROM fact_sales;

-- 4. Total Customers
SELECT
    COUNT(DISTINCT customer_key) AS total_customers
FROM fact_sales;

-- 5. Total Products
SELECT
    COUNT(DISTINCT product_key) AS total_products
FROM fact_sales;

-- 6. Average Order Value
SELECT
    ROUND(SUM(sales) / COUNT(DISTINCT order_key), 2) AS average_order_value
FROM fact_sales;

-- 7. Profit Margin Percentage
SELECT
    ROUND((SUM(profit) / SUM(sales)) * 100, 2) AS profit_margin_percentage
FROM fact_sales;

-- 8. Sales and Profit by Category
SELECT
    p.category,
    ROUND(SUM(f.sales), 2) AS total_sales,
    ROUND(SUM(f.profit), 2) AS total_profit
FROM fact_sales f
JOIN dim_products p
    ON f.product_key = p.product_key
GROUP BY p.category
ORDER BY total_sales DESC;

-- 9. Sales and Profit by Region
SELECT
    l.region,
    ROUND(SUM(f.sales), 2) AS total_sales,
    ROUND(SUM(f.profit), 2) AS total_profit
FROM fact_sales f
JOIN dim_locations l
    ON f.location_key = l.location_key
GROUP BY l.region
ORDER BY total_sales DESC;

-- 10. Top 10 Customers by Sales
SELECT
    c.customer_name,
    ROUND(SUM(f.sales), 2) AS total_sales,
    ROUND(SUM(f.profit), 2) AS total_profit
FROM fact_sales f
JOIN dim_customers c
    ON f.customer_key = c.customer_key
GROUP BY c.customer_name
ORDER BY total_sales DESC
LIMIT 10;

-- 11. Top 10 Products by Sales
SELECT
    p.product_name,
    ROUND(SUM(f.sales), 2) AS total_sales,
    ROUND(SUM(f.profit), 2) AS total_profit
FROM fact_sales f
JOIN dim_products p
    ON f.product_key = p.product_key
GROUP BY p.product_name
ORDER BY total_sales DESC
LIMIT 10;

-- 12. Yearly Sales and Profit Trend
SELECT
    o.year,
    ROUND(SUM(f.sales), 2) AS total_sales,
    ROUND(SUM(f.profit), 2) AS total_profit
FROM fact_sales f
JOIN dim_orders o
    ON f.order_key = o.order_key
GROUP BY o.year
ORDER BY o.year;



-- CATEGORY PERFORMANCE

SELECT
    p.category,
    ROUND(SUM(f.sales),2) AS total_sales,
    ROUND(SUM(f.profit),2) AS total_profit,
    COUNT(*) AS total_transactions
FROM fact_sales f
JOIN dim_products p
    ON f.product_key = p.product_key
GROUP BY p.category
ORDER BY total_sales DESC;




SELECT
    p.category,
    ROUND(SUM(f.sales),2) AS total_sales,
    ROUND(SUM(f.sales) * 100.0 /(SELECT SUM(sales) FROM fact_sales),2) AS sales_contribution_pct
FROM fact_sales f
JOIN dim_products p
    ON f.product_key = p.product_key
GROUP BY p.category
ORDER BY total_sales DESC;




-- REGIONAL PERFORMANCE

SELECT
    l.region,
    ROUND(SUM(f.sales),2) AS total_sales,
    ROUND(SUM(f.profit),2) AS total_profit,
    ROUND(
        SUM(f.profit) * 100.0 /SUM(f.sales),2) AS profit_margin_pct
FROM fact_sales f
JOIN dim_locations l
    ON f.location_key = l.location_key
GROUP BY l.region
ORDER BY total_sales DESC;




-- Top 10 Customers by Sales

SELECT
    c.customer_name,
    ROUND(SUM(f.sales), 2) AS total_sales,
    ROUND(SUM(f.profit), 2) AS total_profit
FROM fact_sales f
JOIN dim_customers c
    ON f.customer_key = c.customer_key
GROUP BY c.customer_name
ORDER BY total_sales DESC
LIMIT 10;



-- Top Loss-Making Customers

SELECT
    c.customer_name,
    ROUND(SUM(f.sales),2) AS total_sales,
    ROUND(SUM(f.profit),2) AS total_profit
FROM fact_sales f
JOIN dim_customers c
    ON f.customer_key = c.customer_key
GROUP BY c.customer_name
HAVING SUM(f.profit) < 0
ORDER BY total_profit ASC
LIMIT 10;



-- Top 10 Products by Sales

SELECT
    p.product_name,
    ROUND(SUM(f.sales),2) AS total_sales,
    ROUND(SUM(f.profit),2) AS total_profit
FROM fact_sales f
JOIN dim_products p
    ON f.product_key = p.product_key
GROUP BY p.product_name
ORDER BY total_sales DESC
LIMIT 10;


-- Top Loss-Making Products

SELECT
    p.product_name,
    ROUND(SUM(f.sales),2) AS total_sales,
    ROUND(SUM(f.profit),2) AS total_profit
FROM fact_sales f
JOIN dim_products p
    ON f.product_key = p.product_key
GROUP BY p.product_name
HAVING SUM(f.profit) < 0
ORDER BY total_profit ASC
LIMIT 10;



-- Yearly Sales and Profit Trend

SELECT
    o.year,
    ROUND(SUM(f.sales),2) AS total_sales,
    ROUND(SUM(f.profit),2) AS total_profit
FROM fact_sales f
JOIN dim_orders o
    ON f.order_key = o.order_key
GROUP BY o.year
ORDER BY o.year;