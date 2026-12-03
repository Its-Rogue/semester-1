.headers on
.mode column

.tables

-- Primary keys: identify unique rows in each relation.
SELECT customer_id, name FROM customers LIMIT 10;
SELECT restaurant_id, name FROM restaurants LIMIT 10;
SELECT item_id, name FROM menu_items LIMIT 10;
SELECT order_id, customer_id, restaurant_id FROM orders LIMIT 10;

-- Foreign keys: trace each order to one customer and restaurant.
SELECT o.order_id, c.name AS customer, r.name AS restaurant
FROM orders AS o
JOIN customers AS c ON c.customer_id = o.customer_id
JOIN restaurants AS r ON r.restaurant_id = o.restaurant_id
LIMIT 20;

-- Composite key: an order and item identify a row in order_items.
SELECT order_id, item_id, quantity
FROM order_items
LIMIT 20;

-- Unique review check: at most one review per order.
SELECT order_id, COUNT(*) AS review_count
FROM reviews
GROUP BY order_id
HAVING COUNT(*) > 1;

-- Orphan checks should return no rows.
SELECT o.order_id FROM orders o
LEFT JOIN customers c ON c.customer_id = o.customer_id
WHERE c.customer_id IS NULL;

SELECT o.order_id FROM orders o
LEFT JOIN restaurants r ON r.restaurant_id = o.restaurant_id
WHERE r.restaurant_id IS NULL;