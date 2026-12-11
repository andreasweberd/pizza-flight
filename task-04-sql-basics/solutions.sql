-- =============================================================================
-- Task 04 - Basic SQL Queries
-- Write your SQL query under each comment and test it in DBeaver!
-- =============================================================================

-- 1. Select all columns from the pizzas table.

SELECT * FROM pizzas;

-- 2. List the name, category, and base_price of all pizzas.

SELECT name, category, base_price FROM pizzas;

-- 3. Find all vending machines located in 'Berlin' (code, location_name, status).

SELECT code, location_name, status
FROM   MACHINES
WHERE  city = 'Berlin';

-- 4. Find all vegetarian pizzas that cost less than 8.50 (name, base_price).

SELECT name, base_price
FROM PIZZAS
WHERE IS_VEGETARIAN = TRUE
AND BASE_PRICE < 8.5;

-- 5. List all customers (first_name, last_name, loyalty_points) ordered by loyalty_points DESC.

SELECT first_name, last_name, loyalty_points
FROM   customers
ORDER  BY loyalty_points DESC;

-- 6. Find the 3 most expensive pizzas (name, base_price) using FETCH FIRST 3 ROWS ONLY.

SELECT name, base_price
FROM   pizzas
ORDER  BY base_price DESC
FETCH  FIRST 3 ROWS ONLY;

-- 7. List all unique cities where Pizza Flight has vending machines, sorted alphabetically.

SELECT DISTINCT city
FROM   machines
ORDER  BY city ASC;

-- 8. Find all customers whose email starts with 'l' (first_name, last_name, email).

SELECT first_name, last_name, email
FROM   customers
WHERE  LOWER(email) LIKE 'l%';

-- 9. Find all COMPLETED orders placed in March 2026 (order_id, order_timestamp, payment_method, total_price).

SELECT order_id, order_timestamp, payment_method, total_price
FROM   orders
WHERE  order_status = 'COMPLETED'
AND    order_timestamp BETWEEN TIMESTAMP '2026-03-01 00:00:00'
                           AND TIMESTAMP '2026-03-31 23:59:59';

-- 10. Find all guest orders where customer_id is NULL (order_id, machine_id, order_timestamp, total_price).

SELECT order_id, machine_id, order_timestamp, total_price
FROM   orders
WHERE  customer_id IS NULL;