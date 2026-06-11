-- PHASE 6: DATA CLEANING

-- Total rows

SELECT COUNT(*) AS total_rows
FROM stg_superstore_orders;

-- Check for NULL values

SELECT
    COUNT(*) FILTER (WHERE order_id IS NULL) AS null_order_id,
    COUNT(*) FILTER (WHERE customer_name IS NULL) AS null_customer_name,
    COUNT(*) FILTER (WHERE product_id IS NULL) AS null_product_id
FROM stg_superstore_orders;

-- Check duplicate rows

SELECT
    order_id,
    product_id,
    COUNT(*) AS duplicate_count
FROM stg_superstore_orders
GROUP BY order_id, product_id
HAVING COUNT(*) > 1
ORDER BY duplicate_count DESC;




-- Check sales values containing comma separators

SELECT sales
FROM stg_superstore_orders
WHERE sales LIKE '%,%'
LIMIT 20;

-- Test converting sales from TEXT to NUMERIC

SELECT
    sales AS original_sales,
    REPLACE(sales, ',', '')::NUMERIC(12,2) AS cleaned_sales
FROM stg_superstore_orders
WHERE sales LIKE '%,%'
LIMIT 20;



-- Preview other numeric fields

SELECT
    quantity,
    discount,
    profit,
    shipping_cost
FROM stg_superstore_orders
LIMIT 20;

-- Test numeric conversion

SELECT
    quantity::INTEGER AS cleaned_quantity,
    discount::NUMERIC(5,2) AS cleaned_discount,
    profit::NUMERIC(12,2) AS cleaned_profit,
    shipping_cost::NUMERIC(12,2) AS cleaned_shipping_cost
FROM stg_superstore_orders
LIMIT 20;


-- FINAL DATA QUALITY REPORT

-- Total Rows: 51,290

-- Missing Values:
-- No NULL values detected in critical fields.

-- Duplicate Analysis:
-- Potential duplicates investigated.
-- Same order_id + product_id combinations
-- represent valid business transactions.
-- No records removed.

-- Sales Cleaning:
-- Comma-separated values successfully converted
-- using REPLACE(sales, ',', '') NUMERIC(12,2)

-- Numeric Conversion:
-- quantity      -> INTEGER
-- discount      -> NUMERIC
-- profit        -> NUMERIC
-- shipping_cost -> NUMERIC

-- Date Conversion:
-- TO_DATE(order_date, 'DD/MM/YYYY')
-- TO_DATE(ship_date, 'DD/MM/YYYY')

-- Status:
-- Dataset approved for transformation and analysis.