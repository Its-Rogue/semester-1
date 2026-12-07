-- Quick practice: four questions with rows that don't match.

-- 1. Drivers who have never delivered an order
SELECT d.name
FROM drivers d
LEFT JOIN orders o
  ON d.driver_id = o.driver_id
WHERE o.order_id IS NULL;

-- 2. Menu items that have never been ordered
SELECT m.restaurant_id, m.name
FROM menu_items m
LEFT JOIN order_items oi
  ON m.item_id = oi.item_id
WHERE oi.order_id IS NULL;

-- 3. Orders that do not have a review
SELECT o.order_id
FROM orders o
LEFT JOIN reviews r
  ON o.order_id = r.order_id
WHERE r.review_id IS NULL;

-- 4. Customers who do not have a loyalty account
SELECT c.name, c.email
FROM customers c
LEFT JOIN loyalty_accounts la
  ON c.customer_id = la.customer_id
WHERE la.account_id IS NULL;
