-- =============================================================================
-- Task 05 - SQL Queries with Joins
-- Write your SQL query under each comment and test it in DBeaver!
-- =============================================================================

-- 1. List all orders with machine code and city (order_id, code, city, order_timestamp, total_price).

SELECT ORDER_ID, ORDER_TIMESTAMP, TOTAL_PRICE, CODE, CITY FROM ORDERS LEFT JOIN MACHINES

-- 2. List all orders placed by registered customers (order_id, first_name, last_name, total_price, order_status).



-- 3. List ALL orders (including guest orders) with customer first_name and last_name if available, ordered by order_id.


-- 4. Show machine stock: machine code, city, pizza name, and quantity, ordered by code then pizza name.


-- 5. Find all out-of-stock pizzas (quantity = 0) with machine code, location_name, pizza name, and last_restocked.


-- 6. List all pizzas and their default toppings (pizza_name, topping_name), ordered by pizza_name, topping_name.


-- 7. Find all pizzas that have 'Jalapenos' as a default topping (pizza_name, base_price).


-- 8. For order_id = 1, list each pizza name, quantity, and unit_price.


-- 9. Find all registered customers who have never placed an order (customer_id, first_name, last_name, email).


-- 10. Find all pizzas on the menu that have never appeared in order_items (pizza_id, name, base_price).

