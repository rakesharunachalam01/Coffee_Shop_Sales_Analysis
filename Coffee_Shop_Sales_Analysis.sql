CREATE DATABASE coffee_shop;
USE coffee_shop;
show tables;
RENAME TABLE coffee_cleaned TO coffee_shop;
show tables;
select*from coffee_shop;
select*from coffee_shop limit 10;
DESCRIBE coffee_shop;

#Total Records
SELECT COUNT(*) AS total_records
FROM coffee_shop;

#First 10 rows
SELECT *
FROM coffee_shop
LIMIT 10;

#Duplicate transaction IDs
SELECT `ï»¿transaction_id`, COUNT(*) AS id_count
FROM coffee_shop
GROUP BY `ï»¿transaction_id`
HAVING COUNT(*) > 1;

#Missing values check
SELECT
    SUM(`ï»¿transaction_id` IS NULL) AS missing_transaction_id,
    SUM(transaction_date IS NULL OR transaction_date = '') AS missing_date,
    SUM(transaction_qty IS NULL) AS missing_qty,
    SUM(store_id IS NULL) AS missing_store_id,
    SUM(product_id IS NULL) AS missing_product_id,
    SUM(unit_price IS NULL) AS missing_unit_price,
    SUM(Sales IS NULL) AS missing_sales
FROM coffee_shop;

#Overall sales summary
SELECT
    COUNT(*) AS total_transactions,
    SUM(transaction_qty) AS total_quantity,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(AVG(Sales), 2) AS average_sales
FROM coffee_shop;

#Store-wise sales
SELECT
    store_id,
    store_location,
    COUNT(*) AS transaction_count,
    SUM(transaction_qty) AS total_quantity,
    ROUND(SUM(Sales), 2) AS total_sales
FROM coffee_shop
GROUP BY store_id, store_location
ORDER BY total_sales DESC;

#Product category-wise sales
SELECT
    product_category,
    SUM(transaction_qty) AS total_quantity,
    ROUND(SUM(Sales), 2) AS total_sales
FROM coffee_shop
GROUP BY product_category
ORDER BY total_sales DESC;

#Product type-wise sales — Top 10
SELECT
    product_type,
    SUM(transaction_qty) AS total_quantity,
    ROUND(SUM(Sales), 2) AS total_sales
FROM coffee_shop
GROUP BY product_type
ORDER BY total_sales DESC
LIMIT 10;

#Day-wise sales
SELECT
    Day,
    SUM(transaction_qty) AS total_quantity,
    ROUND(SUM(Sales), 2) AS total_sales
FROM coffee_shop
GROUP BY Day
ORDER BY total_sales DESC;

#Month-wise sales
SELECT
    Month,
    SUM(transaction_qty) AS total_quantity,
    ROUND(SUM(Sales), 2) AS total_sales
FROM coffee_shop
GROUP BY Month
ORDER BY total_sales DESC;

#Hour-wise sales
SELECT
    Hour,
    SUM(transaction_qty) AS total_quantity,
    ROUND(SUM(Sales), 2) AS total_sales
FROM coffee_shop
GROUP BY Hour
ORDER BY Hour;

#Store location-wise sales
SELECT
    store_location,
    ROUND(SUM(Sales), 2) AS total_sales
FROM coffee_shop
GROUP BY store_location
ORDER BY total_sales DESC;

#Top 5 stores
SELECT
    store_id,
    store_location,
    ROUND(SUM(Sales), 2) AS total_sales
FROM coffee_shop
GROUP BY store_id, store_location
ORDER BY total_sales DESC
LIMIT 5;

#Top 5 products by quantity sold
SELECT
    product_detail,
    SUM(transaction_qty) AS total_quantity
FROM coffee_shop
GROUP BY product_detail
ORDER BY total_quantity DESC
LIMIT 5;

#Average unit price by category
SELECT
    product_category,
    ROUND(AVG(unit_price), 2) AS average_unit_price
FROM coffee_shop
GROUP BY product_category
ORDER BY average_unit_price DESC;

#Month and day sales comparison
SELECT
    Month,
    Day,
    ROUND(SUM(Sales), 2) AS total_sales
FROM coffee_shop
GROUP BY Month, Day
ORDER BY Month, total_sales DESC;

#Sales by year
SELECT
    Year,
    ROUND(SUM(Sales), 2) AS total_sales
FROM coffee_shop
GROUP BY Year
ORDER BY Year;

#Top Selling Product
SELECT
    product_detail,
    SUM(Sales) AS total_sales
FROM coffee_shop
GROUP BY product_detail
ORDER BY total_sales DESC
LIMIT 1;