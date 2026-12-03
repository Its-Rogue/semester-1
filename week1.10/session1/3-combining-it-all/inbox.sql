.headers on
.mode column

-- 1. Average delivery fee rounded to two decimal places.
SELECT ROUND(AVG(delivery_fee), 2) AS average_delivery_fee FROM orders;
-- The average delivery fee is shown rounded to two decimal places.

-- 2. Customers without a phone number.
SELECT COUNT(*) AS customers_without_phone
FROM customers
WHERE phone IS NULL;
-- This counts customers whose phone field is missing.

-- 3. Restaurant count for each cuisine.
SELECT cuisine, COUNT(*) AS restaurant_count
FROM restaurants
GROUP BY cuisine
ORDER BY cuisine ASC;
-- This shows how many restaurants serve each cuisine.

-- 4. Orders that do not have a driver yet.
SELECT COUNT(*) AS orders_without_driver
FROM orders
WHERE driver_id IS NULL;
-- This counts orders waiting for a driver.

-- 5. The restaurant with the most orders, using restaurant ID.
SELECT restaurant_id, COUNT(*) AS order_count
FROM orders
GROUP BY restaurant_id
ORDER BY order_count DESC, restaurant_id ASC
LIMIT 1;
-- The first row is the busiest restaurant.

-- 6. Maximum number of orders assigned to one driver.
SELECT COUNT(*) AS maximum_driver_orders
FROM (
    SELECT driver_id
    FROM orders
    WHERE driver_id IS NOT NULL
    GROUP BY driver_id
    ORDER BY COUNT(*) DESC
    LIMIT 1
);
-- This counts the workload of the busiest driver.

-- 7. Rating given most often.
SELECT rating, COUNT(*) AS review_count
FROM reviews
GROUP BY rating
ORDER BY review_count DESC, rating ASC
LIMIT 1;
-- The first row is the most common star rating.

-- 8. Cuisines represented by more than three restaurants.
SELECT cuisine, COUNT(*) AS restaurant_count
FROM restaurants
GROUP BY cuisine
HAVING COUNT(*) > 3
ORDER BY restaurant_count DESC, cuisine ASC;
-- These cuisines meet the management threshold.

-- 9. Restaurant menu-item counts and least populated restaurant.
SELECT restaurant_id, COUNT(*) AS item_count
FROM menu_items
GROUP BY restaurant_id
ORDER BY item_count ASC, restaurant_id ASC
LIMIT 1;
-- The first row has the fewest menu items; compare item_count with 1 to verify the diagram claim.

-- 10. Customer who has referred the most people.
SELECT referred_by AS customer_id, COUNT(*) AS referral_count
FROM customers
WHERE referred_by IS NOT NULL
GROUP BY referred_by
ORDER BY referral_count DESC, referred_by ASC
LIMIT 1;
-- The first row has referred the most customers.
