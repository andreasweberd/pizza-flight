-- =============================================================================
-- Task 05b - Discovery Lab: Intro to Aggregations & GROUP BY
-- Run each demo query in DBeaver (Ctrl+Enter), read the result, and fill in
-- the "-- Answer:" comments and Warm-ups A & B at the bottom.
-- =============================================================================

-- --- STEP 1: Aggregate Functions & Column Aliases ----------------------------
-- Demo 1:
SELECT COUNT(*) AS total_pizzas,
       MIN(calories) AS lowest_cal,
       MAX(calories) AS highest_cal,
       ROUND(AVG(calories), 1) AS avg_cal
FROM pizzas;


-- --- STEP 2: GROUP BY and the Golden Rule ------------------------------------
-- Demo 2a (valid GROUP BY):
SELECT category,
       COUNT(*) AS pizza_count,
       ROUND(AVG(base_price), 2) AS avg_price
FROM pizzas
GROUP BY category;

-- Demo 2b (INTENTIONALLY BROKEN - try running just this line, then re-comment it):
-- SELECT category, name, COUNT(*) FROM pizzas GROUP BY category;

-- Answer 2: In your own words, why does Demo 2b fail in SQL?
-- Answer:


-- --- STEP 3: WHERE vs. HAVING ------------------------------------------------
-- Demo 3a (WHERE filters rows BEFORE grouping - only COMPLETED orders):
SELECT payment_method,
       COUNT(*) AS completed_orders
FROM orders
WHERE order_status = 'COMPLETED'
GROUP BY payment_method;

-- Demo 3b (HAVING filters groups AFTER grouping - only methods with >= 5 orders):
SELECT payment_method,
       COUNT(*) AS completed_orders
FROM orders
WHERE order_status = 'COMPLETED'
GROUP BY payment_method
HAVING COUNT(*) >= 5;

-- Answer 3: Which payment_method was removed by HAVING in Demo 3b?
-- Answer:


-- --- STEP 4: COUNT(*) vs. COUNT(column) on a LEFT JOIN -----------------------
-- Demo 4a (TRAP: COUNT(*) counts the NULL-padded row as 1!):
SELECT m.code, COUNT(*) AS wrong_count
FROM machines m
LEFT JOIN orders o ON m.machine_id = o.machine_id
GROUP BY m.code
ORDER BY m.code;

-- Demo 4b (CORRECT: COUNT(o.order_id) ignores NULLs -> 0 for PF-FRA-01):
SELECT m.code, COUNT(o.order_id) AS real_order_count
FROM machines m
LEFT JOIN orders o ON m.machine_id = o.machine_id
GROUP BY m.code
ORDER BY m.code;

-- Answer 4: Why did PF-FRA-01 show 1 in Demo 4a and 0 in Demo 4b?
-- Answer:


-- --- YOUR TURN: 2 SHORT WARM-UPS ---------------------------------------------

-- Warm-up A:
-- Count how many registered customers live in each city.
-- Show: city, customer_count (using AS), ordered by customer_count DESC.


-- Warm-up B:
-- Same as Warm-up A, but show ONLY cities with at least 2 customers (use HAVING).

