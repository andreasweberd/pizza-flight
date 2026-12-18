-- =============================================================================
-- Task 05 - SQL Queries with Joins
-- Write your SQL query under each comment and test it in DBeaver!
-- =============================================================================

-- 1. List all orders with machine code and city (order_id, code, city, order_timestamp, total_price).

SELECT o.order_id,
	   m.code,
	   m.city,	   
	   o.order_timestamp,
	   o.total_price
FROM orders o 
LEFT JOIN machines m ON o.machine_id = m.machine_id

-- 2. List all orders placed by registered customers (order_id, first_name, last_name, total_price, order_status).

SELECT o.order_id,
	   c.first_name,
	   c.last_name,
	   o.total_price,
	   o.order_status
FROM orders o
LEFT JOIN customers c ON o.customer_id = c.customer_id
WHERE c.registered_date IS NOT NULL


-- 3. List ALL orders (including guest orders) with customer first_name and last_name if available, ordered by order_id.

SELECT o.order_id,
	   c.first_name,
	   c.last_name
FROM orders o
LEFT JOIN customers c ON o.customer_id = c.customer_id
ORDER BY o.order_id

-- 4. Show machine stock: machine code, city, pizza name, and quantity, ordered by code then pizza name.

SELECT m.code,
	   m.city,
	   p.name,
	   mi.quantity
FROM machine_inventory mi
LEFT JOIN machines m ON mi.machine_id = m.machine_id
LEFT JOIN pizzas p ON mi.pizza_id = p.pizza_id
ORDER BY m.code, p.name

-- 5. Find all out-of-stock pizzas (quantity = 0) with machine code, location_name, pizza name, and last_restocked.

SELECT m.code,
	   m.location_name,
	   mi.quantity,
	   p.name,
	   mi.last_restocked
FROM machine_inventory mi
LEFT JOIN machines m ON mi.machine_id = m.machine_id
LEFT JOIN pizzas p ON mi.pizza_id = p.pizza_id
WHERE mi.quantity = 0

-- 6. List all pizzas and their default toppings (pizza_name, topping_name), ordered by pizza_name, topping_name.

SELECT p.name AS pizza_name,
	   t.name AS topping_name
FROM pizzas p
LEFT JOIN pizza_toppings pt ON p.pizza_id = pt.pizza_id
LEFT JOIN toppings t ON pt.topping_id = t.topping_id
ORDER BY p.name, t.name

-- 7. Find all pizzas that have 'Jalapenos' as a default topping (pizza_name, base_price).

SELECT p.name AS pizza_name,
	   p.base_price
FROM pizzas p
LEFT JOIN pizza_toppings pt ON p.pizza_id = pt.pizza_id
LEFT JOIN toppings t ON pt.topping_id = t.topping_id
WHERE t.name = 'Jalapenos'

-- 8. For order_id = 1, list each pizza name, quantity, and unit_price.

SELECT oi.order_id,
	   p.name,
	   mi.quantity,
	   oi.unit_price
FROM order_items oi
LEFT JOIN pizzas p ON oi.pizza_id = p.pizza_id
LEFT JOIN machine_inventory mi ON p.pizza_id = mi.pizza_id
WHERE oi.order_id = 1

-- 9. Find all registered customers who have never placed an order (customer_id, first_name, last_name, email).

SELECT c.customer_id,
	   c.first_name,
	   c.last_name,
	   c.email
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
WHERE o.customer_id IS NULL


-- 10. Find all pizzas on the menu that have never appeared in order_items (pizza_id, name, base_price).

SELECT p.pizza_id,
	   p.name,
	   p.base_price
FROM pizzas p
LEFT JOIN order_items oi ON p.pizza_id = oi.PIZZA_ID
WHERE oi.order_id IS NULL