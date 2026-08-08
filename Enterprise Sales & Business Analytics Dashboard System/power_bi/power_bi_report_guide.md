# Power BI Desktop Report Setup & Visual Layout Guide

This guide provides step-by-step instructions to create the **Sales & Business Data Analysis Dashboard** in Power BI Desktop.

---

## 🎨 Theme & Styling Standards
- **Page Background**: Clean Light `#F8FAFC` or Sleek Dark `#0F172A`
- **Primary Color**: Dark Slate / Deep Blue (`#1E293B`)
- **Accent Color**: Sky Blue (`#0EA5E9`) & Emerald Green (`#10B981`)
- **Typography**: Segoe UI (Titles: 16pt Bold, Cards: 24pt Bold, Headers: 10pt Bold)

---

## 📄 Page 1: Executive Overview Dashboard
**Purpose**: High-level financial health, KPI summary cards, and monthly revenue trends for C-Suite executives.

### Visual Components Layout:
1. **Header Toolbar (Top Canvas)**:
   - Report Title: "Sales & Business Data Analysis Dashboard"
   - Date Range Slicer (Relative Date / Between)
   - Region Slicer (Dropdown)
2. **KPI Metric Cards Row (Top - 4 Cards)**:
   - **Card 1**: Total Net Revenue (`[Total Net Revenue]`, formatted as `$#,##0`)
   - **Card 2**: Total Net Profit (`[Total Net Profit]`, formatted as `$#,##0`)
   - **Card 3**: Profit Margin % (`[Profit Margin %]`, formatted as `0.0%`)
   - **Card 4**: Average Order Value (`[Average Order Value (AOV)]`, formatted as `$#,##0.00`)
3. **Main Revenue & Profit Trend Chart (Middle Left)**:
   - **Visual**: Line and Stacked Column Chart
   - **Shared Axis**: `dim_date[Year-Month]`
   - **Column Values**: `[Total Net Revenue]`
   - **Line Values**: `[Profit Margin %]`
4. **Regional Revenue Breakdown (Middle Right)**:
   - **Visual**: Donut Chart / Treemap
   - **Legend**: `dim_regions[region_name]`
   - **Values**: `[Total Net Revenue]`
5. **Top 5 Hero Products Matrix (Bottom)**:
   - **Visual**: Table / Matrix
   - **Columns**: `Product Name`, `Category`, `Units Sold`, `Net Revenue`, `Profit Margin %`

---

## 📄 Page 2: Regional & Channel Sales Performance
**Purpose**: Geographical distribution, channel performance, and discount impact analysis.

### Visual Components Layout:
1. **Sales Channel Matrix (Top Left)**:
   - **Visual**: Clustered Bar Chart
   - **Y-Axis**: `sales_channel`
   - **X-Axis**: `[Total Net Revenue]`, `[Total Net Profit]`
2. **Geographical Map / Regional Matrix (Top Right)**:
   - **Visual**: Filled Map or Shape Map
   - **Location**: `dim_regions[region_name]`
   - **Color Saturation**: `[Total Net Revenue]`
3. **Discount vs Margin Scatter Plot (Bottom)**:
   - **Visual**: Scatter Chart
   - **X-Axis**: `[Effective Discount %]`
   - **Y-Axis**: `[Profit Margin %]`
   - **Size**: `[Total Orders Count]`

---

## 📄 Page 3: Sales Rep Performance & Quota Leaderboard
**Purpose**: Track sales reps against their quarterly targets and identify top performers.

### Visual Components Layout:
1. **Quota Attainment Gauge / Bar Chart (Top)**:
   - **Visual**: Clustered Column Chart (Target vs Actual)
   - **X-Axis**: `sales_rep_name`
   - **Y-Axis**: `[Total Net Revenue]`, `[Total Target Revenue]`
   - **Conditional Formatting**: Green if `Target Achievement % >= 100%`, Red if `< 85%`
2. **Sales Rep Leaderboard Table (Bottom)**:
   - **Columns**: `Rank`, `Rep Name`, `Region`, `Target ($)`, `Actual Sales ($)`, `Variance ($)`, `Target Attainment %`, `Status`

---

## 📄 Page 4: Customer Insights & RFM Segmentation
**Purpose**: Customer 360 overview, customer segment contribution, and RFM classification.

### Visual Components Layout:
1. **Customer Segment Contribution (Top Left)**:
   - **Visual**: Pie / Donut Chart (`Enterprise`, `SMB`, `Government`, `Consumer`)
2. **Customer RFM Matrix (Top Right & Bottom)**:
   - **Visual**: Matrix Table
   - **Rows**: `Customer Segment`, `Customer Name`
   - **Values**: `Recency (Days)`, `Total Lifetime Orders`, `Total Lifetime Revenue`, `RFM Tier`
