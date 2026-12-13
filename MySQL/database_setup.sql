CREATE DATABASE queries_practice;

USE queries_practice;

CREATE TABLE employees ( employee_id INT PRIMARY KEY, name VARCHAR(50), department VARCHAR(50), salary DECIMAL(10,2), manager_id INT );

INSERT INTO employees VALUES (101, 'Rahul', 'IT', 60000, 105), (102, 'Priya', 'HR', 45000, 106), (103, 'Amit', 'IT', 75000, 105), (104, 'Sneha', 'Sales', 50000, 107), (105, 'Karan', 'IT', 100000, NULL);

CREATE TABLE customers ( customer_id INT PRIMARY KEY, customer_name VARCHAR(50), city VARCHAR(50) );

INSERT INTO customers VALUES (1, 'Rahul', 'Nagpur'), (2, 'Priya', 'Mumbai'), (3, 'Amit', 'Pune'), (4, 'Sneha', 'Nagpur');

CREATE TABLE orders ( order_id INT PRIMARY KEY, customer_id INT, order_date DATE, amount DECIMAL(10,2), status VARCHAR(30), FOREIGN KEY (customer_id) REFERENCES customers(customer_id) );

INSERT INTO orders VALUES (1001, 1, '2026-01-10', 5000, 'Delivered'), (1002, 2, '2026-01-12', 8000, 'Pending'), (1003, 1, '2026-02-15', 3000, 'Delivered'), (1004, 3, '2026-02-20', 10000, 'Cancelled'), (1005, 4, '2026-03-01', 7000, 'Delivered'), (1006, 2, '2026-03-05', 12000, 'Delivered');

SELECT * FROM employees;

SELECT * FROM customers;

INSERT INTO customers VALUES 
(5,'Neha','Nashik') ;

SELECT * FROM orders;