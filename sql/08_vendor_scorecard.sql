SELECT vendor, COUNT(*) AS lines, ROUND(100.0*AVG(on_time),1) AS on_time_pct, ROUND(SUM(value_usd)) AS value_usd
FROM fact_line WHERE route='Direct Drop' GROUP BY vendor HAVING COUNT(*)>=100 ORDER BY on_time_pct;
