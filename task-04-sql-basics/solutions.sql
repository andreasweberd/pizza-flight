-- =============================================================================
-- Task 04 - Basic SQL Queries
-- Write your SQL query under each comment and test it in DBeaver!
-- =============================================================================

-- 1. Select all columns from the pizzas table.

SELECT * FROM PIZZAS

-- 2. List the name, category, and base_price of all pizzas.

SELECT name, category, base_price FROM PIZZAS 

-- 3. Find all vending machines located in 'Berlin' (code, location_name, status).

SELECT code, location_name, status FROM MACHINES WHERE city = 'Berlin'

-- 4. Find all vegetarian pizzas that cost less than 8.50 (name, base_price).

SELECT name, BASE_PRICE FROM pizzas WHERE IS_VEGETARIAN = TRUE AND base_price < 8.50

-- 5. List all customers (first_name, last_name, loyalty_points) ordered by loyalty_points DESC.

SELECT * FROM CUstomers ORDER BY LOYALTY_POINTS DESC 

-- 6. Find the 3 most expensive pizzas (name, base_price) using FETCH FIRST 3 ROWS ONLY.

SELECT name, base_price FROM PIZZAS order BY PIZZAS.BASE_PRICE DESC FETCH FIRST 3 ROWS ONLY 

-- 7. List all unique cities where Pizza Flight has vending machines, sorted alphabetically.

SELECT DISTINCT CITY FROM MACHINES ORDER BY City ASC 


-- 8. Find all customers whose email starts with 'l' (first_name, last_name, email).

SELECT first_name, last_name, email FROM CUSTOMERS WHERE EMAIL LIKE 'l%'

-- 9. Find all COMPLETED orders placed in March 2026 (order_id, order_timestamp, payment_method, total_price).

SELECT * FROM orders WHERE ORDER_TIMESTAMP LIKE '2026-03%'

-- 10. Find all guest orders where customer_id is NULL (order_id, machine_id, order_timestamp, total_price).

SELECT order_id, machine_id, order_timestamp, total_price FROM ORDERS WHERE CUSTOMER_ID IS NULL