SELECT mode, COUNT(*) AS shipments, ROUND(SUM(value_usd)) AS value_usd, ROUND(SUM(freight_usd)) AS freight_usd,
       ROUND(100.0*SUM(freight_usd)/SUM(value_usd),1) AS freight_pct_value
FROM fact_freight WHERE costable=1 GROUP BY mode ORDER BY freight_usd DESC;
