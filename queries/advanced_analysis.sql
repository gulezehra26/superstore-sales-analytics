
-- ADVANCED SQL ANALYSIS

-- Top 10 Customers using CTE

WITH customer_sales AS
(
    SELECT
        c.customer_name,
        ROUND(SUM(f.sales),2) AS total_sales
    FROM fact_sales f
    JOIN dim_customers c
        ON f.customer_key = c.customer_key
    GROUP BY c.customer_name
)

SELECT *
FROM customer_sales
ORDER BY total_sales DESC
LIMIT 10;





-- ROW_NUMBER Example

SELECT
    c.customer_name,

    ROUND(SUM(f.sales),2) AS total_sales,

    ROW_NUMBER() OVER
    (
        ORDER BY SUM(f.sales) DESC
    ) AS sales_rank

FROM fact_sales f
JOIN dim_customers c
    ON f.customer_key = c.customer_key

GROUP BY c.customer_name;





-- RANK Example

SELECT
    c.customer_name,

    ROUND(SUM(f.sales),2) AS total_sales,

    RANK() OVER
    (
        ORDER BY SUM(f.sales) DESC
    ) AS sales_rank

FROM fact_sales f
JOIN dim_customers c
    ON f.customer_key = c.customer_key

GROUP BY c.customer_name;




-- DENSE_RANK Example

SELECT
    c.customer_name,

    ROUND(SUM(f.sales),2) AS total_sales,

    DENSE_RANK() OVER
    (
        ORDER BY SUM(f.sales) DESC
    ) AS sales_rank

FROM fact_sales f
JOIN dim_customers c
    ON f.customer_key = c.customer_key

GROUP BY c.customer_name;





-- Top Product per Category

WITH product_sales AS
(
    SELECT
        p.category,
        p.product_name,

        ROUND(SUM(f.sales),2) AS total_sales,

        ROW_NUMBER() OVER
        (
            PARTITION BY p.category
            ORDER BY SUM(f.sales) DESC
        ) AS rn

    FROM fact_sales f
    JOIN dim_products p
        ON f.product_key = p.product_key

    GROUP BY
        p.category,
        p.product_name
)

SELECT *
FROM product_sales
WHERE rn = 1;



-- Running Total of Sales by Year

WITH yearly_sales AS
(
    SELECT
        o.year,
        SUM(f.sales) AS total_sales
    FROM fact_sales f
    JOIN dim_orders o
        ON f.order_key = o.order_key
    GROUP BY o.year
)

SELECT
    year,
    ROUND(total_sales,2),

    ROUND(
        SUM(total_sales)
        OVER (
            ORDER BY year
        ),
        2
    ) AS running_total_sales

FROM yearly_sales;




-- Year-over-Year Sales Change

WITH yearly_sales AS
(
    SELECT
        o.year,
        SUM(f.sales) AS total_sales
    FROM fact_sales f
    JOIN dim_orders o
        ON f.order_key = o.order_key
    GROUP BY o.year
)

SELECT
    year,

    ROUND(total_sales,2),

    ROUND(
        LAG(total_sales)
        OVER (ORDER BY year),
        2
    ) AS previous_year_sales

FROM yearly_sales;


-- Year-over-Year Growth %

WITH yearly_sales AS
(
    SELECT
        o.year,
        SUM(f.sales) AS total_sales
    FROM fact_sales f
    JOIN dim_orders o
        ON f.order_key = o.order_key
    GROUP BY o.year
)

SELECT
    year, ROUND(total_sales,2),
    ROUND((total_sales-LAG(total_sales) OVER (ORDER BY year))* 100.0/LAG(total_sales)OVER (ORDER BY year),2) AS yoy_growth_pct

FROM yearly_sales;





-- Top 5 Customers Within Each Segment

WITH customer_rank AS
(
    SELECT
        c.segment,
        c.customer_name,
        ROUND(SUM(f.sales),2) AS total_sales,

        ROW_NUMBER() OVER
        (
            PARTITION BY c.segment
            ORDER BY SUM(f.sales) DESC
        ) AS rn

    FROM fact_sales f
    JOIN dim_customers c
        ON f.customer_key = c.customer_key

    GROUP BY
        c.segment,
        c.customer_name
)

SELECT *
FROM customer_rank
WHERE rn <= 5
ORDER BY segment, rn;






-- Top 5 Customers in Each Segment

WITH customer_sales AS (
    SELECT
        c.segment,
        c.customer_name,
        SUM(f.sales) AS total_sales
    FROM fact_sales f
    JOIN dim_customers c
        ON f.customer_key = c.customer_key
    GROUP BY c.segment, c.customer_name
),

ranked_customers AS (
    SELECT
        segment,
        customer_name,
        ROUND(total_sales, 2) AS total_sales,
        ROW_NUMBER() OVER (
            PARTITION BY segment
            ORDER BY total_sales DESC
        ) AS rank_no
    FROM customer_sales
)

SELECT * FROM ranked_customers
WHERE rank_no <= 5
ORDER BY segment, rank_no;



-- Running Sales Total by Year

WITH yearly_sales AS (
    SELECT
        o.year,
        SUM(f.sales) AS total_sales
    FROM fact_sales f
    JOIN dim_orders o
        ON f.order_key = o.order_key
    GROUP BY o.year
)

SELECT
    year,
    ROUND(total_sales, 2) AS yearly_sales,

    ROUND(SUM(total_sales) OVER (ORDER BY year),2) AS running_total_sales

FROM yearly_sales;

