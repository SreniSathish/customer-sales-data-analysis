-- ============================================
-- CUSTOMER SALES ANALYSIS
-- Database: customer_sales_analysis
-- Tool: MySQL Workbench
-- ============================================

USE customer_sales_analysis;

-- ============================================
-- 1. OVERALL BUSINESS REVENUE
-- ============================================

SELECT
    SUM(quantity * unit_price) AS total_revenue
FROM sales;

-- ============================================
-- 2. PRODUCT-WISE REVENUE
-- ============================================

SELECT
    product,
    SUM(quantity * unit_price) AS total_revenue
FROM sales
GROUP BY product
ORDER BY total_revenue DESC;

-- ============================================
-- 3. CUSTOMER-WISE REVENUE AND PURCHASE COUNT
-- ============================================

SELECT
    customers.customer_id,
    customers.first_name,
    customers.last_name,
    COUNT(sales.sale_id) AS total_purchases,
    SUM(sales.quantity * sales.unit_price) AS total_revenue
FROM customers
INNER JOIN sales
    ON customers.customer_id = sales.customer_id
GROUP BY
    customers.customer_id,
    customers.first_name,
    customers.last_name
ORDER BY total_revenue DESC;

-- ============================================
-- 4. MONTHLY SALES TREND
-- ============================================

SELECT
    YEAR(sale_date) AS sales_year,
    MONTH(sale_date) AS sales_month,
    SUM(quantity * unit_price) AS monthly_revenue
FROM sales
GROUP BY
    YEAR(sale_date),
    MONTH(sale_date)
ORDER BY
    sales_year,
    sales_month;
    
    -- ============================================
-- 5. PRODUCT REVENUE CONTRIBUTION (%)
-- ============================================

SELECT
    product,
    SUM(quantity * unit_price) AS total_revenue,
    ROUND(
        SUM(quantity * unit_price) * 100 /
        (SELECT SUM(quantity * unit_price) FROM sales),
        2
    ) AS revenue_percentage
FROM sales
GROUP BY product
ORDER BY total_revenue DESC;

-- ============================================
-- 6. CUSTOMER REVENUE CONTRIBUTION (%)
-- ============================================

SELECT
    customers.customer_id,
    customers.first_name,
    customers.last_name,
    SUM(sales.quantity * sales.unit_price) AS total_revenue,
    ROUND(
        SUM(sales.quantity * sales.unit_price) * 100 /
        (SELECT SUM(quantity * unit_price) FROM sales),
        2
    ) AS revenue_percentage
FROM customers
INNER JOIN sales
    ON customers.customer_id = sales.customer_id
GROUP BY
    customers.customer_id,
    customers.first_name,
    customers.last_name
ORDER BY total_revenue DESC;

-- ============================================
-- 7. AVERAGE PURCHASE VALUE PER CUSTOMER
-- ============================================

SELECT
    customers.customer_id,
    customers.first_name,
    customers.last_name,
    COUNT(sales.sale_id) AS total_purchases,
    ROUND(
        SUM(sales.quantity * sales.unit_price) /
        COUNT(sales.sale_id),
        2
    ) AS average_purchase_value
FROM customers
INNER JOIN sales
    ON customers.customer_id = sales.customer_id
GROUP BY
    customers.customer_id,
    customers.first_name,
    customers.last_name
ORDER BY average_purchase_value DESC;

-- ============================================
-- 8. CITY-WISE REVENUE ANALYSIS
-- ============================================

SELECT
    customers.city,
    COUNT(DISTINCT customers.customer_id) AS total_customers,
    SUM(sales.quantity * sales.unit_price) AS total_revenue
FROM customers
INNER JOIN sales
    ON customers.customer_id = sales.customer_id
GROUP BY customers.city
ORDER BY total_revenue DESC;

-- ============================================
-- 9. REPEAT CUSTOMER ANALYSIS
-- ============================================

SELECT
    customers.customer_id,
    customers.first_name,
    customers.last_name,
    COUNT(sales.sale_id) AS total_purchases
FROM customers
INNER JOIN sales
    ON customers.customer_id = sales.customer_id
GROUP BY
    customers.customer_id,
    customers.first_name,
    customers.last_name
HAVING COUNT(sales.sale_id) > 1
ORDER BY total_purchases DESC;

-- ============================================
-- 10. ONE-TIME CUSTOMER ANALYSIS
-- ============================================

SELECT
    customers.customer_id,
    customers.first_name,
    customers.last_name,
    COUNT(sales.sale_id) AS total_purchases
FROM customers
INNER JOIN sales
    ON customers.customer_id = sales.customer_id
GROUP BY
    customers.customer_id,
    customers.first_name,
    customers.last_name
HAVING COUNT(sales.sale_id) = 1
ORDER BY customers.customer_id;



