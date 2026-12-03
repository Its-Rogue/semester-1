.headers on
.mode column

-- Recap: inspect schema and data.
.tables
SELECT COUNT(*) AS customer_count FROM customers;
SELECT COUNT(*) AS restaurant_count FROM restaurants;

-- Filter restaurants.
SELECT name, cuisine, hygiene_rating
FROM restaurants
WHERE hygiene_rating >= 4
ORDER BY hygiene_rating DESC, name ASC;

-- Sort and limit vegetarian menu items.
SELECT name, price
FROM menu_items
WHERE is_vegetarian = 1
ORDER BY price ASC, name ASC
LIMIT 10;

-- Join orders to customers and restaurants.
SELECT o.order_id, c.name AS customer, r.name AS restaurant, o.status, o.order_time
FROM orders AS o
JOIN customers AS c ON c.customer_id = o.customer_id
JOIN restaurants AS r ON r.restaurant_id = o.restaurant_id
LIMIT 20;

-- Aggregate order counts by status.
SELECT status, COUNT(*) AS order_count
FROM orders
GROUP BY status
ORDER BY order_count DESC;
