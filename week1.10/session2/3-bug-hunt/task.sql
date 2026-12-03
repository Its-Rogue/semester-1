.headers on
.mode column

-- 1: Qualified restaurant name and restricted join duplicate column.
SELECT r.restaurant_id, r.name
FROM orders AS o
JOIN restaurants AS r ON r.restaurant_id = o.restaurant_id;

-- 2: Orders join to drivers through driver_id, not customer_id.
SELECT o.order_id, d.name AS driver_name
FROM orders AS o
JOIN drivers AS d ON d.driver_id = o.driver_id;

-- 3: Orders must join customers through customer_id and add a join condition.
SELECT o.order_id, c.name AS customer_name
FROM orders AS o
JOIN customers AS c ON c.customer_id = o.customer_id;

-- 4: An order reaches menu items through order_items, not by item_id.
SELECT o.order_id, m.name AS menu_item
FROM orders AS o
JOIN order_items AS oi ON oi.order_id = o.order_id
JOIN menu_items AS m ON m.item_id = oi.item_id;

-- 5: Group and count one row per restaurant name.
SELECT r.name AS restaurant_name, COUNT(o.order_id) AS order_count
FROM orders AS o
JOIN restaurants AS r ON r.restaurant_id = o.restaurant_id
GROUP BY r.restaurant_id, r.name
ORDER BY order_count DESC, restaurant_name ASC;

