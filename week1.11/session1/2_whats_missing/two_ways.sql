-- Second-way solutions using NOT EXISTS.

-- Email 1: dishes nobody orders
SELECT m.restaurant_id, m.name
FROM menu_items m
WHERE NOT EXISTS (
    SELECT 1
    FROM order_items oi
    WHERE oi.item_id = m.item_id
);

-- Email 2: orders without a review
SELECT o.order_id, o.customer_id
FROM orders o
WHERE NOT EXISTS (
    SELECT 1
    FROM reviews r
    WHERE r.order_id = o.order_id
);
