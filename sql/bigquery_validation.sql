-- 1. Verify total records
SELECT COUNT(*) AS total_records
FROM `databricks-bigquery-migration.ecommerce_dataset.Sales`;

-- 2. Validate business totals
SELECT
    COUNT(*) AS total_orders,
    SUM(quantity) AS total_quantity,
    SUM(total_revenue) AS total_revenue
FROM `databricks-bigquery-migration.ecommerce_dataset.Sales`;

-- 3. Preview migrated data
SELECT *
FROM `databricks-bigquery-migration.ecommerce_dataset.Sales`
LIMIT 10;  
