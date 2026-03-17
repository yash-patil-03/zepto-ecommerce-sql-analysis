USE zepto_analysis;

-- ============================================================
--  PART 1 -- Data Retrieval & Filtering
--  (SELECT · WHERE · ORDER BY · LIKE)
-- ============================================================

-- 1. Display all records from the table.
SELECT * FROM zepto_product_inventory;

-- 2. Show only the name and mrp of all products.
SELECT name, mrp FROM zepto_product_inventory;

-- 3. List all products where category = 'Fruits & Vegetables'.
SELECT *
FROM zepto_product_inventory
WHERE Category = 'Fruits & Vegetables';

-- 4. Find products where mrp is greater than 3000.
SELECT * FROM zepto_product_inventory WHERE mrp > 3000;

-- 5. Show products where discountPercent is 15.
SELECT * FROM zepto_product_inventory WHERE discountPercent = 15;

-- 6. Display products where outOfStock is FALSE.
SELECT * FROM zepto_product_inventory WHERE outOfStock = FALSE;

-- 7. List the names of products with weightInGms greater than 500.
SELECT name, weightInGms FROM zepto_product_inventory WHERE weightInGms > 500;

-- 8. Find products where availableQuantity is less than 5.
SELECT name, availableQuantity FROM zepto_product_inventory WHERE availableQuantity < 5;

-- 9. Show distinct categories available in the table.
SELECT DISTINCT category FROM zepto_product_inventory ORDER BY category;

-- 10. Count the total number of products.
SELECT COUNT(*) AS total_products FROM zepto_product_inventory;

-- 11. Display products sorted by mrp in ascending order.
SELECT name, mrp FROM zepto_product_inventory ORDER BY mrp ASC;

-- 12. Display products sorted by discountPercent in descending order.
SELECT name, discountPercent FROM zepto_product_inventory ORDER BY discountPercent DESC;

-- 13. Show top 10 most expensive products based on mrp.
SELECT name, mrp FROM zepto_product_inventory ORDER BY mrp DESC LIMIT 10;

-- 14. Find products where name starts with the letter 'T'.
SELECT * FROM zepto_product_inventory WHERE name LIKE 'T%';

-- 15. Count how many products are out of stock.
SELECT COUNT(*) AS out_of_stock_count
FROM zepto_product_inventory
WHERE outOfStock = TRUE;

-- 16. Show products where quantity is greater than 50.
SELECT * FROM zepto_product_inventory WHERE quantity > 50;

-- 17. Find products where mrp is between 2000 and 4000.
SELECT * FROM zepto_product_inventory WHERE mrp BETWEEN 2000 AND 4000;

-- 18. Display products where discountedSellingPrice is less than 1500.
SELECT * FROM zepto_product_inventory WHERE discountedSellingPrice < 1500;

-- 19. List products where weightInGms equals 1000.
SELECT * FROM zepto_product_inventory WHERE weightInGms = 1000;

-- 20. Show all products whose category contains the word 'Vegetables'.
SELECT * FROM zepto_product_inventory WHERE category LIKE '%Vegetables%';

-- 21. Show products whose names contain the word 'Coconut'.
SELECT * FROM zepto_product_inventory WHERE name LIKE '%Coconut%';


-- ============================================================
--  PART 2 -- Aggregation & Analytical Queries
--  (GROUP BY · HAVING · Aggregate Functions)
-- ============================================================

-- 22. Find the maximum mrp in each category.
SELECT category, MAX(mrp) AS max_mrp
FROM zepto_product_inventory
GROUP BY category
ORDER BY max_mrp DESC;

-- 23. Find the minimum discountedSellingPrice in each category.
SELECT category, MIN(discountedSellingPrice) AS min_price
FROM zepto_product_inventory
GROUP BY category
ORDER BY min_price;

-- 24. Count the number of products in each category.
SELECT category, COUNT(*) AS product_count
FROM zepto_product_inventory
GROUP BY category
ORDER BY product_count DESC;

-- 25. Calculate the average mrp of all products.
SELECT ROUND(AVG(mrp), 2) AS average_mrp FROM zepto_product_inventory;

-- 26. Show total available quantity of products category-wise.
SELECT category, SUM(availableQuantity) AS total_quantity
FROM zepto_product_inventory
GROUP BY category
ORDER BY total_quantity DESC;

