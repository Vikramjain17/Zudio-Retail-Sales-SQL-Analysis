-- Store Performance Optimization

-- 1. Top 10 Stores by Total Revenue and Profit
SELECT 
    store_number,
    store_type,
    COUNT(order_id) AS total_orders,
    SUM(quantity) AS total_units_sold,
    SUM(price * quantity) AS total_revenue,
    ROUND(SUM(sales_profit), 2) AS total_profit
FROM zudio_sales
GROUP BY store_number, store_type
ORDER BY total_revenue DESC
LIMIT 10;

-- 2. State-Level Revenue & Profit Breakdown
SELECT 
    state,
    COUNT(order_id) AS total_orders,
    SUM(price * quantity) AS total_revenue,
    ROUND(SUM(sales_profit), 2) AS total_profit
FROM zudio_sales
GROUP BY state
ORDER BY total_revenue DESC;

-- Product Category Profitability

-- 1. Revenue & Profit Margin by Category (Men, Women, Kids)
SELECT 
    category,
    SUM(quantity) AS units_sold,
    SUM(price * quantity) AS total_revenue,
    ROUND(SUM(sales_profit), 2) AS total_profit,
    ROUND((SUM(sales_profit) / SUM(price * quantity)) * 100, 2) AS profit_margin_pct
FROM zudio_sales
GROUP BY category
ORDER BY total_revenue DESC;

-- 2. Top Clothing Types Ranked Within Each Category (CTE + Window Function)
WITH ClothingRank AS (
    SELECT 
        category,
        clothing_type,
        SUM(quantity) AS total_units,
        SUM(price * quantity) AS total_revenue,
        ROUND(SUM(sales_profit), 2) AS total_profit,
        DENSE_RANK() OVER (PARTITION BY category ORDER BY SUM(price * quantity) DESC) AS revenue_rank
    FROM zudio_sales
    GROUP BY category, clothing_type
)
SELECT * 
FROM ClothingRank
WHERE revenue_rank <= 3;

 -- Monthly Sales Trend (Ordered Chronologically)
SELECT 
    MONTH(order_date) AS month_num,
    month AS month_name,
    COUNT(order_id) AS total_orders,
    SUM(quantity) AS units_sold,
    SUM(price * quantity) AS monthly_revenue,
    ROUND(SUM(sales_profit), 2) AS monthly_profit
FROM zudio_sales
GROUP BY MONTH(order_date), month
ORDER BY month_num;
