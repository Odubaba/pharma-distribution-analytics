# \# Pharmaceutical Distribution Analytics

# 

# \*\*A supply-chain performance analysis using Python, SQL and Power BI\*\*

# 

# This project examines historical pharmaceutical distribution data to understand delivery reliability, freight costs and differences in country and transport-mode performance. It starts with operational questions, investigates them with data, and translates findings into actions that supply-chain teams could assess.

# 

# > \*\*Scope:\*\* The dataset covers PEPFAR/SCMS deliveries of HIV medicines, test kits and some malaria products from May 2006 to September 2015. It represents a historical public-health programme, not a current commercial pharmaceutical distributor.

# 

# \## Business Questions

# 

# \- How reliably were order lines delivered by their scheduled dates?

# \- Which years and destination countries show weaker delivery performance?

# \- How do recorded freight costs compare across transport modes and destinations?

# \- What operational questions should management investigate before changing shipping practices?

# 

# \## Project Outputs

# 

# \- \[Management Report](REPORT.md) — findings, caveats and recommended actions.

# \- \[Power BI Dashboard (PDF)](powerbi/dashboard.pdf) — report pages for service performance, freight cost and country analysis.

# \- \[Editable Power BI Report](powerbi/pharma-distribution.pbix) — Power BI Desktop file.

# \- \[Power BI Build Guide](powerbi/BUILD\_GUIDE.md) — data loading, model relationships and report design.

# \- \[DAX Measures](powerbi/measures.dax) — date table and core measures.

# \- SQL analyses — ten scripts in `sql/`, covering data quality, KPIs, yearly and country performance, freight modes, lead time and vendor scorecards.

# 

# \## Headline Findings

# 

# | Measure | Finding |

# |---|---:|

# | Order lines | 10,324 |

# | Shipment value | Approximately $1.63 billion |

# | On-time delivery | 88.5% |

# | Late order lines | 1,186 in the management report |

# | Freight as a share of value | 4.5% for costable shipments |

# | Freight-value coverage | 93.3% |

# 

# On-time performance was weakest in 2011 (76.5%) and 2013 (82.1%). Nigeria had the highest count of late lines (142), while Congo, DRC had the lowest on-time rate among larger destinations (75.1%).

# 

# Air freight had a higher freight-to-value ratio than ocean or truck in the overall comparison. However, routes and shipment characteristics differ, so these comparisons are descriptive rather than proof that one mode is inherently more efficient.

# 

# In Haiti, air shipments remained more expensive than ocean shipments in the comparable value bands examined. The estimated $1.7 million difference is a theoretical ceiling, not a forecast saving. Urgency, product stability, shelf life, inventory holding and available ocean capacity would need to be assessed first.

# 

# See \[REPORT.md](REPORT.md) for the full interpretation.

# 

# \## Recommended Management Investigations

# 

# 1\. Review large Haiti air orders to identify which were urgent and which might have been planned for ocean transport without increasing stock-out risk.

# 2\. Preserve both the first promised delivery date and any revised dates.

# 3\. Record freight once per shipment against a reliable shipment key.

# 4\. Investigate the causes of late deliveries in Congo, DRC and Mozambique before selecting corrective actions.

# 

# These are investigation priorities, not claims of proven savings or causal effects.

# 

# \## Tools and Methods

# 

# \- \*\*Python:\*\* data ingestion, validation, cleaning, transformation, shipment-group inference, SQLite database creation and output exports.

# \- \*\*SQL:\*\* data-quality checks, KPI calculations, time trends, country and mode comparisons, lead-time analysis and vendor scorecards.

# \- \*\*Power BI:\*\* data modelling, DAX measures and report pages for service and freight analysis.

# \- \*\*Analytical practice:\*\* KPI definition, data-quality checks, source provenance, limitations and management recommendations.

# 

# \## Reproducing the Analysis

# 

# ```bash

# pip install -r requirements.txt

# python src/build.py

# ```

# 

# On Windows, you can use:

# 

# ```powershell

# py -m pip install -r requirements.txt

# py src/build.py

# ```

# 

