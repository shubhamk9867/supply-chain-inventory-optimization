-- Supply Chain Analytics: inspect/recover live MySQL schema definitions.
-- Database: supply_chain_analytics
-- READ-ONLY inspection script. It does not create, alter, or delete objects.

USE supply_chain_analytics;

-- List base tables and views.
SHOW FULL TABLES;

-- Inspect row counts for expected model objects.
SELECT 'stg_supply_chain' AS object_name, COUNT(*) AS row_count FROM stg_supply_chain
UNION ALL SELECT 'fact_supply_chain', COUNT(*) FROM fact_supply_chain
UNION ALL SELECT 'dim_customer', COUNT(*) FROM dim_customer
UNION ALL SELECT 'dim_product', COUNT(*) FROM dim_product
UNION ALL SELECT 'dim_shipping', COUNT(*) FROM dim_shipping
UNION ALL SELECT 'dim_order_status', COUNT(*) FROM dim_order_status
UNION ALL SELECT 'dim_delivery_status', COUNT(*) FROM dim_delivery_status
UNION ALL SELECT 'dim_location', COUNT(*) FROM dim_location
UNION ALL SELECT 'dim_date', COUNT(*) FROM dim_date;

-- Capture exact table definitions.
SHOW CREATE TABLE stg_supply_chain;
SHOW CREATE TABLE fact_supply_chain;
SHOW CREATE TABLE dim_customer;
SHOW CREATE TABLE dim_product;
SHOW CREATE TABLE dim_shipping;
SHOW CREATE TABLE dim_order_status;
SHOW CREATE TABLE dim_delivery_status;
SHOW CREATE TABLE dim_location;
SHOW CREATE TABLE dim_date;

-- Capture analytical view definitions.
SHOW CREATE VIEW vw_supply_chain_kpi;
SHOW CREATE VIEW vw_delivery_performance;
SHOW CREATE VIEW vw_product_performance;
SHOW CREATE VIEW vw_customer_performance;
SHOW CREATE VIEW vw_shipping_performance;
SHOW CREATE VIEW vw_market_performance;
SHOW CREATE VIEW vw_financial_performance;

-- Validate fact grain and entity counts.
SELECT
    COUNT(*) AS fact_rows,
    COUNT(DISTINCT order_id) AS distinct_orders,
    COUNT(DISTINCT customer_key) AS distinct_customers,
    COUNT(DISTINCT product_key) AS distinct_products
FROM fact_supply_chain;

-- Duplicate order-item key count (expected 0).
SELECT COUNT(*) AS duplicate_order_item_keys
FROM (
    SELECT order_id, order_item_id
    FROM fact_supply_chain
    GROUP BY order_id, order_item_id
    HAVING COUNT(*) > 1
) AS duplicate_keys;

-- Date dimension coverage.
SELECT MIN(full_date) AS first_date,
       MAX(full_date) AS last_date,
       COUNT(*) AS date_rows
FROM dim_date;
