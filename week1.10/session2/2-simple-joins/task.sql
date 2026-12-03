.headers on
.mode column

-- How many loyalty account holders are there in each tier?
SELECT tier, COUNT(*) AS account_count
FROM loyalty_accounts
GROUP BY tier
ORDER BY account_count DESC, tier ASC;

-- Show each order ID next to its restaurant name.
SELECT o.order_id, r.name AS restaurant_name
FROM orders AS o
JOIN restaurants AS r ON r.restaurant_id = o.restaurant_id;

-- Show each menu item name next to its restaurant name.
SELECT m.name AS menu_item, r.name AS restaurant_name
FROM menu_items AS m
JOIN restaurants AS r ON r.restaurant_id = m.restaurant_id;

-- Show each loyalty account tier next to the customer's name.
SELECT c.name AS customer_name, l.tier
FROM loyalty_accounts AS l
JOIN customers AS c ON c.customer_id = l.customer_id;

-- List all orders from Italian restaurants, newest first.
SELECT o.order_id, o.order_time
FROM orders AS o
JOIN restaurants AS r ON r.restaurant_id = o.restaurant_id
WHERE r.cuisine = 'Italian'
ORDER BY o.order_time DESC;

-- Show every reward transaction with the reward name.
SELECT rt.order_id, rw.name AS reward_name, rt.points_cost
FROM reward_transactions AS rt
JOIN rewards AS rw ON rw.reward_id = rt.reward_id;

-- How many menu items does each restaurant offer?
SELECT r.name AS restaurant_name, COUNT(m.item_id) AS item_count
FROM restaurants AS r
LEFT JOIN menu_items AS m ON m.restaurant_id = r.restaurant_id
GROUP BY r.restaurant_id, r.name
ORDER BY item_count DESC, restaurant_name ASC;

-- How many orders has each driver delivered, busiest first?
SELECT d.name AS driver_name, COUNT(o.order_id) AS delivered_count
FROM drivers AS d
LEFT JOIN orders AS o ON o.driver_id = d.driver_id
GROUP BY d.driver_id, d.name
ORDER BY delivered_count DESC, driver_name ASC;

-- Which reward has been used the most?
SELECT rw.name AS reward_name, COUNT(*) AS use_count
FROM reward_transactions AS rt
JOIN rewards AS rw ON rw.reward_id = rt.reward_id
GROUP BY rw.reward_id, rw.name
ORDER BY use_count DESC, reward_name ASC
LIMIT 1;

-- Challenge: average review rating for each restaurant.
SELECT r.name AS restaurant_name, ROUND(AVG(rv.rating), 1) AS average_rating
FROM restaurants AS r
JOIN orders AS o ON o.restaurant_id = r.restaurant_id
JOIN reviews AS rv ON rv.order_id = o.order_id
GROUP BY r.restaurant_id, r.name
ORDER BY average_rating DESC, restaurant_name ASC;