# The build script downloads the pinned source file, verifies its SHA-256 hash, processes the data, creates the SQLite database, executes the SQL scripts and exports tables for Power BI.

# 

# \## Data Provenance and Limitations

# 

# The source is USAID Supply Chain Management System delivery-history data. The official data.usaid.gov download did not respond when this project was built, so the pipeline uses a public GitHub copy pinned by commit and SHA-256 in `src/build.py`. A second public upload was byte-identical; this supports file consistency, not independent verification of the underlying source.

# 

# Important limitations:

# 

# \- The records are historical (May 2006–September 2015) and do not represent current pharmaceutical distribution.

# \- Shipment groups are reconstructed from “See ... (ID#)” references. This is an inference, not a source-provided shipment key.

# \- Freight information is incomplete. Freight ratios are calculated only for shipment groups classified as costable; coverage is approximately 93.3% of shipment value.

# \- Air, ocean and truck shipments may serve different routes, products and urgency requirements. Mode comparisons do not establish causation.

# \- The dataset does not contain stock levels, demand, stock-outs, order fill rate or internal handling costs.

# \- Values are nominal dollars and are not adjusted for inflation.

# 

# \## Quality Note

# 

# The management report records \*\*1,186 late lines\*\*, while the country drill-down product table in the current Power BI PDF totals \*\*1,194\*\*. This discrepancy has not yet been reconciled. Treat the report's headline late-line figure as provisional and do not use the conflicting totals interchangeably. The dashboard's filter context and aggregation should be checked before this KPI is presented as final.

# 

# \## Repository Structure

# 

# ```text

# .

# ├── README.md

# ├── REPORT.md

# ├── requirements.txt

# ├── src/

# │   └── build.py

# ├── sql/

# │   ├── 01\_data\_quality.sql

# │   ├── 02\_headline\_kpis.sql

# │   ├── 03\_on\_time\_by\_year.sql

# │   ├── 04\_country\_performance.sql

# │   ├── 05\_freight\_by\_mode.sql

# │   ├── 06\_lead\_time.sql

# │   ├── 07\_air\_vs\_ocean\_same\_country.sql

# │   ├── 08\_vendor\_scorecard.sql

# │   ├── 09\_air\_vs\_ocean\_by\_size.sql

# │   └── 10\_date\_behaviour.sql

# └── powerbi/

# &#x20;   ├── BUILD\_GUIDE.md

# &#x20;   ├── dashboard.pdf

# &#x20;   ├── pharma-distribution.pbix

# &#x20;   ├── measures.dax

# &#x20;   └── data/

# &#x20;       ├── dim\_country.csv

# &#x20;       ├── fact\_freight.csv

# &#x20;       └── fact\_line.csv

# ```

# 

# \*Portfolio project. Findings and recommendations are based on the historical dataset and the limitations described above.\*# Pharmaceutical Distribution Analytics

# 

# \*\*A supply-chain performance analysis using Python, SQL and Power BI\*\*

# 

# This project examines historical pharmaceutical distribution data to understand delivery reliability, freight costs and differences in country and transport-mode performance. It starts with operational questions, investigates them with data, and translates findings into actions that supply-chain teams could assess.

# 

# > \*\*Scope:\*\* The dataset covers PEPFAR/SCMS deliveries of HIV medicines, test kits and some malaria products from May 2006 to September 2015. It represents a historical public-health programme, not a current commercial pharmaceutical distributor.

# 

# \## Business Questions

# 

# \- How reliably were order lines delivered by their scheduled dates?

# \- Which years and destination countries show weaker delivery performance?

# \- How do recorded freight costs compare across transport modes and destinations?

# \- What operational questions should management investigate before changing shipping practices?

# 

# \## Project Outputs

# 

# \- \[Management Report](REPORT.md) — findings, caveats and recommended actions.

# \- \[Power BI Dashboard (PDF)](powerbi/dashboard.pdf) — report pages for service performance, freight cost and country analysis.

# \- \[Editable Power BI Report](powerbi/pharma-distribution.pbix) — Power BI Desktop file.

# \- \[Power BI Build Guide](powerbi/BUILD\_GUIDE.md) — data loading, model relationships and report design.

