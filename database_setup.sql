CREATE DATABASE superstore_project;

USE superstore_project;
SHOW DATABASES;
SELECT DATABASE();
DESCRIBE superstore_raw;

SELECT COUNT(*) AS total_rows,
COUNT(CASE WHEN `sales` IS NULL THEN 1 END)  AS total_missing_sales,
COUNT(CASE WHEN `profit` IS NULL THEN 1 END)  AS total_missing_profit,
COUNT(CASE WHEN `order_date` IS NULL THEN 1 END)  AS total_missing_order_date,
COUNT(CASE WHEN `region` IS NULL THEN 1 END)  AS total_missing_region
FROM superstore_raw;

SELECT
	`order_date`,
    `region`,
    `state`,
    `category`,
    `sub_category`,
    `segment`,
    `sales`,
    `profit`,
    `quantity`,
    COUNT(*) 
    AS duplicate_rows
    FROM superstore_raw
    GROUP BY
    `order_date`,
    `region`,
    `state`,
    `category`,
    `sub_category`,
    `segment`,
    `sales`,
    `profit`,
    `quantity`
    HAVING COUNT(*)>1;
