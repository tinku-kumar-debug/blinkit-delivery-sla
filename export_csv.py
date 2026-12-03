import sqlite3
import csv
from pathlib import Path


def export_csv(filename, query):
    conn = sqlite3.connect("blinkit_sla.db")
    cursor = conn.execute(query)

    headers = [column[0] for column in cursor.description]
    rows = cursor.fetchall()

    with open(filename, "w", newline="", encoding="utf-8") as file:
        writer = csv.writer(file)
        writer.writerow(headers)
        writer.writerows(rows)

    conn.close()
    print(f"{filename}: {len(rows)} rows exported")

segments_sql = Path("03_segments.sql").read_text(
    encoding="utf-8-sig"
).strip().rstrip(";")

cluster_query = f"""
SELECT city, cluster, band, cell_label,
       delivered_orders, within_sla_orders,
       compliance_pct, avg_minutes, rank_overall
FROM (
    {segments_sql}
)
ORDER BY rank_overall;
"""

export_csv("cluster_band_cells.csv", cluster_query)

# Export daily SLA compliance
trend_sql = Path("04_trend.sql").read_text(
    encoding="utf-8-sig"
)

daily_query = trend_sql.split(";")[0]

export_csv("daily_compliance.csv", daily_query)

# Export category-wise SLA compliance
category_query = """
SELECT category,
       COUNT(delivery_minutes) AS delivered_orders,
       ROUND(SUM(within_sla) * 100.0 / COUNT(delivery_minutes), 2) AS compliance_pct
FROM orders
GROUP BY category
ORDER BY compliance_pct ASC;
"""

export_csv("category_compliance.csv", category_query)

# Export KPI summary
kpi_query = """
SELECT
    ROUND(SUM(within_sla) * 100.0 /
          COUNT(delivery_minutes), 2) AS overall_compliance_pct,

    (SELECT ROUND(SUM(within_sla) * 100.0 /
                  COUNT(delivery_minutes), 2)
     FROM orders
     WHERE order_date BETWEEN '2026-10-05' AND '2026-10-11'
    ) AS first_7_days_pct,

    (SELECT ROUND(SUM(within_sla) * 100.0 /
                  COUNT(delivery_minutes), 2)
     FROM orders
     WHERE order_date BETWEEN '2026-10-26' AND '2026-11-01'
    ) AS last_7_days_pct

FROM orders;
"""

export_csv("kpi_summary.csv", kpi_query)

# Export focus-cell delivery minutes
focus_query = f"""
WITH ranked_cells AS (
    {segments_sql}
),
focus_cells AS (
    SELECT city, cluster, band
    FROM ranked_cells
    WHERE rank_in_city = 1
       OR rank_overall = (
           SELECT MAX(rank_overall)
           FROM ranked_cells
       )
)
SELECT o.order_id, d.city, d.cluster,
       h.band, o.delivery_minutes
FROM orders AS o
JOIN dark_stores AS d
ON o.store_id = d.store_id
JOIN hour_bands AS h
ON STRFTIME('%H', o.order_ts) = h.hour_text
JOIN focus_cells AS f
ON d.city = f.city
AND d.cluster = f.cluster
AND h.band = f.band
WHERE o.status = 'Delivered'
ORDER BY d.cluster, h.band, o.order_id;
"""

export_csv("focus_delivery_minutes.csv", focus_query)