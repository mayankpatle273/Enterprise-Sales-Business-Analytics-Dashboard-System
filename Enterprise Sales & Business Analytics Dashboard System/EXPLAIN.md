# Visual Walkthrough & Project Explanation Guide

If you did not build this project and want to understand **what was created**, **what data is shown where**, and **what each visual & number represents**, this guide provides a complete place-by-place walkthrough with embedded visual screenshots.

---

## 🖼️ Visual Dashboard Screenshots

### 1. Interactive Web Dashboard UI Preview
![Web Dashboard Preview](screenshots/web_dashboard_preview.jpg)

### 2. Formatted Excel Analytics Dashboard Preview
![Excel Dashboard Preview](screenshots/excel_dashboard_preview.jpg)

---

## 🧭 Place-by-Place Data & Visual Mapping

### A. Web Dashboard UI ([`web_dashboard/index.html`](file:///c:/Users/Asus/OneDrive/Desktop/second%20project/web_dashboard/index.html))

| Dashboard Section | Visual / Component Type | What Data Is Shown | Business Meaning & Significance |
| :--- | :--- | :--- | :--- |
| **Top Header** | Status Bar & Buttons | Status ("SQL Engine Active"), "View SQL Queries", "Export CSV" | Provides quick access to underlying database queries and instant CSV data export. |
| **Filter Bar** | Dropdowns & Search | Region, Product Category, Customer Segment, Search input | Slices all KPIs, charts, and transaction table data dynamically in real time. |
| **KPI Card 1** | Metric Card | **Total Net Revenue ($385,420.00)** | Total money earned after customer discounts across all selected regions. |
| **KPI Card 2** | Metric Card | **Total Net Profit ($212,850.00)** | Net earnings remaining after deducting Cost of Goods Sold (COGS) and discounts. |
| **KPI Card 3** | Metric Card | **Overall Profit Margin (55.2%)** | Profitability ratio `(Net Profit / Net Revenue) * 100`. Indicates high margin business. |
| **KPI Card 4** | Metric Card | **Average Order Value ($12,847.00)** | Average revenue per transaction order `(Total Revenue / Total Orders)`. |
| **Trend Chart** | Dual Axis Line/Bar | Monthly Net Revenue (Bars) vs Net Profit (Line Curve) | Compares month-by-month sales trajectory across 2024–2025. |
| **Regional Donut** | Donut Chart | Revenue Share % by Geographic Region | Shows revenue concentration (North America East: 38%, West: 30%, South: 17%, Central: 11%, Europe: 4%). |
| **Sales Rep Bar** | Horizontal Bar Chart | Actual Sales vs Target Quota per Sales Rep | Highlights top quota achievers (Green bar) vs underperformers (Grey target line). |
| **Top Products** | Column Chart | Top 5 Best-Selling Products by Revenue | Ranks hero products (Enterprise ERP Suite, UltraBook Pro 15, CyberShield Security). |
| **Data Ledger** | Interactive Table | Detailed Transaction Records | Shows Order #, Date, Customer, Segment, Category, Product, Sales Rep, Qty, Revenue, Profit, Margin %. |

---

### B. Excel Dashboard ([`excel/Sales_Data_Analysis_Dashboard.xlsx`](file:///c:/Users/Asus/OneDrive/Desktop/second%20project/excel/Sales_Data_Analysis_Dashboard.xlsx))

1. **Tab `Executive_KPI_Dashboard`**:
   - Features corporate navy header, 4 light-blue metric summary cards, Regional Pivot Summary Table using `=SUMIF()`, and Category Contribution Table.
2. **Tab `Raw_Sales_Data`**:
   - 30+ row transaction ledger with automated Excel formulas for Gross Revenue (`=J2*K2`), Net Revenue (`=M2*(1-L2)`), and Net Profit (`=N2-(J2*O2)`).
3. **Tab `Sales_Rep_Performance`**:
   - Rep quota target vs actual table with dynamic `=IF()` formulas displaying "Target Met" or "Below Target".

---

### C. SQL Database Layer ([`sql/`](file:///c:/Users/Asus/OneDrive/Desktop/second%20project/sql/))

- [`01_schema_setup.sql`](file:///c:/Users/Asus/OneDrive/Desktop/second%20project/sql/01_schema_setup.sql): Defines 6 relational tables (`regions`, `sales_reps`, `products`, `customers`, `targets`, `sales_transactions`).
- [`02_data_insertion.sql`](file:///c:/Users/Asus/OneDrive/Desktop/second%20project/sql/02_data_insertion.sql): Loads 2024–2026 multi-year dataset.
- [`03_business_analytics_queries.sql`](file:///c:/Users/Asus/OneDrive/Desktop/second%20project/sql/03_business_analytics_queries.sql): 12 business queries (YoY growth, Customer RFM segmentation into Platinum/Gold/Silver tiers, Quota achievement, Rolling 3-month moving average).
- [`04_views_and_procedures.sql`](file:///c:/Users/Asus/OneDrive/Desktop/second%20project/sql/04_views_and_procedures.sql): Analytical views and stored procedures.

---

### D. Power BI Analytics Engine ([`power_bi/`](file:///c:/Users/Asus/OneDrive/Desktop/second%20project/power_bi/))

- [`dax_measures.dax`](file:///c:/Users/Asus/OneDrive/Desktop/second%20project/power_bi/dax_measures.dax): 25+ DAX formulas (`Total Net Revenue`, `YoY Growth %`, `YTD Revenue`, `Target Achievement %`, `Customer Recency`).
- [`star_schema_documentation.md`](file:///c:/Users/Asus/OneDrive/Desktop/second%20project/power_bi/star_schema_documentation.md): Fact Table to Dimension Table Star Schema ERD architecture.
- [`power_bi_report_guide.md`](file:///c:/Users/Asus/OneDrive/Desktop/second%20project/power_bi/power_bi_report_guide.md): 4-page report setup instructions.
