-- =============================================================================
-- Task 04 - Basic SQL Queries
-- Write your SQL query under each comment and test it in DBeaver!
-- =============================================================================

-- 1. Select all columns from the pizzas table.
SELECT * FROM PIZZAS;

-- 2. List the name, category, and base_price of all pizzas.
SELECT NAME; CATREGORY; BASE_PRICES FROM PIZZAS;

-- 3. Find all vending machines located in 'Berlin' (code, location_name, status).
SELECT CODE, LOCATION_NAME, STATUS FROM MACHINES WHERE CITY = 'Berlin';

-- 4. Find all vegetarian pizzas that cost less than 8.50 (name, base_price).
SELECT * FROM PIZZAS WHERE is_vegetarian = TRUE AND base_price < 8.5;

-- 5. List all customers (first_name, last_name, loyalty_points) ordered by loyalty_points DESC.


-- 6. Find the 3 most expensive pizzas (name, base_price) using FETCH FIRST 3 ROWS ONLY.


-- 7. List all unique cities where Pizza Flight has vending machines, sorted alphabetically.


-- 8. Find all customers whose email starts with 'l' (first_name, last_name, email).


-- 9. Find all COMPLETED orders placed in March 2026 (order_id, order_timestamp, payment_method, total_price).


-- 10. Find all guest orders where customer_id is NULL (order_id, machine_id, order_timestamp, total_price).

