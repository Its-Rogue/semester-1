.headers on
.mode column

-- 1. Predict: this returns Indian restaurants only.
SELECT name, cuisine FROM restaurants WHERE cuisine = 'Indian';

-- 2. Predict: this returns menu items costing less than 8, ordered cheaply.
SELECT name, price FROM menu_items
WHERE price < 8
ORDER BY price ASC;

-- 3. Predict: this returns customers with Leeds University email addresses.
SELECT name, email FROM customers
WHERE email LIKE '%@leeds.ac.uk'
LIMIT 20;

-- 4. Predict: COUNT with DISTINCT returns the number of unique cuisines.
SELECT COUNT(DISTINCT cuisine) AS cuisine_count FROM restaurants;

-- 5. Predict: AND and OR are different unless brackets group the conditions.
SELECT name, cuisine, hygiene_rating
FROM restaurants
WHERE (cuisine = 'Thai' OR cuisine = 'Indian') AND hygiene_rating = 5;

-- 6. Predict: the highest-priced five items, ties need a second sort column.
SELECT name, price FROM menu_items
ORDER BY price DESC, name ASC
LIMIT 5;

