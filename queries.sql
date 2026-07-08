-- =====================================================
-- E-Commerce Sales Analysis using SQL
-- Database: ecommerce_data_analytics
-- =====================================================

USE ecommerce_data_analytics;

-- =====================================================
-- Query 1: Display Customer Data
-- =====================================================
SELECT *
FROM ecommerce_data_analytics.olist_customers_dataset;

-- =====================================================
-- Query 2: Order Status Analysis
-- =====================================================
SELECT
    order_status,
    COUNT(*) AS total_orders
FROM ecommerce_data_analytics.olist_orders_dataset
GROUP BY order_status
ORDER BY total_orders DESC;

-- =====================================================
-- Query 3: Average Payment Value
-- =====================================================
USE ecommerce_data_analytics;

SELECT
    ROUND(AVG(payment_value), 2) AS average_payment
FROM olist_order_payments_dataset;

-- =====================================================
-- Query 4: Total Revenue
-- =====================================================
USE ecommerce_data_analytics;

SELECT
    ROUND(SUM(payment_value), 2) AS total_revenue
FROM olist_order_payments_dataset;

-- =====================================================
-- Query 5: Payment Type Analysis
-- =====================================================
USE ecommerce_data_analytics;

SELECT
    payment_type,
    COUNT(*) AS total_payments
FROM olist_order_payments_dataset
GROUP BY payment_type
ORDER BY total_payments DESC;

-- =====================================================
-- Query 6: Highest and Lowest Payment
-- =====================================================
SELECT
    MAX(payment_value) AS highest_payment,
    MIN(payment_value) AS lowest_payment
FROM olist_order_payments_dataset;
