.headers on
.mode column

-- Transactions make several dependent changes atomic.
-- Order 5001 is used by the class example and may already exist, so this example rolls back after testing.
BEGIN;

SELECT 'Before transaction' AS stage, COUNT(*) AS matching_rows
FROM orders WHERE order_id = 5001;

INSERT OR IGNORE INTO orders (order_id, customer_id, restaurant_id, status)
VALUES (5001, 12, 3, 'placed');

INSERT OR IGNORE INTO order_items (order_id, item_id, quantity)
VALUES (5001, 87, 2);

SELECT o.order_id, c.name AS customer, r.name AS restaurant, o.status
FROM orders AS o
JOIN customers AS c ON c.customer_id = o.customer_id
JOIN restaurants AS r ON r.restaurant_id = o.restaurant_id
WHERE o.order_id = 5001;

-- ROLLBACK cancels both inserts. Replace ROLLBACK with COMMIT to keep them.
ROLLBACK;

-- Safe update pattern: preview by primary key first.
SELECT * FROM restaurants WHERE restaurant_id = 1;

-- This UPDATE should be run only after the preview confirms one intended row.
-- UPDATE restaurants SET postcode = 'LS6 3QR' WHERE restaurant_id = 1;

-- Safe delete pattern: preview by primary key first.
SELECT * FROM customers WHERE customer_id = 57;
-- DELETE FROM customers WHERE customer_id = 57;
