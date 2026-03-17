SET GLOBAL local_infile = 1;

-- Load data from CSV file into zepto_product_inventory table
-- Change the file path below according to your system location

LOAD DATA LOCAL INFILE 'E:/Projects/SQL/zepto-ecommerce-sql-analysis/dataset/zepto_product_inventory.csv'
INTO TABLE zepto_product_inventory
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS;

SELECT * FROM zepto_product_inventory;