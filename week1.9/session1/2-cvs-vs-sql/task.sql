.headers on
.mode column

-- Compare normalised SQL rows with the flattened CSV export.
SELECT o.order_id, c.name AS customer, r.name AS restaurant,
       r.postcode, r.cuisine, c.email, o.order_time
FROM orders AS o
JOIN customers AS c ON c.customer_id = o.customer_id
JOIN restaurants AS r ON r.restaurant_id = o.restaurant_id
LIMIT 20;

-- Counts show the difference between orders and order-item rows.
SELECT COUNT(*) AS csv_style_order_rows FROM order_items;
SELECT COUNT(DISTINCT order_id) AS normalised_unique_orders FROM orders;

-- Filtering is easier and less error-prone in SQL.
SELECT c.name, r.name AS restaurant, r.cuisine
FROM orders AS o
JOIN customers AS c ON c.customer_id = o.customer_id
JOIN restaurants AS r ON r.restaurant_id = o.restaurant_id
WHERE r.cuisine = 'Italian';
