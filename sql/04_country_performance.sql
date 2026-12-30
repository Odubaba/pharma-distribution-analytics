SELECT country, COUNT(*) AS lines, SUM(1-on_time) AS late_lines, ROUND(100.0*AVG(on_time),1) AS on_time_pct,
       ROUND(SUM(value_usd)) AS value_usd
FROM fact_line GROUP BY country HAVING COUNT(*)>=100 ORDER BY late_lines DESC;
