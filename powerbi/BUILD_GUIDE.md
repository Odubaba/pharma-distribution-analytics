# Build the Power BI report (Power BI Desktop, Windows)

## 1. Load
Get data > Text/CSV: load `fact_line`, `fact_freight`, `dim_country` from `powerbi/data`.
In Power Query check: date columns are Date, money and days are Decimal or Whole number (use English (United States) locale).

## 2. Model
Add the date table and measures from `measures.dax`. Create one-to-many, single-direction relationships:
- dim_country[country] to fact_line[country] and to fact_freight[country]
- dim_date[Date] to fact_line[scheduled_date]
- dim_date[Date] to fact_freight[delivered_date]

Do not relate the two fact tables. Use dim_country and dim_date for slicers.

## 3. Pages
| Page | Visuals | Question |
|---|---|---|
| Service | Cards: Lines, On-Time %, Late Lines. Line: On-Time % by Year. Bar: Late Lines by country. Table: vendor, Lines, On-Time % | Where are deliveries late? |
| Freight cost | Cards: Freight % of Value, Freight Coverage %. Bar: Freight % by fact_freight[mode]. Matrix: country by mode | Where is freight expensive? |
| Country drill-down | Country slicer, KPI cards, median lead days by mode, late lines by item | What should one country team act on? |

Vendor, item and mode slicers from fact_line do not filter fact_freight, so keep them off the freight page.

## 4. Check before publishing (no filters)
| Measure | Must equal |
|---|---|
| Lines | 10,324 |
| Shipment Value | about $1,627.6M |
| On-Time % | 88.51% |
| Freight % of Value | 4.53% |
| Freight Coverage % | 93.3% |

If a value differs, check data types and relationships. Save as `.pbix` and add page screenshots to the README.
