# Task 2: CSV versus SQL

The `orders_export.csv` file contains a flattened export of Leeds Eats order data.
Each row repeats order, customer, restaurant, and driver information.

## Observations

- CSV is easy to open and share, but repeated values can become inconsistent.
- SQL separates entities into tables and links them with primary and foreign keys.
- CSV rows cannot enforce data types or relationships.
- SQL supports joins, constraints, sorting, filtering, and aggregates.

## SQL comparison

Open `leeds_eats.db` and compare a normalised query with the exported data:

```sql
SELECT o.order_id, c.name AS customer, r.name AS restaurant,
       r.postcode, r.cuisine
FROM orders AS o
JOIN customers AS c ON c.customer_id = o.customer_id
JOIN restaurants AS r ON r.restaurant_id = o.restaurant_id
LIMIT 20;
```

To calculate the number of unique orders, use `COUNT(DISTINCT order_id)` in SQL.
To preserve repeated order items, the normalised database uses `order_items` rather than duplicating order columns.
