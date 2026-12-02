-- Database Verification
-- Dark stores: 13
-- Hour bands: 17
-- Total orders: 6000
-- Cancelled orders: 384
-- Delivered orders: 5616
-- All verification counts match the acceptance criteria.

SELECT COUNT(*) FROM dark_stores;

SELECT COUNT(*) FROM hour_bands;

SELECT COUNT(*) FROM orders;

SELECT status, COUNT(*) AS order_count
FROM orders
GROUP BY status;