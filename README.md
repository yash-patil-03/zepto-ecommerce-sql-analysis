# 🛒 Zepto E-Commerce Product Pricing and Inventory Analysis Using SQL

![MySQL](https://img.shields.io/badge/MySQL-8.0-blue?logo=mysql&logoColor=white)
![SQL](https://img.shields.io/badge/SQL-Advanced-orange)
![Status](https://img.shields.io/badge/Status-Completed-brightgreen)
![Dataset](https://img.shields.io/badge/Dataset-3732%20Records-yellow)

---

## 📌 Project Overview

Zepto is one of India's fastest-growing quick commerce platforms, delivering groceries and daily essentials within minutes. This project performs an in-depth SQL-based analysis on a real-world inspired dataset from Zepto's product inventory.

Using **MySQL** and **MySQL Workbench**, this project covers **50 carefully designed SQL problem statements** organized into three progressive difficulty levels — from basic data retrieval to advanced window functions, stored procedures, and triggers. The goal is to extract meaningful business insights on pricing, discounts, and inventory management, simulating the kind of work performed by data analysts in the industry.

---

## 📁 Project Structure

```
zepto-ecommerce-sql-analysis/
│
├── dataset/
│   └── zepto_product_inventory.csv
│
├── sql_queries/
│   ├── 01_database_setup.sql
│   ├── 02_data_import.sql 
│   └── 03_zepto_analysis_queries.sql
│
├── outputs/
│   ├── Data_Retrieval_Filtering_Result.xlsx
│   ├── Aggregation_Analytical_Queries_Result.xlsx
│   └── Advanced_SQL_Operations_Results.xlsx
│
├── documentation/
│   └── zepto_sql_problem_statement.docx
│
└── README.md
```

---

## 📊 Dataset Overview

**File:** `zepto_product_inventory.csv`  
**Records:** 3,732 products  
**Source:** Downloaded from the internet for educational and learning purposes

| Column Name | Data Type | Description |
|---|---|---|
| `category` | VARCHAR | Product category (e.g., Fruits & Vegetables, Dairy) |
| `name` | VARCHAR | Product name |
| `mrp` | INT | Maximum Retail Price |
| `discountPercent` | INT | Discount percentage offered |
| `availableQuantity` | INT | Units currently in stock |
| `discountedSellingPrice` | INT | Final price after discount |
| `weightInGms` | INT | Product weight in grams |
| `outOfStock` | BOOLEAN | TRUE if out of stock, FALSE otherwise |
| `quantity` | INT | Standard pack quantity |

---

## 🎯 Objectives

- Apply SQL concepts ranging from basic SELECT queries to advanced window functions, stored procedures, and triggers
- Perform data retrieval, filtering, aggregation, and analytical operations on a real-world e-commerce dataset
- Derive meaningful business insights about product pricing, stock management, discount patterns, and inventory health
- Build practical proficiency with MySQL and MySQL Workbench in a structured, project-based environment
- Practice writing clean, optimized, and well-structured SQL queries that solve real business problems

---

## 🗂️ Problem Statements — 50 Queries Across 3 Parts

### Part 1 — Data Retrieval & Filtering (21 Queries)
> `SELECT` · `WHERE` · `ORDER BY` · `LIKE`

| No. | Problem Statement |
|---|---|
| 1 | Display all records from the table |
| 2 | Show only the name and mrp of all products |
| 3 | List all products where category = 'Fruits & Vegetables' |
| 4 | Find products where mrp is greater than 3000 |
| 5 | Show products where discountPercent is 15 |
| 6 | Display products where outOfStock is FALSE |
| 7 | List the names of products with weightInGms greater than 500 |
| 8 | Find products where availableQuantity is less than 5 |
| 9 | Show distinct categories available in the table |
| 10 | Count the total number of products |
| 11 | Display products sorted by mrp in ascending order |
| 12 | Display products sorted by discountPercent in descending order |
| 13 | Show top 10 most expensive products based on mrp |
| 14 | Find products where name starts with the letter 'T' |
| 15 | Count how many products are out of stock |
| 16 | Show products where quantity is greater than 50 |
| 17 | Find products where mrp is between 2000 and 4000 |
| 18 | Display products where discountedSellingPrice is less than 1500 |
| 19 | List products where weightInGms equals 1000 |
| 20 | Show all products whose category contains the word 'Vegetables' |
| 21 | Show products whose names contain the word 'Coconut' |

---

### Part 2 — Aggregation & Analytical Queries (16 Queries)
> `GROUP BY` · `HAVING` · Aggregate Functions

| No. | Problem Statement |
|---|---|
| 1 | Find the maximum mrp in each category |
| 2 | Find the minimum discountedSellingPrice in each category |
| 3 | Count the number of products in each category |
| 4 | Calculate the average mrp of all products |
| 5 | Show total available quantity of products category-wise |
| 6 | Find products where the difference between mrp and discountedSellingPrice is greater than 1000 |
| 7 | Display products with discount greater than the average discount |
| 8 | Show categories having more than 50 products |
| 9 | Find top 5 products with highest discount percent |
| 10 | Display total inventory weight (weightInGms × availableQuantity) for each product |
| 11 | Find products where discountedSellingPrice is less than 50% of mrp |
| 12 | Calculate total stock value (discountedSellingPrice × availableQuantity) for each product |
| 13 | Display the category with the highest average discount |
| 14 | Show products where availableQuantity is zero but outOfStock is FALSE |
| 15 | Find categories where total stock value exceeds 1,00,000 |
| 16 | Generate a report showing: Category, Total Products, Avg MRP, Avg Discount |

---

### Part 3 — Advanced SQL Operations (13 Queries)
> Window Functions · Subqueries · Views · Stored Procedures · Stored Functions · Triggers

| No. | Problem Statement |
|---|---|
| 1 | Rank products within each category based on mrp using window functions |
| 2 | Find the second highest mrp product in each category |
| 3 | Display cumulative sum of availableQuantity category-wise |
| 4 | Find products whose mrp is higher than the average mrp of their category |
| 5 | Identify products where discount percent is above the category average discount |
| 6 | Create a View showing only in-stock products with discount greater than 20% |
| 7 | Write a query to update outOfStock = TRUE where availableQuantity = 0 |
| 8 | Create a Stored Procedure to fetch products by category name |
| 9 | Create a Stored Function to calculate discount amount (mrp - discountedSellingPrice) |
| 10 | Find duplicate product names if any exist |
| 11 | Show top 3 cheapest products in each category |
| 12 | Create a Trigger that automatically sets outOfStock to TRUE when availableQuantity becomes 0 |
| 13 | Write a query using a subquery to find products with mrp greater than overall average mrp |

---

## ⚙️ Tech Stack

| Tool | Purpose |
|---|---|
| **MySQL 8.0** | Core database engine |
| **MySQL Workbench** | Query execution & schema management |
| **CSV / LOAD DATA** | Data import from flat file |
| **Microsoft Excel** | Output result storage |

---

## 📌 Key SQL Concepts Covered

```
✅ SELECT, WHERE, ORDER BY, LIMIT, LIKE
✅ GROUP BY, HAVING
✅ Aggregate Functions — COUNT, SUM, AVG, MAX, MIN
✅ Subqueries — correlated & non-correlated
✅ Window Functions — RANK, DENSE_RANK, ROW_NUMBER, SUM OVER PARTITION
✅ Views — CREATE OR REPLACE VIEW
✅ Stored Procedures — CREATE PROCEDURE, CALL
✅ Stored Functions — CREATE FUNCTION, DETERMINISTIC
✅ Triggers — BEFORE UPDATE
✅ DML Operations — UPDATE with safe mode handling
✅ Data Quality Checks
```

---

## 📈 Sample Insights

- 📦 **3,732 products** across multiple categories analyzed
- 🏷️ Products with **discount above category average** identified for targeted promotions
- ⚠️ Data inconsistency found — products with `availableQuantity = 0` but `outOfStock = FALSE`
- 💰 Categories with **total stock value exceeding ₹1,00,000** surfaced for inventory prioritization
- 🔁 **Duplicate product names** detected using GROUP BY + HAVING
- 📊 Full **category-level summary report** generated: Total Products, Avg MRP, Avg Discount %
- 🔝 Top 3 cheapest products identified per category using ROW_NUMBER window function

---

## 📄 License

This project is for **educational purposes only**. The dataset (`zepto_product_inventory.csv`) was downloaded from the internet and is used solely for SQL learning and analysis. All product data belongs to its respective owners.

---

## 🙋‍♂️ Author

**Yash Patil**  
🔗 [LinkedIn](https://www.linkedin.com/in/yashpatil03/) · [GitHub](https://github.com/yash-patil-03)
