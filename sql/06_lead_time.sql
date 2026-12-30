-- Median PO-to-delivery days, using a window function
WITH x AS (SELECT mode, lead_days, ROW_NUMBER() OVER (PARTITION BY mode ORDER BY lead_days) AS rn,
                  COUNT(*) OVER (PARTITION BY mode) AS n
           FROM fact_line WHERE lead_days IS NOT NULL)
SELECT mode, n AS lines, AVG(lead_days) AS median_lead_days FROM x
WHERE rn IN ((n+1)/2, (n+2)/2) GROUP BY mode, n ORDER BY median_lead_days;
