-- Check for nulls or duplcates in Primary Key
-- Expectation: No Result

-- first data: cst_id
SELECT cst_id, COUNT(*)
FROM silver.crm_cust_info
GROUP BY cst_id
HAVING COUNT(*) > 1
OR cst_id IS NULL;

-- Check for unwanted spaces
-- Expectation: No results
SELECT cst_firstname
From silver.crm_cust_info
Where cst_firstname != TRIM(cst_firstname);

-- Standardisation
SELECT Distinct cst_marital_status
From silver.crm_cust_info;

SELECT Distinct cst_gndr
From silver.crm_cust_info;

SELECT prd_id, COUNT(*)
FROM silver.crm_prd_info
GROUP BY prd_id
HAVING COUNT(*) > 1 OR prd_id IS NULL;

SELECT prd_key
FROM silver.crm_prd_info
WHERE prd_key != TRIM(prd_key);

SELECT prd_nm
FROM silver.crm_prd_info
WHERE prd_nm != TRIM(prd_nm);

SELECT prd_cost
FROM silver.crm_prd_info
WHERE prd_cost < 0 OR prd_cost IS NULL;
-- need to remove the null values

SELECT prd_line
FROM silver.crm_prd_info
WHERE prd_line != TRIM(prd_line);

-- the end should be before the next start
SELECT prd_end_dt
FROM silver.crm_prd_info
WHERE prd_end_dt < prd_start_dt;

SELECT prd_start_dt
FROM silver.crm_prd_info
WHERE prd_start_dt != TRIM(prd_start_dt);

Select Distinct
sls_sales,
sls_quantity,
sls_price
from silver.crm_sales_details
WHERE sls_sales != sls_quantity * sls_price
OR sls_sales IS NULL OR sls_quantity IS NULL OR sls_price IS NULL
OR sls_sales <= 0 or sls_quantity <= 0 or sls_price <= 0;

SELECT 'ERP' AS Message;

SELECT DISTINCT
bdate
FROM silver.erp_cust_az12
WHERE bdate < '1924-01-01' OR bdate > SYSDATE();

SELECT DISTINCT gen
FROM silver.erp_cust_az12;

SELECT
cid
FROM silver.erp_loc_a101;

-- cntry
SELECT DISTINCT
cntry
FROM silver.erp_loc_a101;

-- erp_px_cat_g1v2

-- Spaces?
SELECT *
FROM silver.erp_px_cat_g1v2
WHERE cat != TRIM(cat) OR subcat != TRIM(subcat) OR maintenance != TRIM(maintenance);

-- Standardisation & consistency
SELECT DISTINCT
cat
FROM silver.erp_px_cat_g1v2
ORDER BY cat;

SELECT DISTINCT
subcat
FROM silver.erp_px_cat_g1v2
ORDER BY subcat;

SELECT DISTINCT
maintenance
FROM silver.erp_px_cat_g1v2;
