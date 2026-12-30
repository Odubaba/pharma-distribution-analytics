# Pharmaceutical distribution analytics (SQL, Python, Power BI)

**Question:** Where are shipments late, where is freight costly, and what should be investigated first?

**[Management report](REPORT.md)** | **[Power BI build guide](powerbi/BUILD_GUIDE.md)**

*Built with AI assistance.*

## Run
    pip install pandas==3.0.6 numpy==2.5.4
    python src/build.py

## Source
USAID Supply Chain Management System delivery history. The official data.usaid.gov download did not respond when this was built, so a public GitHub copy is used, pinned by commit and SHA-256 in `src/build.py`. A second public upload was byte-identical; that shows consistency, not independent verification.

## KPI definitions
- **On time:** delivered date on or before scheduled date, by order line.
- **Lead days:** purchase order to delivery; only lines with a captured PO date.
- **Freight %:** freight divided by commodity value, for shipment groups where every line's freight is recorded or points to the recorded line.
- **Shipment group:** reconstructed from "See ... (ID#)" references. It is our inference, not a source key.

## Status
SQL and Python run end to end. The Power BI model and measures are provided as a build guide and have not yet been tested in Power BI Desktop.
