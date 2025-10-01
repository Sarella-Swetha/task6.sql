-- ================================================
-- Task 6: Subqueries and Nested Queries
-- Schema: ecommerce_db
-- ================================================

USE ecommerce_db;

-- 1. Find users who have placed at least one order
SELECT user_id, username
FROM users
WHERE user_id IN (
    SELECT DISTINCT user_id
    FROM orders
);

-- 2. Find products priced above the average price
SELECT product_id, name AS product_name, price
FROM products
WHERE price > (
    SELECT AVG(price) FROM products
);

-- 3. Find the order details of the latest order placed
SELECT *
FROM orders
WHERE order_date = (
    SELECT MAX(order_date) FROM orders
);

-- 4. Get users who have never placed an order
SELECT username
FROM users
WHERE user_id NOT IN (
    SELECT DISTINCT user_id FROM orders
);

-- 5. Show the most expensive product in each price group (no category column in schema)
SELECT name AS product_name, price
FROM products p1
WHERE price = (
    SELECT MAX(price)
    FROM products p2
);

-- 6. List users with total order amount greater than 5000
SELECT u.username, SUM(o.total_amount) AS total_spent
FROM users u
JOIN orders o ON u.user_id = o.user_id
GROUP BY u.username
HAVING SUM(o.total_amount) > 5000;

-- 7. Find products that were ordered more than the average order quantity
SELECT p.name AS product_name, SUM(oi.quantity) AS total_qty
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
GROUP BY p.name
HAVING SUM(oi.quantity) > (
    SELECT AVG(quantity) FROM order_items
);
