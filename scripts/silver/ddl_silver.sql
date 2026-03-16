DROP TABLE IF EXISTS silver.crm_cust_info;

CREATE TABLE silver.crm_cust_info (
    cst_id INT,
    cst_key CHAR(50) CHARACTER SET UTF8MB4,
    cst_firstname CHAR(50) CHARACTER SET UTF8MB4,
    cst_lastname CHAR(50) CHARACTER SET UTF8MB4,
    cst_marital_status CHAR(50) CHARACTER SET UTF8MB4,
    cst_gndr CHAR(50) CHARACTER SET UTF8MB4,
    cst_create_date DATE,
    dwh_create_date DATETIME DEFAULT (SYSDATE())
);

DROP TABLE IF EXISTS silver.crm_prd_info;
CREATE TABLE silver.crm_prd_info (
    prd_id INT,
    cat_id CHAR(50) CHARACTER SET UTF8MB4,
    prd_key CHAR(50) CHARACTER SET UTF8MB4,
    prd_nm CHAR(50) CHARACTER SET UTF8MB4,
    prd_cost INT,
    prd_line CHAR(50) CHARACTER SET UTF8MB4,
    prd_start_dt DATE,
    prd_end_dt DATE,
    dwh_create_date DATETIME DEFAULT (SYSDATE())
);


DROP TABLE IF EXISTS silver.crm_sales_details;

CREATE TABLE silver.crm_sales_details (
    sls_ord_num CHAR(50) CHARACTER SET UTF8MB4,
    sls_prd_key CHAR(50) CHARACTER SET UTF8MB4,
    sls_cust_id INT,
    sls_order_dt DATE,
    sls_ship_dt DATE,
    sls_due_dt DATE,
    sls_sales INT,
    sls_quantity INT,
    sls_price INT,
    dwh_create_date DATETIME DEFAULT (CURDATE())
);

DROP TABLE IF EXISTS silver.erp_cust_az12;
CREATE TABLE silver.erp_cust_az12 (
    cid CHAR(50) CHARACTER SET UTF8MB4,
    bdate DATE,
    gen CHAR(7) CHARACTER SET UTF8MB4,
    dwh_create_date DATETIME DEFAULT (SYSDATE())
);

DROP TABLE IF EXISTS silver.erp_loc_a101;
CREATE TABLE silver.erp_loc_a101 (
    cid CHAR(50) CHARACTER SET UTF8MB4,
    cntry CHAR(50) CHARACTER SET UTF8MB4,
    dwh_create_date DATETIME DEFAULT (SYSDATE())
);

DROP TABLE IF EXISTS silver.erp_px_cat_g1v2;
CREATE TABLE silver.erp_px_cat_g1v2 (
    id CHAR(50) CHARACTER SET UTF8MB4,
    cat CHAR(50) CHARACTER SET UTF8MB4,
    subcat CHAR(50) CHARACTER SET UTF8MB4,
    maintenance CHAR(50) CHARACTER SET UTF8MB4,
    dwh_create_date DATETIME DEFAULT (SYSDATE())
);
