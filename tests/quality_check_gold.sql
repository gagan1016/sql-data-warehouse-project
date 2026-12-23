/*
===================================================================================
Quality Checks
===================================================================================
Script Purpose:
    This script performs qualit checks to vaidate the integrity, consistency,
    - Uniqueness of surrogate keys in dimension tables.
    - Referential integrity between fact and dimension tables.
    - Validation of relationship in the data model for analytical purposes.
Usage Notes: 
    - Run these checks after data loading Silver layer.
    - Invesitgate and resolve any discrepancies found durng the checks.
====================================================================================
*/

-- ===========================================================================
-- Checking ' gold.dim_customer'
-- ===========================================================================
-- Check for uniqueness of Customer key in gold.dim_customers
-- Expectation: No results
SELECT
    customer_key
    COUNT(*) AS duplicate_count
FROM gold.dim_customers
GROUP BY customer_key
HAVING COUNT(*) > 1;

-- ===========================================================================
-- Checking 'gold.fact_sales'
-- ===========================================================================
-- Check the data model connectivity between fact and dimensions
SELECT *
FROM gold.fact_sales f 
LEFT JOIN gold.dim_customers c
    ON c.customer_key = f.customer_key
LEFT JOIN gold.dim_products p
ON p.product_key = f.product_key
WHERE p.prodcut_key IS NULL OR c.custome_key IS NULL
