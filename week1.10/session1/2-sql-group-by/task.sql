.headers on
.mode column

-- Number of menu items at each restaurant.
SELECT restaurant_id, COUNT(*) AS item_count
FROM menu_items
GROUP BY restaurant_id
ORDER BY item_count DESC, restaurant_id ASC;

-- Number of orders for each restaurant.
SELECT restaurant_id, COUNT(*) AS order_count
FROM orders
GROUP BY restaurant_id
ORDER BY order_count DESC, restaurant_id ASC;

-- Average menu price by restaurant.
SELECT restaurant_id, ROUND(AVG(price), 2) AS average_price
FROM menu_items
GROUP BY restaurant_id
ORDER BY average_price DESC;

-- Number of vegetarian items at each restaurant.
SELECT restaurant_id, COUNT(*) AS vegetarian_items
FROM menu_items
WHERE is_vegetarian = 1
GROUP BY restaurant_id
HAVING COUNT(*) >= 3
ORDER BY vegetarian_items DESC;

-- Restaurants with fewer than 20 orders.
SELECT restaurant_id, COUNT(*) AS order_count
FROM orders
GROUP BY restaurant_id
HAVING COUNT(*) < 20
ORDER BY order_count ASC;

-- Cuisines represented by more than three restaurants.
SELECT cuisine, COUNT(*) AS restaurant_count
FROM restaurants
GROUP BY cuisine
HAVING COUNT(*) > 3
ORDER BY restaurant_count DESC, cuisine ASC;
