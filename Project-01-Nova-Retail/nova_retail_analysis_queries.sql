-- Nova Retail: SQL Business Analysis
-- Project 01: Nova Retail End-to-End Sales Analysis
-- Database: PostgreSQL
-- Dataset: 500 synthetic retail orders

-- =========================================================
-- QUERY 1: Sales and order count by product category
-- =========================================================
SELECT
    category,
    COUNT(*) AS total_orders,
    SUM(sales) AS total_sales
FROM orders
GROUP BY category
ORDER BY total_sales DESC;


-- =========================================================
-- QUERY 2: Sales and order count by region
-- =========================================================
SELECT
    region,
    COUNT(*) AS total_orders,
    SUM(sales) AS total_sales
FROM orders
GROUP BY region
ORDER BY total_sales DESC;


-- =========================================================
-- QUERY 3: Average sales by customer segment
-- =========================================================
SELECT
    customer_segment,
    COUNT(*) AS total_orders,
    AVG(sales) AS avg_sales
FROM orders
GROUP BY customer_segment
ORDER BY avg_sales DESC;


-- =========================================================
-- QUERY 4: Sales and order count by order status
-- =========================================================
SELECT
    order_status,
    COUNT(*) AS total_orders,
    SUM(sales) AS total_sales
FROM orders
GROUP BY order_status
ORDER BY total_orders DESC;


-- =========================================================
-- QUERY 5: Monthly sales trend
-- =========================================================
SELECT
    DATE_TRUNC('month', order_date) AS sales_month,
    COUNT(*) AS total_orders,
    SUM(sales) AS total_sales
FROM orders
GROUP BY DATE_TRUNC('month', order_date)
ORDER BY sales_month;


-- =========================================================
-- QUERY 6: Product performance
-- =========================================================
SELECT
    product,
    SUM(quantity) AS units_sold,
    SUM(sales) AS total_sales
FROM orders
GROUP BY product
ORDER BY total_sales DESC;


-- =========================================================
-- QUERY 7: Sales by payment method
-- =========================================================
SELECT
    payment_method,
    COUNT(*) AS total_orders,
    SUM(sales) AS total_sales
FROM orders
GROUP BY payment_method
ORDER BY total_sales DESC;


-- =========================================================
-- QUERY 8: Sales by city
-- =========================================================
SELECT
    city,
    COUNT(*) AS total_orders,
    SUM(sales) AS total_sales
FROM orders
GROUP BY city
ORDER BY total_sales DESC;


-- =========================================================
-- QUERY 9: Order status breakdown within each category
-- =========================================================
SELECT
    category,
    COUNT(*) AS total_orders,
    COUNT(CASE WHEN order_status = 'Completed' THEN 1 END) AS completed_orders,
    COUNT(CASE WHEN order_status = 'Returned' THEN 1 END) AS returned_orders,
    COUNT(CASE WHEN order_status = 'Cancelled' THEN 1 END) AS cancelled_orders
FROM orders
GROUP BY category
ORDER BY category;


-- =========================================================
-- QUERY 10: Overall business performance KPIs
-- =========================================================
SELECT
    COUNT(*) AS total_orders,
    SUM(sales) AS total_recorded_sales,
    AVG(sales) AS average_order_value,
    SUM(quantity) AS total_units_sold,
    COUNT(DISTINCT customer_id) AS unique_customers
FROM orders;


-- =========================================================
-- QUERY 11: Data quality check for missing values
-- =========================================================
SELECT
    COUNT(CASE
        WHEN payment_method IS NULL OR TRIM(payment_method) = ''
        THEN 1
    END) AS missing_payment_methods,
    COUNT(CASE
        WHEN customer_segment IS NULL OR TRIM(customer_segment) = ''
        THEN 1
    END) AS missing_customer_segments
FROM orders;


-- =========================================================
-- OPTIONAL VALIDATION: Confirm the number of records
-- =========================================================
SELECT COUNT(*) AS total_records
FROM orders;
