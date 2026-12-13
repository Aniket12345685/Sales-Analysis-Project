USE queries_practice ;

-- Find the top 2 customers by total spending.

SELECT c.customer_id,c.customer_name,
SUM(o.amount) AS total_spending
FROM customers c INNER JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY c.customer_id,c.customer_name
ORDER BY total_spending DESC 
LIMIT 2 ;

-- Find each employee and their manager's name.

SELECT e.name AS employee_name,
m.name AS manager_name
FROM employees e LEFT JOIN employees m
ON e.manager_id = m.employee_id ;

-- monthly sales revenue.

SELECT DATE_FORMAT(order_date,'%Y-%m') AS month,
SUM(amount) AS revenue
FROM orders
GROUP BY month
ORDER BY month ;


-- Find employees earning more than their department's average salary.

SELECT employee_id,name,salary,dept_avg_salary
FROM ( SELECT employee_id,name,department,salary,
AVG(salary)OVER(
PARTITION BY department) AS dept_avg_salary
FROM employees) AS emp_data
WHERE salary > dept_avg_salary ;


