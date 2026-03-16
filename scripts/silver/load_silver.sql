/* Remarks:
Major tasks done in this script:
- standardise the column entries
- handle duplicates in PRIMARY KEY
- put a default for missing values
- remove spaces around data
- handle mixed cases (UPPERlower)
 */

-- Load cleaned data into silver layer
TRUNCATE TABLE silver.crm_cust_info;
INSERT INTO silver.crm_cust_info (
    cst_id,
    cst_key,
    cst_firstname,
    cst_lastname,
    cst_marital_status,
    cst_gndr,
    cst_create_date
)

SELECT
cst_id,
cst_key,
-- REMOVE SPACES
TRIM(cst_firstname) AS cst_firstname,
TRIM(cst_lastname) AS cst_lastname,
-- REMOVE SPACES
-- Standardisation
-- HANDLE MISSINGS
CASE WHEN UPPER(TRIM(cst_marital_status)) = 'S' THEN 'Single'
     WHEN UPPER(TRIM(cst_marital_status)) = 'M' THEN 'Married'
     ELSE 'NA'
END cst_marital_status,
CASE WHEN UPPER(TRIM(cst_gndr)) = 'F' THEN 'Female'
     WHEN UPPER(TRIM(cst_gndr)) = 'M' THEN 'Male'
     ELSE 'NA'
END cst_gndr,
cst_create_date
FROM (
    -- REMOVE DUPLICATES
    SELECT *, ROW_NUMBER() OVER (PARTITION BY cst_id ORDER BY cst_create_date DESC) AS flag_last
    FROM bronze.crm_cust_info
    WHERE cst_id IS NOT NULL
) AS t
WHERE flag_last = 1;

-- Load cleaned data into the prd_info table
-- Handled missing values
-- Created new features from prd_key to match other tables
-- Standardised the prd_line by removing possible spaces and ensuring case
-- Fixed faulty end_dt by using constant rule (end before next staart)

TRUNCATE TABLE silver.crm_prd_info;
INSERT INTO silver.crm_prd_info (
    prd_id,
    cat_id,
    prd_key,
    prd_nm,
    prd_cost,
    prd_line,
    prd_start_dt,
    prd_end_dt
)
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

TRUNCATE TABLE silver.crm_sales_details;
INSERT INTO silver.crm_sales_details (
    sls_ord_num,
    sls_prd_key,
    sls_cust_id,
    sls_order_dt,
    sls_ship_dt,
    sls_due_dt,
    sls_sales,
    sls_quantity,
    sls_price
)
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
-- WHEN sls_price < 0 THEN ABS(sls_price)
ELSE sls_price
END AS sls_price
FROM bronze.crm_sales_details;


TRUNCATE TABLE silver.erp_cust_az12;
INSERT INTO silver.erp_cust_az12 (
    cid,
    bdate,
    gen
)
SELECT
CASE WHEN cid LIKE 'NAS%' THEN SUBSTRING(cid, 4, LENGTH(cid))
     ELSE cid
END AS cid, -- clean up the cid
CASE WHEN bdate > SYSDATE() THEN NULL --future birthdates
ELSE bdate
END AS bdate,
CASE WHEN UPPER(TRIM(gen)) IN ('F', 'FEMALE') THEN 'Female'
     WHEN UPPER(TRIM(gen)) IN ('M', 'MALE') THEN 'Male'
     ELSE 'NA'
END AS gen -- standardise the gender
FROM bronze.erp_cust_az12;


TRUNCATE TABLE silver.erp_loc_a101;
INSERT INTO silver.erp_loc_a101 (
    cid,
    cntry
)
SELECT
REPLACE(cid,'-', '') cid,
CASE WHEN TRIM(cntry) = 'DE' THEN 'Germany'
     WHEN TRIM(cntry) IN ('US', 'USA') THEN 'United States'
     WHEN TRIM(cntry) = '' OR cntry IS NULL THEN 'NA'
     ELSE TRIM(cntry)
END AS cntry
FROM bronze.erp_loc_a101;


TRUNCATE TABLE silver.erp_px_cat_g1v2;
INSERT INTO silver.erp_px_cat_g1v2 (
    id,
    cat,
    subcat,
    maintenance
)
SELECT
id,
cat,
subcat,
maintenance
FROM bronze.erp_px_cat_g1v2;
