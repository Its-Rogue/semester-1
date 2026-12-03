.headers on
.mode column

-- Bronze 1: every column for every driver.
SELECT * FROM drivers;

-- Bronze 2: Bangkok Garden dishes (restaurant 3), name and price.
SELECT name, price FROM menu_items
WHERE restaurant_id = 3
ORDER BY name;

-- Bronze 3: Indian restaurants.
SELECT name FROM restaurants WHERE cuisine = 'Indian';

-- Bronze 4: customer count.
SELECT COUNT(*) AS customer_count FROM customers;

-- Silver 5: vegetarian dishes up to 8 pounds, cheapest first.
SELECT name, price FROM menu_items
WHERE is_vegetarian = 1 AND price <= 8
ORDER BY price ASC, name ASC;

-- Silver 6: poor hygiene ratings, worst first.
SELECT name, hygiene_rating FROM restaurants
WHERE hygiene_rating < 4
ORDER BY hygiene_rating ASC, name ASC;

-- Silver 7: LS6 restaurants, best rated first.
-- Postcodes are not precise proximity data: the same outward code does not prove two addresses are near.
SELECT name, postcode, hygiene_rating FROM restaurants
WHERE postcode LIKE 'LS6%'
ORDER BY hygiene_rating DESC, name ASC;

-- Silver 8: University of Leeds email addresses, newest customers first.
-- Leeds Eats should not send unsolicited marketing email without lawful consent and a clear opt-out.
SELECT name, email, joined_date FROM customers
WHERE email LIKE '%@leeds.ac.uk'
ORDER BY joined_date DESC;

-- Silver 9: ten most recent cancelled orders.
SELECT order_id, customer_id, restaurant_id, order_time, status
FROM orders
WHERE status = 'cancelled'
ORDER BY order_time DESC
LIMIT 10;

-- Silver 10: Pasta Pronto vegetarian dishes and most expensive dish.
SELECT name, price FROM menu_items
WHERE restaurant_id = 4 AND is_vegetarian = 1
ORDER BY price ASC, name ASC;

SELECT name, price FROM menu_items
WHERE restaurant_id = 4
ORDER BY price DESC, name ASC
LIMIT 1;

-- Gold 11: support needs the order, customer, restaurant, time, and status to investigate stuck October orders.
SELECT o.order_id, c.name AS customer, r.name AS restaurant, o.order_time, o.status
FROM orders AS o
JOIN customers AS c ON c.customer_id = o.customer_id
JOIN restaurants AS r ON r.restaurant_id = o.restaurant_id
WHERE o.status = 'placed' AND o.order_time >= '2026-10-01' AND o.order_time < '2026-11-01';

-- Gold 12: the first query has WHERE after ORDER BY; the second does not sort by price.
SELECT name, price FROM menu_items
WHERE is_vegetarian = 1
ORDER BY price ASC
LIMIT 5;

-- Gold 13: cheapest item(s); LIMIT 5 exposes multiple equally fair choices.
SELECT name, price FROM menu_items
ORDER BY price ASC
LIMIT 1;

SELECT name, price FROM menu_items
ORDER BY price ASC, name ASC
LIMIT 5;

-- Gold 14: late-night order count and share of all orders.
SELECT
    SUM(CASE WHEN substr(order_time, 12, 5) >= '21:00' THEN 1 ELSE 0 END) AS late_night_orders,
    COUNT(*) AS all_orders,
    ROUND(100.0 * SUM(CASE WHEN substr(order_time, 12, 5) >= '21:00' THEN 1 ELSE 0 END) / COUNT(*), 2) AS late_night_percent
FROM orders;
-- The count alone is not enough: compare weekdays, demand, profitability, delivery capacity, and the menu target.

-- Gold 15: customer question, ordering nearby Indian restaurants by hygiene rating.
SELECT name, postcode, hygiene_rating
FROM restaurants
WHERE cuisine = 'Indian' AND postcode LIKE 'LS%'
ORDER BY hygiene_rating DESC, name ASC;

