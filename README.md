# Pharmaceutical Distribution Analytics

Where are shipments late, where is freight costly, and what should be investigated first?

- [Management report](REPORT.md)
- [Dashboard (PDF)](powerbi/dashboard.pdf)
- [Power BI file](powerbi/pharma-distribution.pbix)

*Built with AI assistance.*

## Key findings
| Measure | Result |
|---|---|
| Order lines | 10,324 |
| Delivered on or before schedule | 88.5% |
| Freight as % of value (93.3% coverage) | 4.5% |

Haiti's air freight was far costlier than ocean, even for similar shipment values. This is a lead to investigate, not a proven saving.

## Data and limits
10,324 real PEPFAR/SCMS order lines (2006 to 2015), from a public copy of USAID data, verified by file hash. No stock or demand data. Freight groups are inferred from text references.

## Tools
Python, SQL (SQLite) and Power BI.

## Run
    pip install -r requirements.txt
    python src/build.py
