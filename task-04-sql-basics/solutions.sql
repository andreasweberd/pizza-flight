-- =============================================================================
-- Task 04 - Basic SQL Queries
-- Write your SQL query under each comment and test it in DBeaver!
-- =============================================================================

-- 1. Select all columns from the pizzas table.
SELECT * FROM PIZZAS 

-- 2. List the name, category, and base_price of all pizzas.
SELECT name, category, base_price FROM PIZZAS 

-- 3. Find all vending machines located in 'Berlin' (code, location_name, status).
SELECT * FROM MACHINES

SELECT code, location_name, status FROM MACHINES WHERE CITY = 'Berlin'

-- 4. Find all vegetarian pizzas that cost less than 8.50 (name, base_price).
SELECT name, base_price FROM PIZZAS WHERE IS_VEGETARIAN = TRUE AND base_price < 8.5


-- 5. List all customers (first_name, last_name, loyalty_points) ordered by loyalty_points DESC.
SELECT first_name, last_name, loyalty_points FROM customers ORDER BY loyalty_points DESC 

-- 6. Find the 3 most expensive pizzas (name, base_price) using FETCH FIRST 3 ROWS ONLY.
SELECT name, base_price FROM pizzas ORDER BY base_price DESC FETCH FIRST 3 ROWS ONLY  -- kann auch LIMIT heissen

-- 7. List all unique cities where Pizza Flight has vending machines, sorted alphabetically.
SELECT DISTINCT city FROM MACHINES 

SELECT DISTINCT city, location_name FROM MACHINES CUSTOMERS ORDER BY city asc

-- 8. Find all customers whose email starts with 'l' (first_name, last_name, email).
SELECT first_name, last_name, email FROM customers WHERE email LIKE 'l%' OR last_name LIKE 'H%'-- geht auch mit nur % oder %l% oder _o%, wobei '_' ein platzhalter ist, case sensitiv (gross-klein ist wichtig)

-- 9. Find all COMPLETED orders placed in March 2026 (order_id, order_timestamp, payment_method, total_price).
SELECT order_id, order_timestamp, payment_method, total_price FROM orders WHERE ORDER_TIMESTAMP  LIKE '2026-03%'

-- 10. Find all guest orders where customer_id is NULL (order_id, machine_id, order_timestamp, total_price).
SELECT order_id, machine_id, order_timestamp, total_price, CUSTOMER_ID FROM orders WHERE CUSTOMER_ID IS NULL --bei null muss man IS NULL schreiben, nicht WHERE, allerdings gaebe es normalerweise auch keine mit null

