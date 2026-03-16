-- Check for nulls or duplcates in Primary Key
-- Expectation: No Result

-- first data: cst_id
SELECT cst_id, COUNT(*)
FROM bronze.crm_cust_info
GROUP BY cst_id
HAVING COUNT(*) > 1;

-- Check for unwanted spaces
-- Expectation: No results
SELECT cst_firstname
From bronze.crm_cust_info
Where cst_firstname != TRIM(cst_firstname);

-- Solution
-- use partition by with window function to rank and rearrange all the values by date. 

SELECT
cst_id,
cst_key,
TRIM(cst_firstname) AS cst_firstname,
TRIM(cst_lastname) AS cst_lastname,
-- Standardisation
-- take care of spaces around text and possible mix of cases.
CASE WHEN UPPER(TRIM(cst_marital_status)) = 'S' THEN 'Single'
     WHEN UPPER(TRIM(cst_marital_status)) = 'M' THEN 'Married'
     ELSE 'NA'
END cst_marital_status,
CASE WHEN UPPER(TRIM(cst_gndr)) = 'F' THEN 'Female'
     WHEN UPPER(TRIM(cst_gndr)) = 'M' THEN 'Male'
     ELSE 'NA' 
        --NULLIF(TRIM(cst_gndr),'') AS cst_gndr,
END cst_gndr,
cst_create_date
FROM (
    SELECT *, ROW_NUMBER() OVER (PARTITION BY cst_id ORDER BY cst_create_date DESC) AS flag_last
    FROM bronze.crm_cust_info
) AS t
WHERE flag_last = 1;


-- : prd_id
SELECT prd_id, COUNT(*)
FROM bronze.crm_prd_info
GROUP BY prd_id
HAVING COUNT(*) > 1 OR prd_id IS NULL;

SELECT prd_key
FROM bronze.crm_prd_info
WHERE prd_key != TRIM(prd_key);

SELECT prd_nm
FROM bronze.crm_prd_info
WHERE prd_nm != TRIM(prd_nm);

SELECT prd_cost, COUNT(*)
FROM bronze.crm_prd_info
WHERE prd_cost < 0 OR prd_cost IS NULL;
-- need to remove the null values

SELECT prd_line
FROM bronze.crm_prd_info
WHERE prd_line != TRIM(prd_line);

-- the end should be before the next start
SELECT prd_end_dt
FROM bronze.crm_prd_info
WHERE prd_end_dt < prd_start_dt;

SELECT prd_start_dt
FROM bronze.crm_prd_info
WHERE prd_start_dt != TRIM(prd_start_dt);

/*===
Break the prd_key into its components
===*/

SELECT
prd_id,
REPLACE(SUBSTRING(prd_key, 1, 5), '-', '_') AS cat_id,
SUBSTRING(prd_key, 7, CHAR_LENGTH(RTRIM(prd_key))) AS prd_key,
prd_nm,
IFNULL(prd_cost, 0) AS prd_cost,
CASE WHEN UPPER(TRIM(prd_line)) = 'M' THEN 'Mountain'
     WHEN UPPER(TRIM(prd_line)) = 'R' THEN 'Road'
     WHEN UPPER(TRIM(prd_line)) = 'S' THEN 'Other Sales'
     WHEN UPPER(TRIM(prd_line)) = 'T' THEN 'Touring'
     ELSE 'NA'
END AS prd_line,
CAST(prd_start_dt AS DATE) AS prd_start_dt,
CAST(
     SUBDATE(LEAD(prd_start_dt) OVER (PARTITION BY prd_key ORDER BY prd_start_dt), INTERVAL 1 DAY) 
     AS DATE) AS prd_end_dt
FROM bronze.crm_prd_info;


/* == Sales_details */

SELECT
sls_prd_key,
sls_cust_id,
sls_sales
FROM bronze.crm_sales_details
WHERE   sls_prd_key NOT IN (SELECT prd_key FROM silver.crm_prd_info);

-- date checks
-- sales order date
SELECT
NULLIF(sls_order_dt) sls_order_dt
FROM bronze.crm_sales_details
WHERE sls_order_dt <= 0 
   OR LENGTH(sls_order_dt) != 8
   OR sls_order_dt > 20300101
   OR sls_order_dt < 19900101;

