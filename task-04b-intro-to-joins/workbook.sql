-- =============================================================================
-- Task 04b - Discovery Lab: Intro to Aliases & Joins
-- Run each demo query in DBeaver (Ctrl+Enter), read the result, and fill in
-- the "-- Answer:" comments and Warm-ups A & B at the bottom.
-- =============================================================================

-- --- STEP 1: One table is not enough -----------------------------------------
-- Demo 1:
SELECT order_id, machine_id, total_price
FROM orders;


-- --- STEP 2: CROSS JOIN vs INNER JOIN ----------------------------------------
-- Demo 2a (forgetting ON -> Cartesian product):
SELECT orders.order_id, machines.code
FROM orders
CROSS JOIN machines;

-- Answer 2a: How many rows did Demo 2a return, and why?
-- Answer: 90, Kartesisches Produkt

-- Demo 2b (proper INNER JOIN with ON):
SELECT orders.order_id, machines.code
FROM orders
INNER JOIN machines ON orders.machine_id = machines.machine_id;

-- Answer 2b: How many rows did Demo 2b return?
-- Answer:15, because of the ON, meaning it joins machiens.code with orders.id where the machien_id matches


-- --- STEP 3: Table Aliases & Column Aliases ----------------------------------
-- Demo 3a (table aliases o, m, c + column aliases with AS):
SELECT o.order_id,
       m.city AS machine_city,
       c.city AS customer_city,
       o.total_price AS order_total
FROM orders o
INNER JOIN machines m ON o.machine_id = m.machine_id
INNER JOIN customers c ON o.customer_id = c.customer_id;

-- Demo 3b (column alias on a calculation):
SELECT name AS pizza_name,
       base_price AS single_price,
       base_price * 2 AS two_pizzas_price
FROM pizzas;

-- Answer 3: Why did Demo 3a need "m.city" and "c.city" instead of just "city"?
-- Answer: city exists in machiens and customers therefore aliase can be used to specify which one is meant where.


-- --- STEP 4: INNER JOIN vs LEFT JOIN -----------------------------------------
-- Demo 4a (INNER JOIN - drops guest orders):
SELECT o.order_id, c.first_name, c.last_name
FROM orders o
INNER JOIN customers c ON o.customer_id = c.customer_id
ORDER BY o.order_id;

-- Demo 4b (LEFT JOIN - keeps ALL orders, fills missing customer with NULL):
SELECT o.order_id, c.first_name, c.last_name
FROM orders o
LEFT JOIN customers c ON o.customer_id = c.customer_id
ORDER BY o.order_id;

-- Demo 4c (LEFT JOIN + IS NULL -> find ONLY unmatched rows):
SELECT o.order_id, o.total_price
FROM orders o
LEFT JOIN customers c ON o.customer_id = c.customer_id
WHERE c.customer_id IS NULL;

-- Answer 4: Which order_ids disappeared in Demo 4a and reappeared in Demo 4b?
-- Answer: 4, 9 and 14 because their value is null


-- --- STEP 5: Chaining 2 Joins (M:N Junction Table) ---------------------------
-- Demo 5 (worked example: pizzas -> pizza_toppings -> toppings):
SELECT p.name AS pizza_name,
       t.name AS topping_name
FROM pizzas p
INNER JOIN pizza_toppings pt ON p.pizza_id = pt.pizza_id
INNER JOIN toppings t ON pt.topping_id = t.topping_id
WHERE p.name = 'Diavola';


-- --- YOUR TURN: 2 SHORT WARM-UPS ---------------------------------------------

-- Warm-up A:
-- Join "orders o" and "machines m" to show:
--   o.order_id, m.code AS machine_code, m.location_name, o.total_price
-- for all orders placed in 'Hamburg'.

SELECT 
o.ORDER_ID,
m.CODE AS machine_code,
m.location_name,
o.TOTAL_PRICE 
FROM ORDERS o 
INNER JOIN MACHINES m ON o.MACHINE_ID = m.MACHINE_ID 
WHERE m.CITY = 'Hamburg';


-- Warm-up B:
-- Chain 2 joins (orders o -> order_items oi -> pizzas p) to show:
--   o.order_id, p.name AS pizza_name, oi.quantity
-- for order_id = 5.

SELECT 
o.order_id,
p.name AS pizza_name,
oi.quantity
FROM ORDERS o 
INNER JOIN ORDER_ITEMS oi ON oi.ORDER_ID = o.ORDER_ID 
INNER JOIN PIZZAS p ON oi.PIZZA_ID = p.PIZZA_ID 
WHERE o.ORDER_ID = 5;

