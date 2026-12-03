PRAGMA foreign_keys = ON;

.headers on
.mode column

-- Loyalty account: at most one account for each customer.
CREATE TABLE IF NOT EXISTS loyalty_accounts (
    account_id    INTEGER PRIMARY KEY,
    customer_id   INTEGER NOT NULL UNIQUE,
    date_created  TEXT NOT NULL,
    tier          TEXT NOT NULL DEFAULT 'bronze'
                  CHECK (tier IN ('bronze', 'silver', 'gold')),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

-- Rewards available to loyalty account holders.
CREATE TABLE IF NOT EXISTS rewards (
    reward_id      INTEGER PRIMARY KEY,
    name           TEXT NOT NULL,
    points_cost    INTEGER NOT NULL,
    tier_required  TEXT NOT NULL
                  CHECK (tier_required IN ('bronze', 'silver', 'gold'))
);

-- Junction table: an order may use more than one reward.
CREATE TABLE IF NOT EXISTS reward_transactions (
    order_id     INTEGER,
    reward_id    INTEGER,
    points_cost  INTEGER NOT NULL,
    PRIMARY KEY (order_id, reward_id),
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (reward_id) REFERENCES rewards(reward_id)
);

SELECT name FROM sqlite_master
WHERE type = 'table'
ORDER BY name;
