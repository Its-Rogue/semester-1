-- Email 1: dishes nobody orders
SELECT m.restaurant_id, m.name
FROM menu_items m
LEFT JOIN order_items oi
  ON m.item_id = oi.item_id
WHERE oi.order_id IS NULL;
-- Reply: These menu items have never been ordered, with their restaurant IDs included.

-- Email 2: orders without a review
SELECT o.order_id, o.customer_id
FROM orders o
LEFT JOIN reviews r
  ON o.order_id = r.order_id
WHERE r.review_id IS NULL;
-- Reply: These orders do not have a review yet, along with their customer IDs.

-- Email 3: customers without Eat Points accounts
SELECT c.name, c.email
FROM customers c
LEFT JOIN loyalty_accounts la
  ON c.customer_id = la.customer_id
WHERE la.account_id IS NULL;
-- Reply: These customers have not opened an Eat Points account.

-- Email 4: orders per restaurant, including zero orders
SELECT r.restaurant_id, r.name, COUNT(o.order_id) AS order_count
FROM restaurants r
LEFT JOIN orders o
  ON r.restaurant_id = o.restaurant_id
GROUP BY r.restaurant_id, r.name
ORDER BY order_count DESC;
-- Reply: This shows every restaurant with its order count, with the busiest first.

-- Email 5: menu item counts per restaurant, including empty menus
SELECT r.restaurant_id, r.name, COUNT(m.item_id) AS menu_item_count
FROM restaurants r
LEFT JOIN menu_items m
  ON r.restaurant_id = m.restaurant_id
GROUP BY r.restaurant_id, r.name
ORDER BY menu_item_count ASC;
-- Reply: This shows every restaurant with its menu item count, smallest first.

-- Email 6: customer and referring customer names
SELECT c.name AS customer_name, ref.name AS referred_by
FROM customers c
LEFT JOIN customers ref
  ON c.referred_by = ref.customer_id;
-- Reply: Every customer is listed alongside their referring customer, or a blank if nobody referred them.

-- Email 7: delivered orders per driver, including zero
SELECT d.driver_id, d.name, COUNT(o.order_id) AS delivered_count
FROM drivers d
LEFT JOIN orders o
  ON d.driver_id = o.driver_id
 AND o.status = 'delivered'
GROUP BY d.driver_id, d.name
ORDER BY delivered_count ASC;
-- Reply: This shows every driver with their delivered-order count, lowest first.

-- Email 8: restaurants with no reviews
SELECT r.restaurant_id, r.name, COUNT(rev.review_id) AS review_count
FROM restaurants r
LEFT JOIN orders o
  ON r.restaurant_id = o.restaurant_id
LEFT JOIN reviews rev
  ON o.order_id = rev.order_id
GROUP BY r.restaurant_id, r.name
HAVING COUNT(rev.review_id) = 0;
-- Reply: These restaurants have no reviews at all, including restaurants with no orders.

-- Email 9: gold customers who have never used a reward
SELECT c.customer_id, c.name,
       COUNT(rt.reward_id) AS reward_count
FROM customers c
JOIN loyalty_accounts la
  ON c.customer_id = la.customer_id
 AND la.tier = 'gold'
LEFT JOIN orders o
  ON c.customer_id = o.customer_id
LEFT JOIN reward_transactions rt
  ON o.order_id = rt.order_id
GROUP BY c.customer_id, c.name
HAVING COUNT(rt.reward_id) = 0;
-- Reply: These gold-tier customers have never used a reward.
