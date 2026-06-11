-- PHASE 10: BUSINESS INSIGHTS
-- Project: Superstore Sales Analytics System

-- 1. Best Performing Category

SELECT
    p.category,
    ROUND(SUM(f.sales), 2) AS total_sales,
    ROUND(SUM(f.profit), 2) AS total_profit
FROM fact_sales f
JOIN dim_products p
    ON f.product_key = p.product_key
GROUP BY p.category
ORDER BY total_profit DESC
LIMIT 1;


-- Insight:
-- Technology is the best-performing category based on total profit.
-- It generated $4.74M in sales and $663.78K in profit.


-- 2. Worst Performing Category

SELECT
    p.category,
    ROUND(SUM(f.sales), 2) AS total_sales,
    ROUND(SUM(f.profit), 2) AS total_profit
FROM fact_sales f
JOIN dim_products p
    ON f.product_key = p.product_key
GROUP BY p.category
ORDER BY total_profit ASC
LIMIT 1;

-- Insight:
-- Furniture is the weakest category based on profit.
-- Despite generating $4.11M in sales, profit was only $286.78K.
-- This suggests pricing, discount, or shipping cost issues.



-- 3. Best Performing Region

SELECT
    l.region,
    ROUND(SUM(f.sales), 2) AS total_sales,
    ROUND(SUM(f.profit), 2) AS total_profit
FROM fact_sales f
JOIN dim_locations l
    ON f.location_key = l.location_key
GROUP BY l.region
ORDER BY total_profit DESC
LIMIT 1;

-- Insight:
-- Central is the most profitable region.
-- It generated $2.82M in sales and $311.40K in profit.
-- This region should be prioritized for growth and customer retention.


-- 4. Worst Performing Region

SELECT
    l.region,
    ROUND(SUM(f.sales), 2) AS total_sales,
    ROUND(SUM(f.profit), 2) AS total_profit
FROM fact_sales f
JOIN dim_locations l
    ON f.location_key = l.location_key
GROUP BY l.region
ORDER BY total_profit ASC
LIMIT 1;



-- 5. Lowest Profit Margin Region

SELECT
    l.region,

    ROUND(SUM(f.sales), 2) AS total_sales,

    ROUND(SUM(f.profit), 2) AS total_profit,

    ROUND(
        SUM(f.profit) * 100.0 /
        SUM(f.sales),
        2
    ) AS profit_margin_pct

FROM fact_sales f
JOIN dim_locations l
    ON f.location_key = l.location_key

GROUP BY l.region

ORDER BY profit_margin_pct ASC

LIMIT 1;


-- Insight:
-- Southeast Asia is the weakest region based on profitability.
-- It generated $884K in sales but only achieved a 2.02% profit margin.
-- Pricing, discounts, and logistics costs should be reviewed.


-- 6. Top Customer

SELECT
    c.customer_name,
    ROUND(SUM(f.sales), 2) AS total_sales,
    ROUND(SUM(f.profit), 2) AS total_profit
FROM fact_sales f
JOIN dim_customers c
    ON f.customer_key = c.customer_key
GROUP BY c.customer_name
ORDER BY total_sales DESC
LIMIT 1;


-- Insight:
-- Tom Ashbrook is the highest revenue-generating customer.
-- Total sales exceeded $40K with a profit contribution of $6.3K.
-- This customer should be considered a high-value customer.


-- 7. Worst Customer (Most Loss-Making)

SELECT
    c.customer_name,
    ROUND(SUM(f.sales), 2) AS total_sales,
    ROUND(SUM(f.profit), 2) AS total_profit
FROM fact_sales f
JOIN dim_customers c
    ON f.customer_key = c.customer_key
GROUP BY c.customer_name
HAVING SUM(f.profit) < 0
ORDER BY total_profit ASC
LIMIT 1;


-- Insight:
-- Cindy Stewart is the most loss-making customer.
-- Despite generating $13.4K in sales,
-- the customer produced a loss of $6.15K.
-- Discount policies and pricing agreements should be reviewed.


-- 8. Top Product

SELECT
    p.product_name,
    ROUND(SUM(f.sales), 2) AS total_sales,
    ROUND(SUM(f.profit), 2) AS total_profit
FROM fact_sales f
JOIN dim_products p
    ON f.product_key = p.product_key
GROUP BY p.product_name
ORDER BY total_sales DESC
LIMIT 1;



-- Insight:
-- Apple Smart Phone, Full Size is the highest-selling product.
-- It generated $86.9K in sales and $5.9K in profit.
-- This product should be prioritized for inventory planning and marketing.


-- 9. Worst Product (Most Loss-Making Product)

SELECT
    p.product_name,
    ROUND(SUM(f.sales), 2) AS total_sales,
    ROUND(SUM(f.profit), 2) AS total_profit
FROM fact_sales f
JOIN dim_products p
    ON f.product_key = p.product_key
GROUP BY p.product_name
HAVING SUM(f.profit) < 0
ORDER BY total_profit ASC
LIMIT 1;

-- Insight:
-- Cubify CubeX 3D Printer Double Head Print is the most loss-making product.
-- It generated $11.1K in sales but lost $8.88K.
-- Product pricing and profitability should be reviewed immediately.