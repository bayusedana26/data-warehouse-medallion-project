-- Enable local_infile if not already enabled
SHOW VARIABLES LIKE 'local_infile';
SET GLOBAL local_infile = 1;

-- Load data into bronze_crm_cust_info table and so on for other tables
-- Make sure to adjust the file paths as necessary for your environment
-- Truncate tables before loading if needed

load data local infile '/Users/bayusedana/Documents/GitHub/Data Warehouse/datasets/source_crm/cust_info.csv'
into table bronze_crm_cust_info
fields terminated by ','
enclosed by '"'
lines terminated by '\r\n'
ignore 1 lines

SHOW CREATE TABLE bronze_crm_cust_info;

select * from bronze_crm_cust_info

select count(*) from bronze_crm_cust_info

load data local infile '/Users/bayusedana/Documents/GitHub/Data Warehouse/datasets/source_crm/prd_info.csv'
into table bronze_crm_prd_info
fields terminated by ','
enclosed by '"'
lines terminated by '\r\n'
ignore 1 lines

show create table bronze_crm_prd_info

select * from bronze_crm_prd_info bcpi 

select count(*) from bronze_crm_prd_info bcpi 

load data local infile '/Users/bayusedana/Documents/GitHub/Data Warehouse/datasets/source_crm/sales_details.csv'
into table bronze_crm_sales_details
fields terminated by ','
enclosed by '"'
lines terminated by '\r\n'
ignore 1 lines

show create table bronze_crm_sales_details

select * from bronze_crm_sales_details bcsd 

select count(*) from bronze_crm_sales_details bcsd

load data local infile '/Users/bayusedana/Documents/GitHub/Data Warehouse/datasets/source_erp/CUST_AZ12.csv'
into table bronze_erp_cust_az12
fields terminated by ','
enclosed by '"'
lines terminated by '\r\n'
ignore 1 lines

show create table bronze_erp_cust_az12

SELECT * FROM bronze_erp_cust_az12 beca

select count(*) from bronze_erp_cust_az12 beca

load data local infile '/Users/bayusedana/Documents/GitHub/Data Warehouse/datasets/source_erp/LOC_A101.csv'
into table bronze_erp_loc_a101
fields terminated by ','
enclosed by '"'
lines terminated by '\r\n'
ignore 1 lines

show create table bronze_erp_loc_a101

select * from bronze_erp_loc_a101 bela 

select count(*) from bronze_erp_loc_a101 bela  

load data local infile '/Users/bayusedana/Documents/GitHub/Data Warehouse/datasets/source_erp/PX_CAT_G1V2.csv'
into table bronze_erp_px_cat_g1v2 
fields terminated by ','
enclosed by '"'
lines terminated by '\r\n'
ignore 1 lines

show create table bronze_erp_px_cat_g1v2

SELECT * from bronze_erp_px_cat_g1v2 bepcgv 

select count(*) from bronze_erp_px_cat_g1v2 bepcgv 

-- Create a stored procedure to load all bronze tables
-- This allows for easy reloading of data when needed
-- But not allowed in some managed database services
CREATE PROCEDURE sp_load_all_bronze()
BEGIN
    -- CRM
    TRUNCATE bronze_crm_cust_info;
    LOAD DATA LOCAL INFILE '/Users/bayusedana/Documents/GitHub/Data Warehouse/datasets/source_crm/cust_info.csv'
    INTO TABLE bronze_crm_cust_info
    FIELDS TERMINATED BY ','
    ENCLOSED BY '"'
    LINES TERMINATED BY '\r\n'
    IGNORE 1 LINES;

    TRUNCATE bronze_crm_prd_info;
    LOAD DATA LOCAL INFILE '/Users/bayusedana/Documents/GitHub/Data Warehouse/datasets/source_crm/prd_info.csv'
    INTO TABLE bronze_crm_prd_info
    FIELDS TERMINATED BY ','
    ENCLOSED BY '"'
    LINES TERMINATED BY '\r\n'
    IGNORE 1 LINES;

    TRUNCATE bronze_crm_sales_details;
    LOAD DATA LOCAL INFILE '/Users/bayusedana/Documents/GitHub/Data Warehouse/datasets/source_crm/sales_details.csv'
    INTO TABLE bronze_crm_sales_details
    FIELDS TERMINATED BY ','
    ENCLOSED BY '"'
    LINES TERMINATED BY '\r\n'
    IGNORE 1 LINES;

    -- ERP
    TRUNCATE bronze_erp_cust_az12;
    LOAD DATA LOCAL INFILE '/Users/bayusedana/Documents/GitHub/Data Warehouse/datasets/source_erp/CUST_AZ12.csv'
    INTO TABLE bronze_erp_cust_az12
    FIELDS TERMINATED BY ','
    ENCLOSED BY '"'
    LINES TERMINATED BY '\r\n'
    IGNORE 1 LINES;

    TRUNCATE bronze_erp_loc_a101;
    LOAD DATA LOCAL INFILE '/Users/bayusedana/Documents/GitHub/Data Warehouse/datasets/source_erp/LOC_A101.csv'
    INTO TABLE bronze_erp_loc_a101
    FIELDS TERMINATED BY ','
    ENCLOSED BY '"'
    LINES TERMINATED BY '\r\n'
    IGNORE 1 LINES;

    TRUNCATE bronze_erp_px_cat_g1v2;
    LOAD DATA LOCAL INFILE '/Users/bayusedana/Documents/GitHub/Data Warehouse/datasets/source_erp/PX_CAT_G1V2.csv'
    INTO TABLE bronze_erp_px_cat_g1v2
    FIELDS TERMINATED BY ','
    ENCLOSED BY '"'
    LINES TERMINATED BY '\r\n'
    IGNORE 1 LINES;
END 

-- Call the procedure to load all bronze tables
CALL sp_load_all_bronze();