-- check order dates higher than shipping or due dates.

SELECT *
FROM bronze.crm_sales_details
WHERE sls_order_dt > sls_ship_dt
OR sls_order_dt > sls_due_dt;

-- check that sales, quantity and price make sense
-- non-negative, zero or null.
-- sales = quantity * price
Select Distinct
sls_sales,
sls_quantity,
sls_price
from bronze.crm_sales_details
WHERE sls_sales != sls_quantity * sls_price
OR sls_sales IS NULL OR sls_quantity IS NULL OR sls_price IS NULL
OR sls_sales <= 0 or sls_quantity <= 0 or sls_price <= 0;

SELECT
sls_ord_num,
sls_prd_key,
sls_cust_id,
CASE WHEN sls_order_dt = 0
     OR LENGTH(sls_order_dt) != 8 THEN NULL
ELSE CAST(CAST(sls_order_dt as CHAR) AS DATE)
END AS sls_order_dt,
CASE WHEN sls_ship_dt = 0
     OR LENGTH(sls_ship_dt) != 8 THEN NULL
ELSE CAST(CAST(sls_ship_dt as CHAR) AS DATE)
END AS sls_ship_dt,
CASE WHEN sls_due_dt = 0
     OR LENGTH(sls_due_dt) != 8 THEN NULL
ELSE CAST(CAST(sls_due_dt as CHAR) AS DATE)
END AS sls_due_dt,
CASE WHEN sls_sales <= 0 OR sls_sales IS NULL OR sls_sales != sls_quantity * ABS(sls_price)
     THEN sls_quantity * sls_price
ELSE sls_sales
END AS sls_sales,
sls_quantity,
CASE WHEN sls_price IS NULL OR sls_price <= 0
     THEN sls_sales / NULLIF(sls_quantity, 0)
     ELSE sls_price
END AS sls_price
FROM bronze.crm_sales_details;

-- erp_cust_az12
-- cid
Select
cid
FROM bronze.erp_cust_az12
WHERE cid LIKE 'AW000%';

-- bdate
SELECT DISTINCT
bdate
FROM bronze.erp_cust_az12
WHERE bdate < '1924-01-01' OR bdate > SYSDATE();

-- Data Standardisation & Consistency
SELECT DISTINCT gen
FROM bronze.erp_cust_az12;

-- FIX
SELECT
CASE WHEN cid LIKE 'NAS%' THEN SUBSTRING(cid, 4, LENGTH(cid))
     ELSE cid
END AS cid,
CASE WHEN bdate > SYSDATE() THEN NULL
ELSE bdate
END AS bdate,
CASE WHEN UPPER(TRIM(gen)) IN ('F', 'FEMALE') THEN 'Female'
     WHEN UPPER(TRIM(gen)) IN ('M', 'MALE') THEN 'Male'
     ELSE 'NA'
END AS gen
FROM bronze.erp_cust_az12;


-- erp_loc_a101
-- cid
SELECT
cid
FROM bronze.erp_loc_a101;

-- cntry
SELECT DISTINCT
cntry
FROM bronze.erp_loc_a101;


-- FIX
SELECT
REPLACE(cid,'-', '') cid,
CASE WHEN TRIM(cntry) = 'DE' THEN 'Germany'
     WHEN TRIM(cntry) IN ('US', 'USA') THEN 'United States'
     WHEN TRIM(cntry) = '' OR cntry IS NULL THEN 'NA'
     ELSE TRIM(cntry)
END AS cntry -- Normalise and standardise cntry
FROM bronze.erp_loc_a101;


--- erp_px_cat_g1v2
SELECT
id,
cat,
subcat,
maintenance
FROM bronze.erp_px_cat_g1v2;

-- Spaces?
SELECT *
FROM bronze.erp_px_cat_g1v2
WHERE cat != TRIM(cat) OR subcat != TRIM(subcat) OR maintenance != TRIM(maintenance);

-- Standardisation & consistency
SELECT DISTINCT
cat
FROM bronze.erp_px_cat_g1v2
ORDER BY cat;

SELECT DISTINCT
subcat
FROM bronze.erp_px_cat_g1v2
ORDER BY subcat;

SELECT DISTINCT
maintenance
FROM bronze.erp_px_cat_g1v2;
