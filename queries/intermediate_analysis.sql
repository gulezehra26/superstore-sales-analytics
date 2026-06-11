-- INTERMEDIATE ANALYSIS

-- Customer Segmentation by Sales

SELECT
    c.customer_name,
    ROUND(SUM(f.sales),2) AS total_sales,

    CASE
        WHEN SUM(f.sales) >= 20000 THEN 'VIP'
        WHEN SUM(f.sales) >= 10000 THEN 'Premium'
        ELSE 'Standard'
    END AS customer_segment

FROM fact_sales f
JOIN dim_customers c
    ON f.customer_key = c.customer_key

GROUP BY c.customer_name
ORDER BY total_sales DESC;




-- Customer Segment Distribution

SELECT
    customer_segment,
    COUNT(*) AS customer_count
FROM
(
    SELECT
        c.customer_name,

        CASE
            WHEN SUM(f.sales) >= 20000 THEN 'VIP'
            WHEN SUM(f.sales) >= 10000 THEN 'Premium'
            ELSE 'Standard'
        END AS customer_segment

    FROM fact_sales f
    JOIN dim_customers c
        ON f.customer_key = c.customer_key

    GROUP BY c.customer_name
) t

GROUP BY customer_segment
ORDER BY customer_count DESC;



-- Customers generating more than $20,000 sales

SELECT
    c.customer_name,
    ROUND(SUM(f.sales),2) AS total_sales
FROM fact_sales f
JOIN dim_customers c
    ON f.customer_key = c.customer_key

GROUP BY c.customer_name

HAVING SUM(f.sales) > 20000

ORDER BY total_sales DESC;




-- Profitability by Discount Level

SELECT
    discount,

    ROUND(SUM(sales),2) AS total_sales,

    ROUND(SUM(profit),2) AS total_profit,

    ROUND(SUM(profit) * 100.0 /SUM(sales),2) AS profit_margin_pct

FROM fact_sales

GROUP BY discount

ORDER BY discount;



-- Shipping Mode Performance

SELECT
    o.ship_mode,

    ROUND(SUM(f.sales),2) AS total_sales,

    ROUND(SUM(f.profit),2) AS total_profit,

    COUNT(*) AS total_transactions

FROM fact_sales f
JOIN dim_orders o
    ON f.order_key = o.order_key

GROUP BY o.ship_mode

ORDER BY total_sales DESC;





-- Order Priority Analysis

SELECT
    o.order_priority,

    ROUND(SUM(f.sales),2) AS total_sales,

    ROUND(SUM(f.profit),2) AS total_profit

FROM fact_sales f
JOIN dim_orders o
    ON f.order_key = o.order_key

GROUP BY o.order_priority

ORDER BY total_sales DESC;




-- Shipping Mode Profitability Analysis

SELECT
    o.ship_mode,

    ROUND(SUM(f.sales),2) AS total_sales,

    ROUND(SUM(f.profit),2) AS total_profit,

    COUNT(*) AS total_transactions,

    ROUND(SUM(f.profit) * 100.0 /SUM(f.sales),2) AS profit_margin_pct

FROM fact_sales f
JOIN dim_orders o
    ON f.order_key = o.order_key

GROUP BY o.ship_mode

ORDER BY total_sales DESC;



-- Order Priority Analysis

SELECT
    o.order_priority,

    ROUND(SUM(f.sales),2) AS total_sales,

    ROUND(SUM(f.profit),2) AS total_profit

FROM fact_sales f
JOIN dim_orders o
    ON f.order_key = o.order_key

GROUP BY o.order_priority

ORDER BY total_sales DESC;



