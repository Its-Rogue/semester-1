.headers on
.mode column

-- Average menu item price.
SELECT ROUND(AVG(price), 2) AS average_price FROM menu_items;

-- Counts for total orders, assigned drivers, and unassigned drivers.
SELECT COUNT(*) AS total_orders FROM orders;
SELECT COUNT(driver_id) AS orders_with_driver FROM orders;
SELECT COUNT(*) AS orders_without_driver
FROM orders
WHERE driver_id IS NULL;

-- Number of distinct cuisines and restaurants.
SELECT COUNT(DISTINCT cuisine) AS cuisine_count FROM restaurants;
SELECT COUNT(*) AS restaurant_count FROM restaurants;

-- Highest, lowest, and total item prices.
SELECT MAX(price) AS highest_price FROM menu_items;
SELECT MIN(price) AS lowest_price FROM menu_items;
SELECT ROUND(SUM(price), 2) AS all_menu_prices FROM menu_items;

-- Reviews that exist at each star rating.
SELECT rating, COUNT(*) AS review_count
FROM reviews
GROUP BY rating
ORDER BY rating ASC;