-- 27. Find products where the difference between mrp and discountedSellingPrice is greater than 1000.
SELECT name, category, mrp, discountedSellingPrice,
       (mrp - discountedSellingPrice) AS discount_amount
FROM zepto_product_inventory
WHERE (mrp - discountedSellingPrice) > 1000
ORDER BY discount_amount DESC;

-- 28. Display products with discount greater than the average discount.
SELECT name, category, discountPercent
FROM zepto_product_inventory
WHERE discountPercent > (SELECT AVG(discountPercent) FROM zepto_product_inventory)
ORDER BY discountPercent DESC;

-- 29. Show categories having more than 50 products.
SELECT category, COUNT(*) AS product_count
FROM zepto_product_inventory
GROUP BY category
HAVING COUNT(*) > 50
ORDER BY product_count DESC;

-- 30. Find top 5 products with highest discount percent.
SELECT name, discountPercent
FROM zepto_product_inventory
ORDER BY discountPercent DESC
LIMIT 5;

-- 31. Display total inventory weight (weightInGms * availableQuantity) for each product.
SELECT name, category,
       (weightInGms * availableQuantity) AS total_inventory_weight_gms
FROM zepto_product_inventory
ORDER BY total_inventory_weight_gms DESC;

-- 32. Find products where discountedSellingPrice is less than 50% of mrp.
SELECT name, category, mrp, discountedSellingPrice,
       ROUND((discountedSellingPrice / mrp) * 100, 2) AS price_pct_of_mrp
FROM zepto_product_inventory
WHERE discountedSellingPrice < (0.5 * mrp)
ORDER BY price_pct_of_mrp;

-- 33. Calculate total stock value (discountedSellingPrice * availableQuantity) for each product.
SELECT name, category,
       (discountedSellingPrice * availableQuantity) AS total_stock_value
FROM zepto_product_inventory
ORDER BY total_stock_value DESC;

-- 34. Display the category with the highest average discount.
SELECT category, AVG(discountPercent) AS Avg_Discount 
FROM zepto_product_inventory
GROUP BY Category 
ORDER BY Avg_Discount DESC 
LIMIT 1;

-- 35. Show products where availableQuantity is zero but outOfStock is FALSE.
SELECT * FROM zepto_product_inventory
WHERE availableQuantity = 0 AND outOfStock = FALSE;

-- 36. Find categories where total stock value exceeds 1,00,000.
SELECT category,
       SUM(discountedSellingPrice * availableQuantity) AS total_stock_value
FROM zepto_product_inventory
GROUP BY category
HAVING SUM(discountedSellingPrice * availableQuantity) > 100000
ORDER BY total_stock_value DESC;

-- 37. Generate a report: Category, Total Products, Avg MRP, Avg Discount.
SELECT category,
       COUNT(*)                        AS total_products,
       ROUND(AVG(mrp), 2)              AS avg_mrp,
       ROUND(AVG(discountPercent), 2)  AS avg_discount_pct
FROM zepto_product_inventory
GROUP BY category
ORDER BY total_products DESC;


-- ============================================================
--  PART 3 -- Advanced SQL Operations
--  (Window Functions · Subqueries · Views · Stored Procedures
--   · Stored Functions · Triggers)
-- ============================================================

-- 38. Rank products within each category based on mrp.
SELECT category, name, mrp,
       RANK() OVER (PARTITION BY category ORDER BY mrp DESC) AS mrp_rank
FROM zepto_product_inventory
ORDER BY category, mrp_rank;

-- 39. Find the second highest mrp product in each category.
SELECT category, name, mrp
FROM (
    SELECT category, name, mrp,
           DENSE_RANK() OVER (PARTITION BY category ORDER BY mrp DESC) AS rnk
    FROM zepto_product_inventory
) ranked_table
WHERE rnk = 2
ORDER BY category;

-- 40. Display cumulative sum of availableQuantity category-wise.
SELECT category, name, availableQuantity,
       SUM(availableQuantity) OVER (
           PARTITION BY category
           ORDER BY name
       ) AS running_total
FROM zepto_product_inventory
ORDER BY category, name;

