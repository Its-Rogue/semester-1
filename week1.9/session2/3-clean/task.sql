.headers on
.mode column

-- 1. Preview inconsistent restaurant cuisine values.
SELECT DISTINCT cuisine FROM restaurants ORDER BY cuisine;

-- 2. Clean cuisine names to consistent title case.
UPDATE restaurants SET cuisine = 'Indian' WHERE LOWER(cuisine) = 'indian';
UPDATE restaurants SET cuisine = 'Italian' WHERE LOWER(cuisine) = 'italian';
UPDATE restaurants SET cuisine = 'Japanese' WHERE LOWER(cuisine) = 'japanese';
UPDATE restaurants SET cuisine = 'Mexican' WHERE LOWER(cuisine) = 'mexican';

-- 3. Preview lowercase postcodes.
SELECT restaurant_id, name, postcode FROM restaurants
WHERE postcode <> UPPER(postcode);

-- 4. Normalise postcodes to uppercase.
UPDATE restaurants SET postcode = UPPER(postcode)
WHERE postcode IS NOT NULL AND postcode <> UPPER(postcode);

-- 5. Preview customer postcode variations.
SELECT DISTINCT postcode FROM customers ORDER BY postcode;

-- 6. Normalise customer postcodes to uppercase.
UPDATE customers SET postcode = UPPER(postcode)
WHERE postcode IS NOT NULL AND postcode <> UPPER(postcode);

-- 7. Verify the cleaned values.
SELECT DISTINCT cuisine FROM restaurants ORDER BY cuisine;
SELECT restaurant_id, name, postcode FROM restaurants
WHERE postcode IS NOT NULL AND postcode <> UPPER(postcode);
SELECT customer_id, name, postcode FROM customers
WHERE postcode IS NOT NULL AND postcode <> UPPER(postcode);

