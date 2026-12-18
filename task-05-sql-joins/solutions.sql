-- =============================================================================
-- Task 05 - SQL Queries with Joins
-- Write your SQL query under each comment and test it in DBeaver!
-- =============================================================================

-- 1. List all orders with machine code and city (order_id, code, city, order_timestamp, total_price).
SELECT o.ORDER_ID, m.CODE, m.CITY, o.ORDER_TIMESTAMP, o.TOTAL_PRICE 
FROM ORDERS o
INNER JOIN MACHINES m 
ON o.MACHINE_ID = m.MACHINE_ID

-- 2. List all orders placed by registered customers (order_id, first_name, last_name, total_price, order_status).
SELECT o.ORDER_ID, c.FIRST_NAME, c.LAST_NAME, o.TOTAL_PRICE, o.ORDER_STATUS 
FROM ORDERS o
INNER JOIN CUSTOMERS c 
ON c.CUSTOMER_ID = o.CUSTOMER_ID

-- 3. List ALL orders (including guest orders) with customer first_name and last_name if available, ordered by order_id.
SELECT o.ORDER_ID, c.FIRST_NAME, c.LAST_NAME, o.TOTAL_PRICE, o.ORDER_STATUS 
FROM ORDERS o
LEFT JOIN CUSTOMERS c 
ON c.CUSTOMER_ID = o.CUSTOMER_ID
ORDER BY o.ORDER_ID 

-- 4. Show machine stock: machine code, city, pizza name, and quantity, ordered by code then pizza name.
SELECT m.CODE, m.CITY, p.NAME, mi.QUANTITY 
FROM MACHINES m
INNER JOIN MACHINE_INVENTORY mi 
ON m.MACHINE_ID = mi.MACHINE_ID
INNER JOIN PIZZAS p 
ON mi.PIZZA_ID = p.PIZZA_ID
ORDER BY m.CODE, p.NAME 

-- 5. Find all out-of-stock pizzas (quantity = 0) with machine code, location_name, pizza name, and last_restocked.
SELECT m.CODE, m.LOCATION_NAME , p.NAME, mi.LAST_RESTOCKED 
FROM MACHINES m
INNER JOIN MACHINE_INVENTORY mi 
ON m.MACHINE_ID = mi.MACHINE_ID
INNER JOIN PIZZAS p 
ON mi.PIZZA_ID = p.PIZZA_ID
WHERE mi.QUANTITY = 0

-- 6. List all pizzas and their default toppings (pizza_name, topping_name), ordered by pizza_name, topping_name.
SELECT p.NAME pizza_name, t.NAME topping_name
FROM PIZZAS p 
INNER JOIN PIZZA_TOPPINGS pt 
ON p.PIZZA_ID = pt.PIZZA_ID
INNER JOIN  TOPPINGS t 
ON pt.TOPPING_ID = t.TOPPING_ID 

-- 7. Find all pizzas that have 'Jalapenos' as a default topping (pizza_name, base_price).
SELECT p.NAME pizza_name, p.BASE_PRICE 
FROM PIZZAS p 
INNER JOIN PIZZA_TOPPINGS pt 
ON p.PIZZA_ID = pt.PIZZA_ID
INNER JOIN  TOPPINGS t 
ON pt.TOPPING_ID = t.TOPPING_ID
WHERE t.NAME = 'Jalapenos'

-- 8. For order_id = 1, list each pizza name, quantity, and unit_price.
SELECT p.NAME, oi.QUANTITY, oi.UNIT_PRICE 
FROM ORDER_ITEMS oi 
INNER JOIN PIZZAS p 
ON oi.PIZZA_ID = p.PIZZA_ID 
WHERE oi.ORDER_ID = 1

-- 9. Find all registered customers who have never placed an order (customer_id, first_name, last_name, email).
SELECT c.customer_id, c.first_name, c.last_name, c.email
FROM CUSTOMERS c 
LEFT JOIN ORDERS o 
ON c.CUSTOMER_ID = o.CUSTOMER_ID 
WHERE o.ORDER_ID IS NULL

-- 10. Find all pizzas on the menu that have never appeared in order_items (pizza_id, name, base_price).
SELECT p.PIZZA_ID, p.NAME, p.BASE_PRICE
FROM PIZZAS p 
LEFT JOIN ORDER_ITEMS oi 
ON p.PIZZA_ID = oi.PIZZA_ID
WHERE oi.ORDER_ID IS NULL

