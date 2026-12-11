-- =============================================================================
-- Task 04 - Basic SQL Queries
-- Write your SQL query under each comment and test it in DBeaver!
-- =============================================================================

-- 1. Select all columns from the pizzas table.
SELECT *
FROM PIZZAS AS P;

-- 2. List the name, category, and base_price of all pizzas.
SELECT P.NAME,
	P.CATEGORY,
	P.BASE_PRICE
FROM PIZZAS AS P;

-- 3. Find all vending machines located in 'Berlin' (code, location_name, status).
SELECT M.CODE,
	M.LOCATION_NAME,
	M.STATUS 
FROM MACHINES AS M
WHERE M.City = 'Berlin';

-- 4. Find all vegetarian pizzas that cost less than 8.50 (name, base_price).
SELECT P.NAME,
	P.BASE_PRICE
FROM PIZZAS AS P
WHERE P.IS_VEGETARIAN = TRUE
	AND P.BASE_PRICE < 8.5;

-- 5. List all customers (first_name, last_name, loyalty_points) ordered by loyalty_points DESC.
SELECT C.FIRST_NAME,
	C.LAST_NAME,
	C.LOYALTY_POINTS
FROM CUSTOMERS AS C
ORDER BY C.LOYALTY_POINTS DESC;

-- 6. Find the 3 most expensive pizzas (name, base_price) using FETCH FIRST 3 ROWS ONLY.
SELECT P.NAME,
	P.BASE_PRICE
FROM PIZZAS AS P
ORDER BY P.BASE_PRICE DESC
FETCH FIRST 3 ROWS ONLY;

-- 7. List all unique cities where Pizza Flight has vending machines, sorted alphabetically.
SELECT DISTINCT M.CITY 
FROM MACHINES AS M
ORDER BY M.CITY ASC;

-- 8. Find all customers whose email starts with 'l' (first_name, last_name, email).
SELECT C.FIRST_NAME,
	C.LAST_NAME,
	C.EMAIL
FROM CUSTOMERS AS C
WHERE LOWER(C.EMAIL) LIKE 'l%';

-- 9. Find all COMPLETED orders placed in March 2026 (order_id, order_timestamp, payment_method, total_price).
SELECT O.ORDER_ID,
	O.ORDER_TIMESTAMP,
	O.PAYMENT_METHOD,
	O.TOTAL_PRICE
FROM ORDERS AS O
WHERE O.ORDER_STATUS = 'COMPLETED'
	AND (O.ORDER_TIMESTAMP >= '2026-03-01' AND O.ORDER_TIMESTAMP < '2026-04-01');

-- 10. Find all guest orders where customer_id is NULL (order_id, machine_id, order_timestamp, total_price).
SELECT O.ORDER_ID,
	O.MACHINE_ID,
	O.ORDER_TIMESTAMP,
	O.TOTAL_PRICE
FROM ORDERS AS O
WHERE O.CUSTOMER_ID IS NULL;  