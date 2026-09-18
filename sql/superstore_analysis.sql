-- Superstore Sales Analysis -SQL

-- Product Analysis 
-- Q1 Top 10 Products by Sales

SELECT 
    product_name,
    SUM(sales) AS total_sales
FROM superstore
GROUP BY product_name
ORDER BY total_sales DESC
LIMIT 10;

-- Finding:
-- Canon imageCLASS 2200 Advanced Copier is the highest-selling
-- product, generating $61,599.83 in sales.

-- Q2. Sales by Sub-Category
SELECT
    sub_category,
    SUM(sales) AS total_sales
FROM superstore
GROUP BY sub_category
ORDER BY total_sales DESC;

-- Finding:
-- Phones ($327,782.49) and Chairs ($322,822.75) generate the highest sales among sub-categories,
-- followed by Storage and Tables.

-- Q3. Orders and Sales by Sub-Category
SELECT
    sub_category,
    COUNT(DISTINCT order_id) AS distinct_orders,
    SUM(sales) AS total_sales
FROM superstore
GROUP BY sub_category
ORDER BY distinct_orders DESC;

-- Finding:
-- Binders and Paper have high order frequency but comparatively lower sales,
--while Copiers and Machines generate substantial sales from relatively few orders.

-- Q4. Sales per Order by Sub-Category
SELECT
    sub_category,
    COUNT(DISTINCT order_id) AS orders,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(sales) / COUNT(DISTINCT order_id), 2) AS sales_per_order
FROM superstore
GROUP BY sub_category
ORDER BY sales_per_order DESC;

-- Finding:
-- Copiers and Machines generate high sales per order despite relatively low order volumes
--while Paper and Fasteners have much lower sales per order.

-- Q5. Top 10 Products Sales Contribution
SELECT
    ROUND(
        SUM(product_sales) /
        (SELECT SUM(sales) FROM superstore) * 100,
        2
    ) AS top_10_sales_percentage
FROM (
    SELECT
        product_name,
        SUM(sales) AS product_sales
    FROM superstore
    GROUP BY product_name
    ORDER BY product_sales DESC
    LIMIT 10
) AS top_products;

-- Finding:
-- The top 10 products contribute 10.82% of total sales,
-- indicating that revenue is not highly concentrated in only a small group of individual products.

-- CUSTOMER ANALYSIS
SELECT
    segment,
    COUNT(DISTINCT order_id) AS orders,
    COUNT(DISTINCT customer_id) AS customers,
    ROUND(SUM(sales), 2) AS total_sales
FROM superstore
GROUP BY segment
ORDER BY total_sales DESC;

-- Finding:
--Consumer has the highest sales, order volume,and customer count
--among the three segments.

SELECT
    customer_id,
    customer_name,
    COUNT(DISTINCT order_id) AS orders,
    ROUND(SUM(sales), 2) AS total_sales
FROM superstore
GROUP BY customer_id, customer_name
ORDER BY total_sales DESC
LIMIT 10;

-- Finding:
--Sean Miller is the highest-selling customer at
--$25,043.07.

SELECT
    order_count,
    COUNT(*) AS customers
FROM (
    SELECT
        customer_id,
        COUNT(DISTINCT order_id) AS order_count
    FROM superstore
    GROUP BY customer_id
) AS customer_orders
GROUP BY order_count
ORDER BY order_count;

-- Finding:
-- Most customers fall within the 4–7 order range,
-- with 5 orders being the most common purchase frequency
-- at 136 customers.

SELECT
    CASE
        WHEN order_count = 1 THEN 'One-Time Customer'
        ELSE 'Repeat Customer'
    END AS customer_type,
    COUNT(*) AS customers
FROM (
    SELECT
        customer_id,
        COUNT(DISTINCT order_id) AS order_count
    FROM superstore
    GROUP BY customer_id
) AS customer_orders
GROUP BY customer_type;

-- Finding:
--98.36% of customers are repeat customers,
--while 1.64% are one-time customers.

WITH customer_sales AS (
    SELECT
        customer_id,
        customer_name,
        SUM(sales) AS total_sales
    FROM superstore
    GROUP BY customer_id, customer_name
),
ranked_customers AS (
    SELECT
        *,
        NTILE(5) OVER (ORDER BY total_sales DESC) AS customer_group
    FROM customer_sales
)
SELECT
    ROUND(
        SUM(CASE
            WHEN customer_group = 1 THEN total_sales
            ELSE 0
        END)
        / SUM(total_sales) * 100,
        2
    ) AS top_20_sales_percentage
FROM ranked_customers;

-- Finding:
--The top 20% of customers contribute 48.48% of total sales.