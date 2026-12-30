SELECT substr(scheduled_date,1,4) AS year, COUNT(*) AS lines, ROUND(100.0*AVG(on_time),1) AS on_time_pct
FROM fact_line GROUP BY year ORDER BY year;
