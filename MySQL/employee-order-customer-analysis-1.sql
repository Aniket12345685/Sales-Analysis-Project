USE queries_practice;

-- second_highest_salary in each department

SELECT department, salary
FROM (
    SELECT department,
           salary,
           DENSE_RANK() OVER (
               PARTITION BY department
               ORDER BY salary DESC
           ) AS salary_rank
    FROM employees
) AS ranked
WHERE salary_rank = 2;

-- Find customers who placed more than one order

SELECT c.customer_id,customer_name,

COUNT(o.order_id) AS total_number_of_orders,

SUM(o.amount)AS total_order_amount

FROM customers c INNER JOIN orders o 

ON c.customer_id =o.customer_id

GROUP BY c.customer_id,c.customer_name

HAVING COUNT(o.order_id) > 1 ;

-- Find customers who never placed an order.

SELECT c.customer_id,c.customer_name,o.order_id
FROM customers c LEFT JOIN orders o
ON c.customer_id = o.customer_id
WHERE o.customer_id IS NULL ;

-- Find the highest order amount for each customer.

WITH cte AS(SELECT c.customer_id,c.customer_name,o.amount,
DENSE_RANK()OVER(
PARTITION BY c.customer_id,c.customer_name
ORDER BY o.amount DESC
)AS order_amount_rank
FROM customers c INNER JOIN orders o
ON c.customer_id = o.customer_id )
SELECT customer_id,customer_name,amount AS highest_order_amount
FROM cte
WHERE order_amount_rank = 1 ;