-- =============================================================================
-- Task 04 - Basic SQL Queries
-- Write your SQL query under each comment and test it in DBeaver!
-- =============================================================================

-- 1. Select all columns from the pizzas table.
SELECT * FROM PIZZAS;


-- 2. List the name, category, and base_price of all pizzas.
SELECT NAME, CATEGORY, BASE_PRICE FROM PIZZAS;


-- 3. Find all vending machines located in 'Berlin' (code, location_name, status).
SELECT CODE, LOCATION_NAME, STATUS FROM MACHINES WHERE CITY = 'Berlin';


-- 4. Find all vegetarian pizzas that cost less than 8.50 (name, base_price).
SELECT NAME, BASE_PRICE FROM PIZZAS WHERE IS_VEGETARIAN = TRUE AND BASE_PRICE < 8.50;


-- 5. List all customers (first_name, last_name, loyalty_points) ordered by loyalty_points DESC.
SELECT FIRST_NAME, LAST_NAME, LOYALTY_POINTS FROM CUSTOMERS ORDER BY LOYALTY_POINTS DESC;


-- 6. Find the 3 most expensive pizzas (name, base_price) using FETCH FIRST 3 ROWS ONLY.
SELECT NAME, BASE_PRICE FROM PIZZAS ORDER BY BASE_PRICE DESC FETCH FIRST 3 ROWS ONLY;


-- 7. List all unique cities where Pizza Flight has vending machines, sorted alphabetically.
SELECT DISTINCT CITY FROM MACHINES ORDER BY CITY ASC;


-- 8. Find all customers whose email starts with 'l' (first_name, last_name, email).
SELECT FIRST_NAME, LAST_NAME, EMAIL FROM CUSTOMERS WHERE LOWER(EMAIL) LIKE 'l%';


-- 9. Find all COMPLETED orders placed in March 2026 (order_id, order_timestamp, payment_method, total_price).
SELECT ORDER_ID, ORDER_TIMESTAMP, PAYMENT_METHOD, TOTAL_PRICE FROM ORDERS
WHERE ORDER_TIMESTAMP BETWEEN TIMESTAMP '2026-03-01 00:00:00' AND TIMESTAMP '2026-03-31 23:59:59'
AND STATUS = 'COMPLETED';


-- 10. Find all guest orders where customer_id is NULL (order_id, machine_id, order_timestamp, total_price).
SELECT order_id, machine_id, order_timestamp, total_price FROM ORDERS WHERE CUSTOMER_ID IS NULL;

