CREATE DATABASE IF NOT EXISTS zepto_analysis;
USE zepto_analysis;

CREATE TABLE zepto_product_inventory (
    category VARCHAR(100),
    name VARCHAR(255),
    mrp INT, 
    discountPercent INT,
    availableQuantity INT,
    discountedSellingPrice INT, 
    weightInGms INT,
    outOfStock BOOLEAN,
    quantity INT
);