-- 41. Find products whose mrp is higher than the average mrp of their category.
SELECT name, category, mrp
FROM zepto_product_inventory t1
WHERE mrp > (SELECT AVG(mrp) FROM zepto_product_inventory t2 WHERE t1.category = t2.category)
ORDER BY category, mrp DESC;

-- 42. Identify products where discount percent is above category average discount.
SELECT name, category, discountPercent
FROM zepto_product_inventory t1
WHERE discountPercent > (
    SELECT AVG(discountPercent) FROM zepto_product_inventory t2
    WHERE t1.category = t2.category
)
ORDER BY category, discountPercent DESC;

-- 43. Create a view showing only in-stock products with discount greater than 20%.
CREATE OR REPLACE VIEW HighDiscount_InStock AS
SELECT *
FROM zepto_product_inventory
WHERE outOfStock = FALSE
  AND discountPercent > 20;

-- Query the view:
SELECT * FROM HighDiscount_InStock ORDER BY discountPercent DESC;

-- 44. Write a query to update outOfStock = TRUE where availableQuantity = 0.
SET SQL_SAFE_UPDATES = 0;

UPDATE zepto_product_inventory
SET outOfStock = TRUE
WHERE availableQuantity = 0;

SET SQL_SAFE_UPDATES = 1;

-- Verify:
SELECT COUNT(*) AS fixed_rows
FROM zepto_product_inventory
WHERE availableQuantity = 0 AND outOfStock = TRUE;

-- 45. Create a stored procedure to fetch products by category name.
DROP PROCEDURE IF EXISTS GetProductsByCategory;
DELIMITER //
CREATE PROCEDURE GetProductsByCategory(IN catName VARCHAR(255))
BEGIN
    SELECT * FROM zepto_product_inventory WHERE category = catName;
END //
DELIMITER ;

-- Usage:
-- CALL GetProductsByCategory('Fruits & Vegetables');

-- 46. Create a function to calculate discount amount (mrp - discountedSellingPrice).
DROP FUNCTION IF EXISTS CalculateDiscountAmt;
DELIMITER //
CREATE FUNCTION CalculateDiscountAmt(p_mrp INT, p_sellingPrice INT)
RETURNS INT DETERMINISTIC
BEGIN
    RETURN p_mrp - p_sellingPrice;
END //
DELIMITER ;

-- Usage:
SELECT name, mrp, discountedSellingPrice,
       CalculateDiscountAmt(mrp, discountedSellingPrice) AS discount_amount
FROM zepto_product_inventory
ORDER BY discount_amount DESC
LIMIT 10;

-- 47. Find duplicate product names if any exist.
SELECT name, COUNT(*) AS occurrences
FROM zepto_product_inventory
GROUP BY name
HAVING COUNT(*) > 1
ORDER BY occurrences DESC;

-- 48. Show top 3 cheapest products in each category.
SELECT category, name, discountedSellingPrice
FROM (
    SELECT category, name, discountedSellingPrice,
           ROW_NUMBER() OVER (
               PARTITION BY category
               ORDER BY discountedSellingPrice ASC
           ) AS price_rank
    FROM zepto_product_inventory
) sub
WHERE price_rank <= 3
ORDER BY category, discountedSellingPrice;

-- 49. Create a trigger that sets outOfStock to TRUE when availableQuantity becomes 0.
DROP TRIGGER IF EXISTS update_stock_status;
DELIMITER //
CREATE TRIGGER update_stock_status
BEFORE UPDATE ON zepto_product_inventory
FOR EACH ROW
BEGIN
    IF NEW.availableQuantity = 0 THEN
        SET NEW.outOfStock = TRUE;
    END IF;
END //
DELIMITER ;

-- Test the trigger:
-- UPDATE zepto_product_inventory SET availableQuantity = 0 WHERE id = 1;
-- SELECT id, name, availableQuantity, outOfStock FROM zepto_product_inventory WHERE id = 1;

-- 50. Write a query using a subquery to find products with mrp greater than overall average mrp.
SELECT name, category, mrp,
       (SELECT ROUND(AVG(mrp), 2) FROM zepto_product_inventory) AS overall_avg_mrp
FROM zepto_product_inventory
WHERE mrp > (SELECT AVG(mrp) FROM zepto_product_inventory)
ORDER BY mrp DESC;