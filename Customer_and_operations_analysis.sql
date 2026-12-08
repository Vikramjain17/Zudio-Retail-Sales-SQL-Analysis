-- Customer Purchase Behaviour
-- 1. Overall Average Order Value (AOV)
SELECT 
    COUNT(DISTINCT customer_id) AS unique_customers,
    COUNT(order_id) AS total_orders,
    ROUND(AVG(price * quantity), 2) AS avg_order_value,
    ROUND(AVG(quantity), 2) AS avg_units_per_order
FROM zudio_sales;

-- 2. Repeat vs. One-Time Customers
WITH CustomerOrders AS (
    SELECT 
        customer_id,
        COUNT(order_id) AS order_count,
        SUM(price * quantity) AS customer_spend
    FROM zudio_sales
    GROUP BY customer_id
)
SELECT 
    CASE WHEN order_count > 1 THEN 'Repeat Customer' ELSE 'One-Time Customer' END AS customer_segment,
    COUNT(customer_id) AS customer_count,
    ROUND(AVG(customer_spend), 2) AS avg_lifetime_spend
FROM CustomerOrders
GROUP BY customer_segment;

-- Store Operations Efficiency 
-- 1. Impact of Parking Availability on Sales
SELECT 
    parking_availability,
    COUNT(order_id) AS total_orders,
    SUM(price * quantity) AS total_revenue,
    ROUND(AVG(price * quantity), 2) AS avg_order_revenue
FROM zudio_sales
GROUP BY parking_availability;

-- 2. Sales Performance by Operating Hours
SELECT 
    operating_hours,
    COUNT(order_id) AS total_orders,
    SUM(price * quantity) AS total_revenue,
    ROUND(AVG(staff_count), 1) AS avg_staff_count
FROM zudio_sales
GROUP BY operating_hours
ORDER BY total_revenue DESC;

-- Selling Area Space Efficiency (Revenue per Sq. Ft.)
SELECT 
    selling_area_sqft,
    COUNT(order_id) AS total_orders,
    SUM(price * quantity) AS total_revenue,
    ROUND(SUM(price * quantity) / selling_area_sqft, 2) AS revenue_per_sqft
FROM zudio_sales
GROUP BY selling_area_sqft
ORDER BY revenue_per_sqft DESC;

-- Store Manager & Security Impact Analysis
-- 1. Top 10 Store Managers by Revenue & Profit
SELECT 
    manager_id,
    store_manager,
    COUNT(order_id) AS orders_managed,
    SUM(price * quantity) AS total_revenue,
    ROUND(SUM(sales_profit), 2) AS total_profit
FROM zudio_sales
GROUP BY manager_id, store_manager
ORDER BY total_revenue DESC
LIMIT 10;

-- 2. Sales Volume by Store Security Setup
SELECT 
    security_features,
    COUNT(order_id) AS total_orders,
    SUM(price * quantity) AS total_revenue,
    ROUND(SUM(sales_profit), 2) AS total_profit
FROM zudio_sales
GROUP BY security_features
ORDER BY total_revenue DESC;

