-- (a) Overall SLA compliance
SELECT ROUND(SUM(within_sla) * 100.0 / COUNT(delivery_minutes), 2) AS compliance_pct
FROM orders;
-- (a) Strict under-10-minute compliance
SELECT ROUND(
    COUNT(*) * 100.0 / (
        SELECT COUNT(delivery_minutes)
        FROM orders
    ), 2
) AS strict_compliance_pct
FROM orders
WHERE delivery_minutes < 10;
-- (b) SLA compliance by city
SELECT d.city,
       ROUND(SUM(o.within_sla) * 100.0 / COUNT(o.delivery_minutes), 2) AS compliance_pct
FROM orders AS o
INNER JOIN dark_stores AS d
ON o.store_id = d.store_id
GROUP BY d.city;
-- (b) SLA compliance by cluster
SELECT d.cluster,
       ROUND(SUM(o.within_sla) * 100.0 / COUNT(o.delivery_minutes), 2) AS compliance_pct
FROM orders AS o
JOIN dark_stores AS d
ON o.store_id = d.store_id
GROUP BY d.cluster;
-- (c) SLA compliance by hour band
SELECT h.band, ROUND(SUM(o.within_sla) * 100.0 / COUNT(o.delivery_minutes), 2) as compliance_pct
FROM orders AS o
JOIN hour_bands AS h
ON STRFTIME('%H', o.order_ts) = h.hour_text
GROUP BY h.band;
-- (d) SLA compliance by category
SELECT category,
       ROUND(SUM(within_sla) * 100.0 / COUNT(delivery_minutes), 2) AS compliance_pct
FROM orders
GROUP BY category
HAVING COUNT(delivery_minutes) > 1000;
-- (e) Orders handled per store using LEFT JOIN
SELECT d.store_id, d.store_name,
       COUNT(o.order_id) AS orders_handled
FROM dark_stores AS d
LEFT JOIN orders AS o
ON d.store_id = o.store_id
GROUP BY d.store_id, d.store_name
ORDER BY orders_handled ASC;
