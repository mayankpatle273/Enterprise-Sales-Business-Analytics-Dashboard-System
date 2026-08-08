===============================================================================
     SALES & BUSINESS DATA ANALYSIS DASHBOARD PROJECT (SQL + EXCEL + POWER BI)
===============================================================================

Welcome to the Sales & Business Data Analysis Dashboard Project!
Ye project ek complete end-to-end Enterprise Data Analytics and Business Intelligence solution hai. Is project me database design, advanced SQL queries, dynamic formatted Excel dashboards, production Power BI DAX measures/modeling, aur ek interactive Web Dashboard UI ka complete integration kiya gaya hai.

-------------------------------------------------------------------------------
1. PROJECT STRUCTURE & DIRECTORY OVERVIEW
-------------------------------------------------------------------------------
aap ke project folder me niche diye gaye saare components bundled hain:

Sales_Business_Data_Analysis_Dashboard/
│
├── sql/                                # Database & SQL Scripts Layer
│   ├── 01_schema_setup.sql             # DDL: Database Schema (Tables, PK/FK, Constraints)
│   ├── 02_data_insertion.sql           # DML: Multi-Year Dataset Insert Script (2024-2026)
│   ├── 03_business_analytics_queries.sql# 12 Enterprise SQL Business Queries (YoY, RFM, Targets)
│   └── 04_views_and_procedures.sql     # SQL Views & Stored Procedures for BI import
│
├── excel/                              # Excel Data & Dashboard Layer
│   └── Sales_Data_Analysis_Dashboard.xlsx # Formatted Excel Workbook with KPI Cards & Formulas
│
├── power_bi/                           # Power BI BI & DAX Layer
│   ├── dax_measures.dax                # 25+ Production DAX Measures Library
│   ├── star_schema_documentation.md    # Data Model & Star Schema ERD Documentation
│   └── power_bi_report_guide.md        # Page-by-Page Power BI Report Setup Guide
│
├── web_dashboard/                      # Interactive Web Dashboard UI
│   ├── index.html                      # Single Page Dashboard HTML Structure
│   ├── styles.css                      # Premium Dark Glassmorphism CSS Design
│   └── app.js                          # ApexCharts + Dynamic Filters + SQL Runner + CSV Export
│
├── generate_excel.py                   # Python Script to regenerate Excel Workbook
├── create_zip.py                       # Packaging Script to create Project ZIP
├── Sales_Business_Data_Analysis_Dashboard.zip # Complete Downloadable Zip Archive
└── README.txt                          # Comprehensive Project Explanation Document (This File)


-------------------------------------------------------------------------------
2. SQL DATABASE LAYER (HOW TO SETUP & RUN SQL SCRIPTS)
-------------------------------------------------------------------------------
Database layer aapko structured, relational data store aur high-performance querying capability pradan karti hai.

Step 1: Database Create Karein (MySQL / PostgreSQL / MS SQL Server)
   SQL Client (Jaise MySQL Workbench, DBeaver, or pgAdmin) open karein aur run karein:
   CREATE DATABASE sales_analytics_db;
   USE sales_analytics_db;

Step 2: Database Schema Run Karein (`sql/01_schema_setup.sql`)
   Is script me 6 Normalized Tables create hoti hain:
   - `regions`: Geographic regions & headquarters.
   - `sales_reps`: Sales personnel details & assigned regions.
   - `products`: Product catalog, SKU, categories, unit cost & price.
   - `customers`: Customer profiles, segments (Enterprise, SMB, Gov, Consumer).
   - `targets`: Sales rep quarterly revenue quota targets.
   - `sales_transactions`: Fact table storing orders, net revenue, costs & profit.

Step 3: Sample Data Insert Karein (`sql/02_data_insertion.sql`)
   Is file ko execute karke 2024 se 2026 tak ka realistic multi-region transactional sales data load hota hai.

Step 4: Business Analytics Queries Run Karein (`sql/03_business_analytics_queries.sql`)
   Is script me 12 Production Queries hain:
   1. Executive KPI Summary Overview (Total Revenue, Profit Margin %, AOV).
   2. Monthly Revenue & Profit Trend with Year-over-Year (YoY) Growth % using Window Functions (LAG).
   3. Top 10 High Margin Products & Categories.
   4. Sales Rep Quota & Target Attainment Rate %.
   5. Regional Performance & Channel Contribution Matrix.
   6. Customer RFM Segmentation (Recency, Frequency, Monetary classification into Champions, Loyal, At-Risk).
   7. Discount Impact Analysis on Net Profit Margins.
   8. Rolling 3-Month Sales Moving Average.

Step 5: SQL Views & Procedures Load Karein (`sql/04_views_and_procedures.sql`)
   - `vw_executive_monthly_sales`: Ready-to-connect view for Power BI / Excel.
   - `vw_sales_rep_quota_performance`: Target vs actual variance summary.
   - `sp_GetRegionalSalesReport`: Dynamic stored procedure for parameterized date range filtering.


-------------------------------------------------------------------------------
3. EXCEL DATA & ANALYTICS DASHBOARD LAYER
-------------------------------------------------------------------------------
Workbook Location: `excel/Sales_Data_Analysis_Dashboard.xlsx`

Excel workbook me 3 dedicated tabs hain:

1. `Executive_KPI_Dashboard`:
   - Visual Metric Cards: Total Net Revenue, Net Profit, Profit Margin %, Average Order Value.
   - Regional Summary Pivot Table dynamically computed using `=SUMIF()` and `=COUNTIF()`.
   - Product Category Contribution Table using Excel formulas.
   - Professional Corporate Dark Navy & Emerald theme styling.

2. `Raw_Sales_Data`:
   - Complete 30+ detailed transaction records.
   - Dynamic Excel Calculated Formulas:
     * Gross Revenue: `=Quantity * Unit_Price` (`=J2*K2`)
     * Net Revenue: `=Gross_Revenue * (1 - Discount%)` (`=M2*(1-L2)`)
     * Net Profit: `=Net_Revenue - (Quantity * Unit_Cost)` (`=N2-(J2*O2)`)

3. `Sales_Rep_Performance`:
   - Sales Rep Quota vs Actual Attainment analysis table.
   - `=IF()` conditional formulas evaluating "Target Met" vs "Below Target".


-------------------------------------------------------------------------------
4. POWER BI DATA MODELING & DAX LAYER
-------------------------------------------------------------------------------
Power BI component business users ko interactive visual insights pradan karta hai.

Key Files:
1. `power_bi/dax_measures.dax`:
   Isme 25+ Production DAX Measures likhe gaye hain:
   - Core Financial KPIs: `[Total Net Revenue]`, `[Total Net Profit]`, `[Profit Margin %]`, `[Average Order Value (AOV)]`.
   - Time Intelligence (YoY): `[YTD Net Revenue]`, `[Prior Year (PY) Net Revenue]`, `[YoY Revenue Growth %]`, `[Rolling 3-Month Net Revenue]`.
   - Quota Attainment: `[Total Target Revenue]`, `[Target Achievement %]`, `[Sales Rep Performance Status]`.
   - Customer Analytics: `[New Customers Count]`, `[Revenue Per Customer]`, `[Customer Recency (Days)]`.

2. `power_bi/star_schema_documentation.md`:
   - Data Model Architecture (Star Schema).
   - Fact Table (`sales_transactions`) & Dimension Tables (`dim_customers`, `dim_products`, `dim_sales_reps`, `dim_regions`, `dim_date`).
   - Cardinality (1-to-Many `1:*`) and Cross-Filter directions.
   - Row-Level Security (RLS) setup for Regional Managers.

3. `power_bi/power_bi_report_guide.md`:
   - Setup guide for 4 interactive report pages:
     * Page 1: Executive Overview Dashboard (KPI Cards, Line/Column Monthly Trend, Regional Share).
     * Page 2: Regional & Channel Sales Performance (Bar charts, Scatter plots).
     * Page 3: Sales Rep Leaderboard & Quota Attainment (Target vs Actual Gauge).
     * Page 4: Customer RFM Insights & Product Matrix.


-------------------------------------------------------------------------------
5. INTERACTIVE WEB DASHBOARD UI
-------------------------------------------------------------------------------
Location: `web_dashboard/index.html`

Kaise Open Karein:
Simply `web_dashboard/index.html` file par double click karke kisi bhi modern Web Browser (Chrome, Edge, Firefox, Safari) me open karein.

Features:
- Premium Dark Glassmorphic UI with vibrant gradients and responsive grid layout.
- Interactive Filter Bar: Region dropdown, Product Category filter, Customer Segment filter, Real-time Search bar.
- ApexCharts Visualizations:
  * Dual-axis Monthly Revenue & Profit Trend Chart.
  * Regional Donut Chart.
  * Sales Rep Target vs Actual Leaderboard Bar Chart.
  * Top Products Performance Column Chart.
- Integrated SQL Query Explorer Modal: Dedicated SQL code viewer allowing you to inspect and learn all predefined database queries directly inside the UI.
- CSV Exporter: One-click "Export Data CSV" button to download live filtered transaction records.


-------------------------------------------------------------------------------
6. BUSINESS INSIGHTS & STRATEGIC RECOMMENDATIONS
-------------------------------------------------------------------------------
Dataset analysis ke aadhar par mukhya business insights:

1. Software & Services Category Has Highest Profit Margins:
   - Enterprise ERP Suite and Security Software provide > 65% profit margin.
   - Recommendation: Focus sales incentive campaigns towards Software & Cloud subscriptions.

2. Region Revenue Concentration:
   - North America East and West contribute ~65% of global revenue.
   - Europe & Central regions show high untapped SMB expansion potential.

3. Discounting Policy Impact:
   - Discounts higher than 10% erode net profit margins by up to 18% without significantly increasing volume.
   - Recommendation: Enforce strict discount approval caps at 8% maximum.

4. Sales Rep Quota Achievement:
   - Top reps (Sarah Jenkins & Emily Watson) consistently exceed target quotas through B2B direct relationships.
   - Reps in Central region require targeted training on enterprise cross-selling.


-------------------------------------------------------------------------------
7. SUMMARY & COMPLETION
-------------------------------------------------------------------------------
Aapka pura project tayar hai aur `Sales_Business_Data_Analysis_Dashboard.zip` zip file me packaged hai.
Kisi bhi sawal ya additional customization ke liye contact karein!

Project Developed & Built with Excellence.
===============================================================================
