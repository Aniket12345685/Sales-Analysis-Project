USE superstore_project;

CREATE TABLE superstore_raw(
order_date VARCHAR(50),
region VARCHAR(100),
state VARCHAR(100),
category VARCHAR(100),
sub_category VARCHAR(100),
segment VARCHAR(100),
sales VARCHAR(50),
profit VARCHAR(50),
quantity VARCHAR(50)
);

SELECT COUNT(*) AS total_count
FROM superstore_raw;

SELECT * FROM superstore_raw ;
