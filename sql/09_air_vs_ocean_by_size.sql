-- Same country AND similar shipment value
WITH b AS (SELECT country, mode, freight_usd, value_usd,
             CASE WHEN value_usd<25000 THEN '1: under 25k' WHEN value_usd<100000 THEN '2: 25k-100k'
                  WHEN value_usd<500000 THEN '3: 100k-500k' ELSE '4: 500k+' END AS size_band
           FROM fact_freight WHERE costable=1 AND mode IN ('Air','Ocean') AND country IN ('Haiti','Rwanda'))
SELECT country, size_band, mode, COUNT(*) AS shipments, ROUND(SUM(value_usd)) AS value_usd,
       ROUND(100.0*SUM(freight_usd)/SUM(value_usd),1) AS freight_pct
FROM b GROUP BY country, size_band, mode ORDER BY country, size_band, mode;
