CREATE DATABASE zudio_db;
USE zudio_db;

CREATE TABLE zudio_sales (
    store VARCHAR(50),
    country VARCHAR(50),
    state VARCHAR(50),
    city VARCHAR(50),
    category VARCHAR(50),
    clothing_type VARCHAR(50),
    store_number INT,
    postal_code INT,
    store_type VARCHAR(20),
    store_open_date DATE,
    selling_area_sqft INT,
    store_manager VARCHAR(100),
    manager_id VARCHAR(20),
    store_address VARCHAR(255),
    contact_info VARCHAR(100),
    operating_hours VARCHAR(50),
    staff_count INT,
    parking_availability VARCHAR(30),
    security_features VARCHAR(50),
    order_id INT,
    order_date DATE,
    month VARCHAR(20),
    customer_id INT,
    customer_name VARCHAR(100),
    product_id INT,
    price DECIMAL(10, 2),
    quantity INT,
    sales_profit DECIMAL(12, 4)
);

SELECT COUNT(*) FROM zudio_sales;

-- Fix floating-point precision errors in sales_profit (e.g., 3529.6000000000004 -> 3529.60)
SET SQL_SAFE_UPDATES = 0;
UPDATE zudio_sales
SET sales_profit = ROUND(sales_profit, 2);

-- Drop irrelevant/noisy columns (US-formatted synthetic addresses & phone numbers)
ALTER TABLE zudio_sales
DROP COLUMN store_address,
DROP COLUMN contact_info;

-- Verify total rows and check for NULLs
SELECT 
    COUNT(*) AS total_rows,
    SUM(CASE WHEN price IS NULL OR quantity IS NULL OR sales_profit IS NULL THEN 1 ELSE 0 END) AS missing_metrics
FROM zudio_sales;