# \- \[DAX Measures](powerbi/measures.dax) — date table and core measures.

# \- SQL analyses — ten scripts in `sql/`, covering data quality, KPIs, yearly and country performance, freight modes, lead time and vendor scorecards.

# 

# \## Headline Findings

# 

# | Measure | Finding |

# |---|---:|

# | Order lines | 10,324 |

# | Shipment value | Approximately $1.63 billion |

# | On-time delivery | 88.5% |

# | Late order lines | 1,186 in the management report |

# | Freight as a share of value | 4.5% for costable shipments |

# | Freight-value coverage | 93.3% |

# 

# On-time performance was weakest in 2011 (76.5%) and 2013 (82.1%). Nigeria had the highest count of late lines (142), while Congo, DRC had the lowest on-time rate among larger destinations (75.1%).

# 

# Air freight had a higher freight-to-value ratio than ocean or truck in the overall comparison. However, routes and shipment characteristics differ, so these comparisons are descriptive rather than proof that one mode is inherently more efficient.

# 

# In Haiti, air shipments remained more expensive than ocean shipments in the comparable value bands examined. The estimated $1.7 million difference is a theoretical ceiling, not a forecast saving. Urgency, product stability, shelf life, inventory holding and available ocean capacity would need to be assessed first.

# 

# See \[REPORT.md](REPORT.md) for the full interpretation.

# 

# \## Recommended Management Investigations

# 

# 1\. Review large Haiti air orders to identify which were urgent and which might have been planned for ocean transport without increasing stock-out risk.

# 2\. Preserve both the first promised delivery date and any revised dates.

# 3\. Record freight once per shipment against a reliable shipment key.

# 4\. Investigate the causes of late deliveries in Congo, DRC and Mozambique before selecting corrective actions.

# 

# These are investigation priorities, not claims of proven savings or causal effects.

# 

# \## Tools and Methods

# 

# \- \*\*Python:\*\* data ingestion, validation, cleaning, transformation, shipment-group inference, SQLite database creation and output exports.

# \- \*\*SQL:\*\* data-quality checks, KPI calculations, time trends, country and mode comparisons, lead-time analysis and vendor scorecards.

# \- \*\*Power BI:\*\* data modelling, DAX measures and report pages for service and freight analysis.

# \- \*\*Analytical practice:\*\* KPI definition, data-quality checks, source provenance, limitations and management recommendations.

# 

# \## Reproducing the Analysis

# 

# ```bash

# pip install -r requirements.txt

# python src/build.py

# ```

# 

# On Windows, you can use:

# 

# ```powershell

# py -m pip install -r requirements.txt

# py src/build.py

# ```

# 

# The build script downloads the pinned source file, verifies its SHA-256 hash, processes the data, creates the SQLite database, executes the SQL scripts and exports tables for Power BI.

# 

# \## Data Provenance and Limitations

# 

# The source is USAID Supply Chain Management System delivery-history data. The official data.usaid.gov download did not respond when this project was built, so the pipeline uses a public GitHub copy pinned by commit and SHA-256 in `src/build.py`. A second public upload was byte-identical; this supports file consistency, not independent verification of the underlying source.

# 

# Important limitations:

# 

# \- The records are historical (May 2006–September 2015) and do not represent current pharmaceutical distribution.

# \- Shipment groups are reconstructed from “See ... (ID#)” references. This is an inference, not a source-provided shipment key.

# \- Freight information is incomplete. Freight ratios are calculated only for shipment groups classified as costable; coverage is approximately 93.3% of shipment value.

# \- Air, ocean and truck shipments may serve different routes, products and urgency requirements. Mode comparisons do not establish causation.

# \- The dataset does not contain stock levels, demand, stock-outs, order fill rate or internal handling costs.

# \- Values are nominal dollars and are not adjusted for inflation.

# 

# \## Quality Note

# 

# The management report records \*\*1,186 late lines\*\*, while the country drill-down product table in the current Power BI PDF totals \*\*1,194\*\*. This discrepancy has not yet been reconciled. Treat the report's headline late-line figure as provisional and do not use the conflicting totals interchangeably. The dashboard's filter context and aggregation should be checked before this KPI is presented as final.

