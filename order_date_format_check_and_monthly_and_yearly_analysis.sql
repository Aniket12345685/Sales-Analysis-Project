USE superstore_project;

SELECT
ROUND(SUM(`profit`),2) AS total_profit,
ROUND(SUM(`sales`),2) AS total_sales,
SUM(`quantity`) AS total_quantity,
ROUND(AVG(`sales`),2) AS average_sales,
ROUND(SUM(`profit`) * 100.0 / NULLIF(SUM(`sales`),0),2) AS 
profit_margin_percent
FROM superstore_raw;


    
    
    
        
        -- order date format check 
        
        SELECT 
			`order_date`,
            STR_TO_DATE(`order_date`,'%d-%m-%Y') AS converted_date
            FROM superstore_raw
            LIMIT 10;
            
            SELECT `order_date`
            FROM superstore_raw;
            



    
    ALTER TABLE superstore_raw
    ADD COLUMN converted_date DATE;
    
    SET SQL_SAFE_UPDATES = 0 ;
    UPDATE superstore_raw
    SET converted_date = STR_TO_DATE(TRIM(order_date),'%d-%m-%Y');
    SET SQL_SAFE_UPDATES = 1 ;
    
    SELECT * FROM superstore_raw
    LIMIT 20;
    
    SELECT order_date,converted_date
    FROM superstore_raw
    LIMIT 10;
    
    SHOW COLUMNS FROM superstore_raw LIKE 'converted_date' ;
    
    SELECT COUNT(*) AS total_rows,
    SUM(converted_date IS NOT NULL) AS conerted_date_rows,
    SUM(converted_date IS NULL) AS null_rows
    FROM superstore_raw;
    
    -- monthly sales analysis
    
    SELECT 
		DATE_FORMAT(STR_TO_DATE(`order_date`,'%d-%m-%Y'),'%Y-%m')
			AS sales_month,
	ROUND(SUM(`sales`),2) AS monthly_sales,
    ROUND(SUM(`profit`),2) AS monthly_profit
    FROM superstore_raw
    GROUP BY sales_month
    ORDER BY sales_month ;
    
    
    
    DESCRIBE superstore_raw;
    
    -- yearwise analysis
    
    SELECT
       YEAR(STR_TO_DATE(order_date,'%d-%m-%Y')) AS sales_year ,
       ROUND(SUM(profit),2) AS total_profit,
       ROUND(SUM(sales),2) AS total_sales,
       SUM(quantity) AS total_quantity
       FROM superstore_raw
       GROUP BY sales_year
       ORDER BY sales_year ;
       
            
        
        
        
        
    