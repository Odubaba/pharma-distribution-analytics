-- Like-for-like: countries with at least 10 costable shipments by BOTH modes
WITH m AS (SELECT country, mode, COUNT(*) n, SUM(freight_usd) f, SUM(value_usd) v
           FROM fact_freight WHERE costable=1 AND mode IN ('Air','Ocean') GROUP BY country, mode)
SELECT a.country, a.n AS air_shipments, o.n AS ocean_shipments,
       ROUND(100.0*a.f/a.v,1) AS air_freight_pct, ROUND(100.0*o.f/o.v,1) AS ocean_freight_pct
FROM m a JOIN m o ON a.country=o.country AND a.mode='Air' AND o.mode='Ocean'
WHERE a.n>=10 AND o.n>=10 ORDER BY a.f DESC;
