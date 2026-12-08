# Zudio Retail Sales & Store Operations Analysis (SQL)

## Project Overview
An end-to-end exploratory and business analysis of Zudio retail sales data using **MySQL**. This project covers schema design, data cleaning, and 7 core business problem statements to evaluate store profitability, product demand, seasonal trends, customer retention, and store operational efficiency.

## Repository Structure
* **`01_schema_and_cleaning.sql`** – Database creation, schema setup, floating-point rounding standardization, column pruning, and null-value validation.
* **`02_sales_and_product_analysis.sql`** – Store performance comparison (Owned vs. Rented, State-level), product category profitability, price vs. quantity trends, and monthly seasonality.
* **`03_customer_and_operations_analysis.sql`** – Customer segmentation (Repeat vs. One-time buyers), Average Order Value (AOV), parking/operating hours impact, space efficiency (revenue per sq. ft.), and manager/security benchmarks.

## Business Problems Solved
1. **Store Performance Optimization:** Compared revenue and profit across store numbers, states, and store ownership types (**Owned vs. Rented**) to identify top and underperforming locations.
2. **Product Category Profitability:** Evaluated revenue, profit margins, and price-to-volume trends across **Men, Women, and Kids** categories, ranking top clothing types using **CTEs and `DENSE_RANK()`**.
3. **Sales Trend & Seasonality Analysis:** Tracked month-over-month revenue and order volume to identify peak and low demand periods for inventory and staffing planning.
4. **Customer Purchase Behaviour:** Calculated Average Order Value (AOV) and segmented repeat vs. one-time buyers using `CASE` statements and CTEs.
5. **Store Operations Efficiency:** Analyzed how parking availability, operating hours, and staff counts impact store revenue.
6. **Selling Area Space Efficiency:** Computed revenue per square foot across different store sizes to evaluate space utilization.
7. **Store Manager & Security Impact:** Ranked top-performing store managers and analyzed order volume across store security setups (`CCTV`, `Alarm`).

## SQL Techniques Demonstrated
* **Data Cleaning & DDL/DML:** `CREATE TABLE`, `ALTER TABLE`, `UPDATE`, `ROUND()`, `CASE` conditional checks.
* **Aggregations & Filtering:** `GROUP BY`, `HAVING`, `COUNT(DISTINCT)`, multi-table/multi-dimension grouping.
* **Advanced Querying:** Common Table Expressions (`WITH` / CTEs), Window Functions (`DENSE_RANK() OVER PARTITION BY`), and Date Functions (`MONTH()`).

