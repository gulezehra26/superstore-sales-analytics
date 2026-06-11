
-- Project: Superstore Sales Analytics System


-- Verify staging data
SELECT COUNT(*) AS staging_rows
FROM stg_superstore_orders;

-- Clear analytical tables before reload
TRUNCATE TABLE fact_sales RESTART IDENTITY;
TRUNCATE TABLE dim_customers RESTART IDENTITY CASCADE;
TRUNCATE TABLE dim_products RESTART IDENTITY CASCADE;
TRUNCATE TABLE dim_locations RESTART IDENTITY CASCADE;
TRUNCATE TABLE dim_orders RESTART IDENTITY CASCADE;

-- Load customers
INSERT INTO dim_customers (customer_name, segment)
SELECT DISTINCT
    customer_name,
    segment
FROM stg_superstore_orders;

-- Load products
INSERT INTO dim_products (
    product_id,
    product_name,
    category,
    sub_category
)
SELECT DISTINCT
    product_id,
    product_name,
    category,
    sub_category
FROM stg_superstore_orders;

-- Load locations
INSERT INTO dim_locations (
    country,
    state,
    market,
    region
)
SELECT DISTINCT
    country,
    state,
    market,
    region
FROM stg_superstore_orders;

-- Load orders
INSERT INTO dim_orders (
    order_id,
    order_date,
    ship_date,
    ship_mode,
    order_priority,
    year
)
SELECT DISTINCT
    order_id,
    TO_DATE(order_date, 'DD/MM/YYYY') AS order_date,
    TO_DATE(ship_date, 'DD/MM/YYYY') AS ship_date,
    ship_mode,
    order_priority,
    year::INTEGER
FROM stg_superstore_orders;

-- Load fact table
INSERT INTO fact_sales (
    customer_key,
    product_key,
    location_key,
    order_key,
    sales,
    quantity,
    discount,
    profit,
    shipping_cost
)
SELECT
    c.customer_key,
    p.product_key,
    l.location_key,
    o.order_key,
    REPLACE(s.sales, ',', '')::NUMERIC(12,2),
    s.quantity::INTEGER,
    s.discount::NUMERIC(5,2),
    s.profit::NUMERIC(12,2),
    s.shipping_cost::NUMERIC(12,2)
FROM stg_superstore_orders s
JOIN dim_customers c
    ON s.customer_name = c.customer_name
   AND s.segment = c.segment
JOIN dim_products p
    ON s.product_id = p.product_id
   AND s.product_name = p.product_name
JOIN dim_locations l
    ON s.country = l.country
   AND s.state = l.state
   AND s.market = l.market
   AND s.region = l.region
JOIN dim_orders o
    ON s.order_id = o.order_id
   AND TO_DATE(s.order_date, 'DD/MM/YYYY') = o.order_date
   AND TO_DATE(s.ship_date, 'DD/MM/YYYY') = o.ship_date
   AND s.ship_mode = o.ship_mode
   AND s.order_priority = o.order_priority;

-- Final verification
SELECT COUNT(*) AS fact_sales_count
FROM fact_sales;