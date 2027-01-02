---------------------------
--VALIDATION For GOLD Layer
---------------------------

SELECT DISTINCT
	ci.cst_gndr,
	ca.gen,
	CASE WHEN ci.cst_gndr != 'n/a' THEN ci.cst_gndr 
		 ELSE COALESCE(ca.gen,'n/a')
	END AS gen
FROM silver.crm_cust_info AS ci
LEFT JOIN silver.erp_cust_az12 AS ca
ON ci.cst_key = ca.cid
ORDER BY 1,2


--

SELECT DISTINCT gender FROM gold.dim_customers



SELECT * FROM silver.crm_prd_info AS pin
LEFT JOIN
silver.erp_px_cat_g1v2 AS pc
ON pin.cat_id = pc.id
WHERE pin.cat_id != pc.id


--

SELECT prd_key,COUNT(*) FROM (
SELECT
	pn.prd_id,
	pn.cat_id,
	pn.prd_key,
	pn.prd_name,
	pn.prd_cost,
	pn.prd_line,
	pn.prd_start_dt,
	pc.cat,
	pc.subcat,
	pc.maintenance
FROM silver.crm_prd_info as pn
LEFT JOIN silver.erp_px_cat_g1v2 AS pc
ON pn.cat_id = pc.id
WHERE prd_end_dt IS NULL)t
GROUP BY prd_key
HAVING COUNT(*) > 1


--

SELECT * FROM gold.fact_sales




--


SELECT * FROM gold.fact_sales AS s
LEFT JOIN gold.dim_customers AS c
ON s.customer_key = c.customer_key
LEFT JOIN gold.dim_products AS p
ON s.product_key = p.product_key





--

SELECT * FROM gold.fact_sales AS s
LEFT JOIN gold.dim_customers AS c
ON s.customer_key = c.customer_key
WHERE c.customer_key IS NULL
--
SELECT * FROM gold.fact_sales AS s
LEFT JOIN gold.dim_products AS p
ON s.product_key = p.product_key
WHERE p.product_key IS NULL
