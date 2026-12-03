.headers on
.mode column

-- Show all relations and their structure.
.tables
.schema customers
.schema restaurants
.schema menu_items
.schema orders
.schema order_items
.schema drivers
.schema reviews

-- Cardinality: number of tuples in each relation.
SELECT 'customers' AS relation, COUNT(*) AS cardinality FROM customers
UNION ALL SELECT 'restaurants', COUNT(*) FROM restaurants
UNION ALL SELECT 'menu_items', COUNT(*) FROM menu_items
UNION ALL SELECT 'orders', COUNT(*) FROM orders
UNION ALL SELECT 'order_items', COUNT(*) FROM order_items
UNION ALL SELECT 'drivers', COUNT(*) FROM drivers
UNION ALL SELECT 'reviews', COUNT(*) FROM reviews;

-- Degree: number of attributes in selected relations.
SELECT 'customers' AS relation, 7 AS degree
UNION ALL SELECT 'restaurants', 5
UNION ALL SELECT 'menu_items', 6
UNION ALL SELECT 'orders', 7
UNION ALL SELECT 'order_items', 4
UNION ALL SELECT 'drivers', 4
UNION ALL SELECT 'reviews', 5;

-- Orders with their customer and restaurant relationships.
SELECT o.order_id, c.name AS customer, r.name AS restaurant
FROM orders AS o
JOIN customers AS c ON c.customer_id = o.customer_id
JOIN restaurants AS r ON r.restaurant_id = o.restaurant_id
LIMIT 20; 