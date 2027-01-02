-- Checking If there is any Nulls
SELECT 
	*
FROM bronze.crm_sales_details
WHERE sls_sales IS NULL


-- CHecking If there is any spaces

SELECT
    sls_ord_num,
    sls_prd_key,
    sls_cust_id,
    sls_order_dt,
    sls_ship_dt,
    sls_due_dt,
    sls_sales,
    sls_quantity,
    sls_price
From bronze.crm_sales_details
WHERE sls_prd_key != TRIM(sls_prd_key)


-- Data Standarization & Consisitency
SELECT DISTINCT prd_line
FROM bronze.crm_prd_info

-- Checking for Nulls or Negative Nubmers
SELECT sls_price
FROM bronze.crm_sales_details
WHERE sls_price < 0 OR sls_price IS NULL



--

SELECT 
	* 
FROM bronze.crm_sales_details
WHERE sls_order_dt > sls_ship_dt

-- Checking If there is any Problem with The Supposedly Joining Tables #1

SELECT
    sls_ord_num,
    sls_prd_key,
    sls_cust_id,
    sls_order_dt,
    sls_ship_dt,
    sls_due_dt,
    sls_sales,
    sls_quantity,
    sls_price
From bronze.crm_sales_details
WHERE sls_prd_key NOT IN (SELECT prd_key FROM silver.crm_prd_info)



-- Checking If there is any Problem with The Supposedly Joining Tables #2

SELECT
    sls_ord_num,
    sls_prd_key,
    sls_cust_id,
    sls_order_dt,
    sls_ship_dt,
    sls_due_dt,
    sls_sales,
    sls_quantity,
    sls_price
From bronze.crm_sales_details
WHERE sls_cust_id NOT IN (SELECT cst_id FROM silver.crm_cust_info)


-- Check for Invalid Dates

SELECT
NULLIF(sls_ship_dt,0) sls_ship_dt
FROM silver.crm_sales_details
WHERE sls_ship_dt <= 0
OR LEN(sls_ship_dt) != 8
OR sls_ship_dt > 20500101
OR sls_ship_dt < 19000101


SELECT *
FROM silver.crm_sales_details
WHERE sls_order_dt > sls_ship_dt
OR sls_order_dt > sls_due_dt


-- Checking If there is Nulls Zeros or any inconesestant Data after checking with the Businsse

SELECT DISTINCT
        sls_price,
        sls_sales, 
        sls_quantity
FROM silver.crm_sales_details
WHERE sls_sales != (sls_quantity * sls_price)
OR sls_sales <= 0 OR sls_sales IS NULL
OR sls_quantity <= 0 OR sls_quantity IS NULL
OR sls_price <= 0 OR sls_price IS NULL
ORDER BY sls_sales,sls_quantity,sls_price


--

SELECT 
    CASE WHEN cid LIKE 'NAS%'
    THEN SUBSTRING(cid,4,LEN(cid))
    ELSE cid
    END AS cid,
    bdate,
    gen
FROM bronze.erp_cust_az12

SELECT * FROM bronze.crm_cust_info


-- Data Standrdization & Consistency Assurance 
SELECT DISTINCT CASE 
        WHEN TRIM(cntry) = 'DE' THEN 'Germany'
        WHEN TRIM(cntry) IN ('US','USA') THEN 'United States'
        WHEN TRIM(cntry) = '' OR TRIM(cntry) IS NULL Then 'n/a'
        ELSE TRIM(cntry)
        END AS cntry
FROM bronze.erp_loc_a101



INSERT INTO silver.erp_px_cat_g1v2 (id,cat,subcat,maintenance)
SELECT 
    id,
    cat,
    subcat,
    maintenance
FROM bronze.erp_px_cat_g1v2
