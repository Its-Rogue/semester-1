-- W1
SELECT m.membership,
       COUNT(t.trip_id) AS trip_count,
       ROUND(SUM(t.cost), 2) AS total_cost
FROM trips AS t
JOIN members AS m ON m.member_id = t.member_id
GROUP BY m.membership
ORDER BY trip_count DESC, m.membership ASC;

-- W2
SELECT m.first_name,
       m.last_name,
       COUNT(t.trip_id) AS trip_count
FROM members AS m
JOIN trips AS t ON t.member_id = m.member_id
GROUP BY m.member_id, m.first_name, m.last_name
HAVING COUNT(t.trip_id) > 10
ORDER BY trip_count DESC, m.last_name ASC;

-- W3
SELECT t.trip_id,
       m.last_name,
       s.name AS start_station,
       t.duration_mins
FROM trips AS t
JOIN members AS m ON m.member_id = t.member_id
JOIN stations AS s ON s.station_id = t.start_station
WHERE t.duration_mins > 60
ORDER BY t.duration_mins DESC, t.trip_id ASC;

-- W4
SELECT s.name AS station_name,
       COUNT(t.trip_id) AS trip_count
FROM trips AS t
JOIN stations AS s ON s.station_id = t.start_station
WHERE t.start_time LIKE '2026-11-%'
GROUP BY s.station_id, s.name
HAVING COUNT(t.trip_id) > 5
ORDER BY trip_count DESC, station_name ASC;

-- W5
SELECT m.last_name,
       ROUND(SUM(t.cost), 2) AS electric_spend
FROM trips AS t
JOIN members AS m ON m.member_id = t.member_id
JOIN bikes AS b ON b.bike_id = t.bike_id
WHERE b.bike_type = 'electric'
GROUP BY m.member_id, m.last_name
HAVING SUM(t.cost) > 50
ORDER BY electric_spend DESC, m.last_name ASC;