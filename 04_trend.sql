-- Task 5(a) - Daily SLA compliance trend
SELECT order_date,
       COUNT(delivery_minutes) AS delivered_orders,
       ROUND(SUM(within_sla) * 100.0 / COUNT(delivery_minutes), 2) AS compliance_pct
FROM orders
GROUP BY order_date
ORDER BY order_date ASC;
-- Task 5(b) - First 7 days compliance
SELECT ROUND(SUM(within_sla) * 100.0 / COUNT(delivery_minutes), 2) AS first_7_days_pct
FROM orders
WHERE order_date BETWEEN '2026-10-05' AND '2026-10-11';

-- Task 5(b) - Last 7 days compliance
SELECT ROUND(SUM(within_sla) * 100.0 / COUNT(delivery_minutes), 2) AS last_7_days_pct
FROM orders
WHERE order_date BETWEEN '2026-10-26' AND '2026-11-01';
