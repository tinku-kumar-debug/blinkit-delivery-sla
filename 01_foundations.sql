-- (a) Stores located in Mumbai
SELECT *
FROM dark_stores
WHERE city = 'Mumbai';
-- (b) List of unique clusters
SELECT DISTINCT cluster
FROM dark_stores;
-- (c) Stores whose names start with Powai
SELECT *
FROM dark_stores
WHERE store_name LIKE 'Powai%';
-- (d) Five slowest orders
SELECT *
FROM orders
ORDER BY delivery_minutes DESC, order_id ASC
LIMIT 5;
-- (e) Orders delivered between 11 and 15 minutes
SELECT *
FROM orders
WHERE delivery_minutes BETWEEN 11 AND 15;
-- (f) Orders with no delivery time
SELECT *
FROM orders
WHERE delivery_minutes IS NULL;
-- (g) Minutes over SLA for delivered orders
SELECT order_id, delivery_minutes,
       delivery_minutes - 10 AS minutes_over_sla
FROM orders
WHERE status = 'Delivered';