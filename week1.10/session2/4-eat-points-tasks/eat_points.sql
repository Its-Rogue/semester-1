.headers on
.mode column

-- 1. Rewards costing 300 points or fewer, cheapest first.
SELECT reward_id, name, points_cost, tier_required
FROM rewards
WHERE points_cost <= 300
ORDER BY points_cost ASC, name ASC;

-- 2. Loyalty accounts created in November 2026.
SELECT COUNT(*) AS november_account_count
FROM loyalty_accounts
WHERE date_created LIKE '2026-11-%';

-- 3. Add Free garlic bread for bronze and above.
INSERT OR IGNORE INTO rewards (reward_id, name, points_cost, tier_required)
VALUES (9, 'Free garlic bread', 150, 'bronze');

-- 4. Preview and update customer account 5.
SELECT * FROM loyalty_accounts WHERE account_id = 5;
UPDATE loyalty_accounts SET tier = 'silver' WHERE account_id = 5;
SELECT * FROM loyalty_accounts WHERE account_id = 5;

-- 5. A CHECK constraint rejects a platinum tier.
-- UPDATE loyalty_accounts SET tier = 'platinum' WHERE account_id = 6;
-- The account table's CHECK constraint causes the rejection.

-- 6. Total and average reward points spent.
SELECT SUM(points_cost) AS total_points_spent,
       ROUND(AVG(points_cost), 1) AS average_points_spent
FROM reward_transactions;

-- 7. Tiers with more than 10 accounts.
SELECT tier, COUNT(*) AS account_count
FROM loyalty_accounts
GROUP BY tier
HAVING COUNT(*) > 10
ORDER BY account_count DESC, tier ASC;

-- 8. Customers with gold accounts.
SELECT c.name
FROM loyalty_accounts AS l
JOIN customers AS c ON c.customer_id = l.customer_id
WHERE l.tier = 'gold'
ORDER BY c.name ASC;

-- 9. Reward popularity and total points spent.
SELECT r.name,
       COUNT(rt.order_id) AS times_used,
       SUM(rt.points_cost) AS total_points_spent
FROM rewards AS r
LEFT JOIN reward_transactions AS rt ON rt.reward_id = r.reward_id
GROUP BY r.reward_id, r.name
ORDER BY times_used DESC, r.name ASC;

-- 10. Reward transactions with reward name and order time.
SELECT rt.order_id,
       r.name AS reward_name,
       o.order_time,
       rt.points_cost
FROM reward_transactions AS rt
JOIN rewards AS r ON r.reward_id = rt.reward_id
JOIN orders AS o ON o.order_id = rt.order_id
ORDER BY o.order_time DESC, rt.order_id ASC;

-- 11. Customers who spent more than 500 points.
SELECT c.name,
       SUM(rt.points_cost) AS total_points_spent
FROM reward_transactions AS rt
JOIN orders AS o ON o.order_id = rt.order_id
JOIN customers AS c ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.name
HAVING SUM(rt.points_cost) > 500
ORDER BY total_points_spent DESC, c.name ASC;

-- 12. Reward transactions violating the tier rule.
SELECT rt.order_id,
       rt.reward_id,
       c.name AS customer_name,
       l.tier AS account_tier,
       r.tier_required
FROM reward_transactions AS rt
JOIN rewards AS r ON r.reward_id = rt.reward_id
JOIN orders AS o ON o.order_id = rt.order_id
JOIN loyalty_accounts AS l ON l.customer_id = o.customer_id
JOIN customers AS c ON c.customer_id = l.customer_id
WHERE CASE l.tier
        WHEN 'bronze' THEN 1
        WHEN 'silver' THEN 2
        WHEN 'gold' THEN 3
      END
      < CASE r.tier_required
          WHEN 'bronze' THEN 1
          WHEN 'silver' THEN 2
          WHEN 'gold' THEN 3
        END;

-- 13.1: points earned under the manager's rule (50 per qualifying order).
SELECT l.account_id,
       c.name,
       COUNT(o.order_id) * 50 AS points_earned
FROM loyalty_accounts AS l
JOIN customers AS c ON c.customer_id = l.customer_id
LEFT JOIN orders AS o
  ON o.customer_id = l.customer_id
 AND o.order_time >= l.date_created
GROUP BY l.account_id, c.name
ORDER BY l.account_id;

-- 13.2: points spent across reward transactions.
SELECT l.account_id,
       c.name,
       COALESCE(SUM(rt.points_cost), 0) AS points_spent
FROM loyalty_accounts AS l
JOIN customers AS c ON c.customer_id = l.customer_id
LEFT JOIN orders AS o ON o.customer_id = l.customer_id
LEFT JOIN reward_transactions AS rt ON rt.order_id = o.order_id
GROUP BY l.account_id, c.name
ORDER BY l.account_id;

-- 14.1: proposed tier_history entity is described below.
-- 14.2: one customer account has many tier history records (1:N).
CREATE TABLE IF NOT EXISTS tier_history (
    history_id INTEGER PRIMARY KEY,
    account_id INTEGER NOT NULL,
    tier TEXT NOT NULL CHECK (tier IN ('bronze', 'silver', 'gold')),
    changed_at TEXT NOT NULL,
    FOREIGN KEY (account_id) REFERENCES loyalty_accounts(account_id)
);
