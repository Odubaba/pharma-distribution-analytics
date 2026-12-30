SELECT ROUND(100.0*AVG(days_late=0),1) AS exactly_on_date_pct, ROUND(100.0*AVG(days_late<0),1) AS early_pct,
       ROUND(100.0*AVG(days_late>0),1) AS late_pct, ROUND(100.0*AVG(days_late>7),1) AS over_7_days_late_pct
FROM fact_line;