# 

# \## Repository Structure

# 

# ```text

# .

# ├── README.md

# ├── REPORT.md

# ├── requirements.txt

# ├── src/

# │   └── build.py

# ├── sql/

# │   ├── 01\_data\_quality.sql

# │   ├── 02\_headline\_kpis.sql

# │   ├── 03\_on\_time\_by\_year.sql

# │   ├── 04\_country\_performance.sql

# │   ├── 05\_freight\_by\_mode.sql

# │   ├── 06\_lead\_time.sql

# │   ├── 07\_air\_vs\_ocean\_same\_country.sql

# │   ├── 08\_vendor\_scorecard.sql

# │   ├── 09\_air\_vs\_ocean\_by\_size.sql

# │   └── 10\_date\_behaviour.sql

# └── powerbi/

# &#x20;   ├── BUILD\_GUIDE.md

# &#x20;   ├── dashboard.pdf

# &#x20;   ├── pharma-distribution.pbix

# &#x20;   ├── measures.dax

# &#x20;   └── data/

# &#x20;       ├── dim\_country.csv

# &#x20;       ├── fact\_freight.csv

# &#x20;       └── fact\_line.csv

# ```

# 

# \*Portfolio project. Findings and recommendations are based on the historical dataset and the limitations described above.\*# Pharmaceutical Distribution Analytics

# 

# \*\*A supply-chain performance analysis using Python, SQL and Power BI\*\*

# 

# This project examines historical pharmaceutical distribution data to understand delivery reliability, freight costs and differences in country and transport-mode performance. It starts with operational questions, investigates them with data, and translates findings into actions that supply-chain teams could assess.

# 

# > \*\*Scope:\*\* The dataset covers PEPFAR/SCMS deliveries of HIV medicines, test kits and some malaria products from May 2006 to September 2015. It represents a historical public-health programme, not a current commercial pharmaceutical distributor.

# 

# \## Business Questions

# 

# \- How reliably were order lines delivered by their scheduled dates?

# \- Which years and destination countries show weaker delivery performance?

# \- How do recorded freight costs compare across transport modes and destinations?

# \- What operational questions should management investigate before changing shipping practices?

# 

# \## Project Outputs

# 

# \- \[Management Report](REPORT.md) — findings, caveats and recommended actions.

# \- \[Power BI Dashboard (PDF)](powerbi/dashboard.pdf) — report pages for service performance, freight cost and country analysis.

# \- \[Editable Power BI Report](powerbi/pharma-distribution.pbix) — Power BI Desktop file.

# \- \[Power BI Build Guide](powerbi/BUILD\_GUIDE.md) — data loading, model relationships and report design.

# \- \[DAX Measures](powerbi/measures.dax) — date table and core measures.

# \- SQL analyses — ten scripts in `sql/`, covering data quality, KPIs, yearly and country performance, freight modes, lead time and vendor scorecards.

# 

# \## Headline Findings

# 

# | Measure | Finding |

# |---|---:|

# | Order lines | 10,324 |

# | Shipment value | Approximately $1.63 billion |

# | On-time delivery | 88.5% |

# | Late order lines | 1,186 in the management report |

# | Freight as a share of value | 4.5% for costable shipments |

# | Freight-value coverage | 93.3% |

# 

# On-time performance was weakest in 2011 (76.5%) and 2013 (82.1%). Nigeria had the highest count of late lines (142), while Congo, DRC had the lowest on-time rate among larger destinations (75.1%).

# 

# Air freight had a higher freight-to-value ratio than ocean or truck in the overall comparison. However, routes and shipment characteristics differ, so these comparisons are descriptive rather than proof that one mode is inherently more efficient.

# 

# In Haiti, air shipments remained more expensive than ocean shipments in the comparable value bands examined. The estimated $1.7 million difference is a theoretical ceiling, not a forecast saving. Urgency, product stability, shelf life, inventory holding and available ocean capacity would need to be assessed first.

# 

# See \[REPORT.md](REPORT.md) for the full interpretation.

