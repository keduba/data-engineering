SELECT 'Creating the Bronze layer' AS Message;

SELECT 'Truncate the customer info table' AS '';
TRUNCATE TABLE bronze.crm_cust_info;

SELECT 'Loading the CRM data' AS '';
LOAD DATA INFILE '/var/lib/mysql-files/source_crm/cust_info.csv'
INTO TABLE crm_cust_info
FIELDS TERMINATED BY ','
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(@cst_id,cst_key,cst_firstname,cst_lastname,cst_marital_status,cst_gndr,@cst_create_date)
SET 
    cst_id = NULLIF(TRIM(@cst_id),''),
    cst_create_date = CASE
              WHEN TRIM(@cst_create_date) REGEXP '^[0-9]+$' THEN TRIM(@cst_create_date)
              WHEN TRIM(@cst_create_date) IN ('', '\n') THEN NULL
              ELSE NULL
            END;


SELECT 'Truncate the product info table';
TRUNCATE TABLE bronze.crm_prd_info;


LOAD DATA INFILE '/var/lib/mysql-files/source_crm/prd_info.csv'
INTO TABLE crm_prd_info
FIELDS TERMINATED BY ','
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(@prd_id,prd_key,prd_nm,@prd_cost,prd_line,prd_start_dt,@prd_end_dt)

SET
    prd_id = NULLIF(TRIM(@prd_id),''),
    prd_cost = NULLIF(TRIM(@prd_cost),''),
    prd_end_dt = CASE
              WHEN TRIM(@prd_end_dt) REGEXP '^[0-9]+$' THEN TRIM(@prd_end_dt)
              WHEN TRIM(@prd_end_dt) IN ('', '\n') THEN NULL
              ELSE NULL
            END;


SELECT 'Truncate the sales details table';
TRUNCATE TABLE bronze.crm_sales_details;

LOAD DATA INFILE '/var/lib/mysql-files/source_crm/sales_details.csv'
INTO TABLE crm_sales_details
FIELDS TERMINATED BY ','
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(sls_ord_num,sls_prd_key,sls_cust_id,sls_order_dt,sls_ship_dt,sls_due_dt,@sls_sales,sls_quantity,@sls_price)
SET
    sls_sales = NULLIF(TRIM(@sls_sales),''),
-- for the item at the end of the line
    sls_price = CASE
              WHEN TRIM(@sls_price) REGEXP '^[0-9]+$' THEN TRIM(@sls_price)
              WHEN TRIM(@sls_price) IN ('', '\n') THEN NULL
              ELSE NULL
            END;

SELECT 'Loading the ERP data';
SELECT 'Truncate the customer info table' AS '';
TRUNCATE TABLE bronze.erp_cust_az12;

LOAD DATA INFILE '/var/lib/mysql-files/source_erp/cust_az12.csv'
INTO TABLE erp_cust_az12
FIELDS TERMINATED BY ','
LINES TERMINATED BY '\n'
IGNORE 1 LINES;
-- (@cst_id,cst_key,cst_firstname,cst_lastname,cst_marital_status,cst_gndr,@cst_create_date)
-- SET 
--     cst_id = NULLIF(TRIM(@cst_id),''),
--     cst_create_date = CASE
--               WHEN TRIM(@cst_create_date) REGEXP '^[0-9]+$' THEN TRIM(@cst_create_date)
--               WHEN TRIM(@cst_create_date) IN ('', '\n') THEN NULL
--               ELSE NULL
--             END;


SELECT 'Loading the ERP data' AS Message;
SELECT 'Truncate the customer info table' AS '';
TRUNCATE TABLE bronze.erp_cust_az12;

SELECT 'Loading the data';
LOAD DATA INFILE '/var/lib/mysql-files/source_erp/cust_az12.csv'
INTO TABLE erp_cust_az12
FIELDS TERMINATED BY ','
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(cid,bdate,@gen)
SET 
--     cst_id = NULLIF(TRIM(@cst_id),''),
    gen = CASE
           WHEN TRIM(@gen) REGEXP '^[0-9]+$' THEN TRIM(@gen)
           WHEN TRIM(@gen) IN ('', '\n') THEN NULL
              ELSE NULL
           END;


SELECT 'Truncate the location info table' AS '';
TRUNCATE TABLE bronze.erp_loc_a101;

SELECT 'Loading the data';
LOAD DATA INFILE '/var/lib/mysql-files/source_erp/loc_a101.csv'
INTO TABLE erp_loc_a101
FIELDS TERMINATED BY ','
LINES TERMINATED BY '\n'
IGNORE 1 LINES;


SELECT 'Truncate the product category table' AS '';
TRUNCATE TABLE bronze.erp_px_cat_g1v2;

SELECT 'Loading the data';
LOAD DATA INFILE '/var/lib/mysql-files/source_erp/px_cat_g1v2.csv'
INTO TABLE erp_px_cat_g1v2
FIELDS TERMINATED BY ','
LINES TERMINATED BY '\n'
IGNORE 1 LINES;
