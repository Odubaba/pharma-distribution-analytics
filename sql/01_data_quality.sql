SELECT freight_status, COUNT(*) AS lines, ROUND(100.0*COUNT(*)/(SELECT COUNT(*) FROM fact_line),1) AS pct_lines,
       ROUND(SUM(value_usd)) AS value_usd
FROM fact_line GROUP BY freight_status ORDER BY lines DESC;