# 

# \## Recommended Management Investigations

# 

# 1\. Review large Haiti air orders to identify which were urgent and which might have been planned for ocean transport without increasing stock-out risk.

# 2\. Preserve both the first promised delivery date and any revised dates.

# 3\. Record freight once per shipment against a reliable shipment key.

# 4\. Investigate the causes of late deliveries in Congo, DRC and Mozambique before selecting corrective actions.

# 

# These are investigation priorities, not claims of proven savings or causal effects.

# 

# \## Tools and Methods

# 

# \- \*\*Python:\*\* data ingestion, validation, cleaning, transformation, shipment-group inference, SQLite database creation and output exports.

# \- \*\*SQL:\*\* data-quality checks, KPI calculations, time trends, country and mode comparisons, lead-time analysis and vendor scorecards.

# \- \*\*Power BI:\*\* data modelling, DAX measures and report pages for service and freight analysis.

# \- \*\*Analytical practice:\*\* KPI definition, data-quality checks, source provenance, limitations and management recommendations.

# 

# \## Reproducing the Analysis

# 

# ```bash

# pip install -r requirements.txt

# python src/build.py

# ```

# 

# On Windows, you can use:

# 

# ```powershell

# py -m pip install -r requirements.txt

# py src/build.py

# ```

# 

# The build script downloads the pinned source file, verifies its SHA-256 hash, processes the data, creates the SQLite database, executes the SQL scripts and exports tables for Power BI.

# 

# \## Data Provenance and Limitations

# 

# The source is USAID Supply Chain Management System delivery-history data. The official data.usaid.gov download did not respond when this project was built, so the pipeline uses a public GitHub copy pinned by commit and SHA-256 in `src/build.py`. A second public upload was byte-identical; this supports file consistency, not independent verification of the underlying source.

# 

# Important limitations:

# 

# \- The records are historical (May 2006–September 2015) and do not represent current pharmaceutical distribution.

# \- Shipment groups are reconstructed from “See ... (ID#)” references. This is an inference, not a source-provided shipment key.

# \- Freight information is incomplete. Freight ratios are calculated only for shipment groups classified as costable; coverage is approximately 93.3% of shipment value.

# \- Air, ocean and truck shipments may serve different routes, products and urgency requirements. Mode comparisons do not establish causation.

# \- The dataset does not contain stock levels, demand, stock-outs, order fill rate or internal handling costs.

# \- Values are nominal dollars and are not adjusted for inflation.

# 

# \## Quality Note

# 

# The management report records \*\*1,186 late lines\*\*, while the country drill-down product table in the current Power BI PDF totals \*\*1,194\*\*. This discrepancy has not yet been reconciled. Treat the report's headline late-line figure as provisional and do not use the conflicting totals interchangeably. The dashboard's filter context and aggregation should be checked before this KPI is presented as final.

# 

# \## Repository Structure

# 

# ```text

# .

# ├── README.md

# ├── REPORT.md

# ├── requirements.txt

# ├── src/

# │   └── build.py

# ├── sql/

# │   ├── 01\_data\_quality.sql

# │   ├── 02\_headline\_kpis.sql

# │   ├── 03\_on\_time\_by\_year.sql

# │   ├── 04\_country\_performance.sql

# │   ├── 05\_freight\_by\_mode.sql

# │   ├── 06\_lead\_time.sql

# │   ├── 07\_air\_vs\_ocean\_same\_country.sql

# │   ├── 08\_vendor\_scorecard.sql

# │   ├── 09\_air\_vs\_ocean\_by\_size.sql

# │   └── 10\_date\_behaviour.sql

# └── powerbi/

# &#x20;   ├── BUILD\_GUIDE.md

# &#x20;   ├── dashboard.pdf

# &#x20;   ├── pharma-distribution.pbix

# &#x20;   ├── measures.dax

# &#x20;   └── data/

# &#x20;       ├── dim\_country.csv

# &#x20;       ├── fact\_freight.csv

# &#x20;       └── fact\_line.csv

# ```

# 

# \*Portfolio project. Findings and recommendations are based on the historical dataset and the limitations described above.\*

