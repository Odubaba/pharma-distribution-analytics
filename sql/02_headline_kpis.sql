SELECT COUNT(*) AS lines, ROUND(SUM(value_usd)) AS value_usd, ROUND(100.0*AVG(on_time),2) AS on_time_pct,
       SUM(1-on_time) AS late_lines,
       (SELECT ROUND(100.0*SUM(freight_usd)/SUM(value_usd),2) FROM fact_freight WHERE costable=1) AS freight_pct_value,
       (SELECT ROUND(100.0*SUM(CASE WHEN costable=1 THEN value_usd ELSE 0 END)/SUM(value_usd),1) FROM fact_freight) AS freight_coverage_pct,
       MIN(delivered_date) AS first_delivery, MAX(delivered_date) AS last_delivery
FROM fact_line;
