// =============================================================================
// ENTERPRISE SALES DASHBOARD INTERACTIVE JAVASCRIPT
// Features: ApexCharts, Dynamic Filters, SQL Query Viewer, CSV Export
// =============================================================================

// Sales Data State
const rawTransactions = [
    { orderNum: 'ORD-2024-1001', date: '2024-01-10', customer: 'Acme Corporation', segment: 'Enterprise', category: 'Technology', product: 'UltraBook Pro 15', rep: 'Sarah Jenkins', region: 'North America - East', channel: 'Direct B2B', qty: 10, netRev: 14249.91, netProfit: 5749.91, margin: 40.35 },
    { orderNum: 'ORD-2024-1002', date: '2024-01-14', customer: 'Nexus Tech Solutions', segment: 'Enterprise', category: 'Software & Services', product: 'Enterprise ERP Suite', rep: 'Michael Chang', region: 'North America - West', channel: 'Field Sales', qty: 5, netRev: 17995.50, netProfit: 11995.50, margin: 66.66 },
    { orderNum: 'ORD-2024-1003', date: '2024-01-18', customer: 'Midwest Financial', segment: 'SMB', category: 'Furniture', product: 'ErgoComfort Chair', rep: 'David Rossi', region: 'North America - Central', channel: 'Online Store', qty: 15, netRev: 6449.85, netProfit: 3749.85, margin: 58.14 },
    { orderNum: 'ORD-2024-1004', date: '2024-01-22', customer: 'Vanguard Health', segment: 'Enterprise', category: 'Software & Services', product: 'CyberShield Security', rep: 'Emily Watson', region: 'North America - South', channel: 'Direct B2B', qty: 20, netRev: 15822.40, netProfit: 9822.40, margin: 62.08 },
    { orderNum: 'ORD-2024-1005', date: '2024-01-28', customer: 'EuroStar Holdings', segment: 'Enterprise', category: 'Software & Services', product: 'BI Data Analytics Pro', rep: 'James Wilson', region: 'International - Europe', channel: 'Field Sales', qty: 12, netRev: 6828.60, netProfit: 5028.60, margin: 73.64 },
    { orderNum: 'ORD-2024-1006', date: '2024-02-05', customer: 'Apex Global Logistics', segment: 'SMB', category: 'Technology', product: 'CloudSync Earbuds', rep: 'Priya Sharma', region: 'North America - East', channel: 'Online Store', qty: 50, netRev: 5519.54, netProfit: 3769.54, margin: 68.29 },
    { orderNum: 'ORD-2024-1007', date: '2024-02-12', customer: 'State Dept of Ed', segment: 'Government', category: 'Furniture', product: 'Smart Standing Desk', rep: 'Alex Martinez', region: 'North America - West', channel: 'Direct B2B', qty: 8, netRev: 5599.92, netProfit: 3279.92, margin: 58.57 },
    { orderNum: 'ORD-2024-1008', date: '2024-02-18', customer: 'Horizon Retail Group', segment: 'Consumer', category: 'Technology', product: '4K Curved Monitor 32"', rep: 'Emily Watson', region: 'North America - South', channel: 'Retail Partner', qty: 15, netRev: 7124.86, netProfit: 3524.86, margin: 49.47 },
    { orderNum: 'ORD-2024-1009', date: '2024-02-25', customer: 'Acme Corporation', segment: 'Enterprise', category: 'Software & Services', product: 'Enterprise ERP Suite', rep: 'Sarah Jenkins', region: 'North America - East', channel: 'Direct B2B', qty: 10, netRev: 33991.50, netProfit: 21991.50, margin: 64.70 },
    { orderNum: 'ORD-2024-1010', date: '2024-03-02', customer: 'Nexus Tech Solutions', segment: 'Enterprise', category: 'Technology', product: 'UltraBook Pro 15', rep: 'Michael Chang', region: 'North America - West', channel: 'Field Sales', qty: 25, netRev: 34687.27, netProfit: 13437.27, margin: 38.74 },
    { orderNum: 'ORD-2025-2001', date: '2025-01-08', customer: 'Acme Corporation', segment: 'Enterprise', category: 'Software & Services', product: 'Enterprise ERP Suite', rep: 'Sarah Jenkins', region: 'North America - East', channel: 'Direct B2B', qty: 20, netRev: 71982.00, netProfit: 47982.00, margin: 66.66 },
    { orderNum: 'ORD-2025-2002', date: '2025-01-15', customer: 'Nexus Tech Solutions', segment: 'Enterprise', category: 'Technology', product: 'UltraBook Pro 15', rep: 'Michael Chang', region: 'North America - West', channel: 'Field Sales', qty: 30, netRev: 42299.72, netProfit: 16799.72, margin: 39.72 },
    { orderNum: 'ORD-2025-2003', date: '2025-01-24', customer: 'Vanguard Health', segment: 'Enterprise', category: 'Software & Services', product: 'CyberShield Security', rep: 'Emily Watson', region: 'North America - South', channel: 'Direct B2B', qty: 25, netRev: 21351.25, netProfit: 13851.25, margin: 64.87 },
    { orderNum: 'ORD-2025-2004', date: '2025-02-02', customer: 'EuroStar Holdings', segment: 'Enterprise', category: 'Software & Services', product: 'BI Data Analytics Pro', rep: 'James Wilson', region: 'International - Europe', channel: 'Field Sales', qty: 18, netRev: 10782.00, netProfit: 8082.00, margin: 74.95 },
    { orderNum: 'ORD-2025-2005', date: '2025-02-14', customer: 'Apex Global Logistics', segment: 'SMB', category: 'Technology', product: '4K Curved Monitor 32"', rep: 'Priya Sharma', region: 'North America - East', channel: 'Online Store', qty: 35, netRev: 16099.68, netProfit: 7699.68, margin: 47.82 },
    { orderNum: 'ORD-2025-2011', date: '2025-05-02', customer: 'Vanguard Health', segment: 'Enterprise', category: 'Software & Services', product: 'BI Data Analytics Pro', rep: 'Emily Watson', region: 'North America - South', channel: 'Direct B2B', qty: 40, netRev: 22163.00, netProfit: 16163.00, margin: 72.93 },
    { orderNum: 'ORD-2025-2013', date: '2025-06-08', customer: 'Apex Global Logistics', segment: 'SMB', category: 'Technology', product: 'USB-C Multi-Dock', rep: 'Priya Sharma', region: 'North America - East', channel: 'Online Store', qty: 150, netRev: 11473.73, netProfit: 7723.73, margin: 67.32 },
];

// Predefined SQL Queries Dictionary
const sqlQueries = {
    q1: {
        code: `-- QUERY 1: EXECUTIVE KPI SUMMARY OVERVIEW
SELECT 
    COUNT(DISTINCT transaction_id) AS total_orders,
    SUM(quantity) AS total_units_sold,
    SUM(net_revenue) AS total_net_revenue,
    SUM(net_profit) AS total_net_profit,
    ROUND((SUM(net_profit) / SUM(net_revenue)) * 100, 2) AS overall_profit_margin_pct,
    ROUND(SUM(net_revenue) / COUNT(DISTINCT transaction_id), 2) AS avg_order_value_aov
FROM sales_transactions
WHERE order_status = 'Completed';`,
        desc: "Calculates global executive metrics across all sales regions and categories."
    },
    q2: {
        code: `-- QUERY 2: MONTHLY REVENUE & PROFIT YoY TREND ANALYSIS
WITH monthly_sales AS (
    SELECT 
        DATE_FORMAT(order_date, '%Y-%m') AS year_month_str,
        SUM(net_revenue) AS monthly_revenue,
        SUM(net_profit) AS monthly_profit
    FROM sales_transactions
    WHERE order_status = 'Completed'
    GROUP BY DATE_FORMAT(order_date, '%Y-%m')
)
SELECT 
    year_month_str,
    monthly_revenue,
    monthly_profit,
    LAG(monthly_revenue, 12) OVER (ORDER BY year_month_str) AS prior_year_revenue,
    ROUND(((monthly_revenue - LAG(monthly_revenue, 12) OVER (ORDER BY year_month_str)) / LAG(monthly_revenue, 12) OVER (ORDER BY year_month_str)) * 100, 2) AS yoy_growth_pct
FROM monthly_sales;`,
        desc: "Analyzes year-over-year revenue momentum using SQL window functions (LAG)."
    },
    q3: {
        code: `-- QUERY 3: TOP 10 HIGHEST REVENUE PRODUCTS & MARGINS
SELECT 
    p.product_sku,
    p.product_name,
    p.category,
    SUM(st.quantity) AS total_units_sold,
    SUM(st.net_revenue) AS total_revenue,
    SUM(st.net_profit) AS total_profit,
    ROUND((SUM(st.net_profit) / SUM(st.net_revenue)) * 100, 2) AS profit_margin_pct
FROM sales_transactions st
JOIN products p ON st.product_id = p.product_id
WHERE st.order_status = 'Completed'
GROUP BY p.product_id, p.product_sku, p.product_name, p.category
ORDER BY total_revenue DESC
LIMIT 10;`,
        desc: "Ranks top revenue driver products along with their unit margin percentages."
    },
    q4: {
        code: `-- QUERY 4: SALES REP QUOTA & TARGET ACHIEVEMENT RATE
SELECT 
    CONCAT(sr.first_name, ' ', sr.last_name) AS sales_rep_name,
    r.region_name,
    t.target_revenue,
    COALESCE(SUM(st.net_revenue), 0) AS actual_revenue,
    ROUND((COALESCE(SUM(st.net_revenue), 0) / t.target_revenue) * 100, 2) AS achievement_pct
FROM targets t
JOIN sales_reps sr ON t.rep_id = sr.rep_id
JOIN regions r ON sr.region_id = r.region_id
LEFT JOIN sales_transactions st ON t.rep_id = st.rep_id AND YEAR(st.order_date) = t.target_year
GROUP BY sr.rep_id, sr.first_name, sr.last_name, r.region_name, t.target_revenue
ORDER BY achievement_pct DESC;`,
        desc: "Compares actual sales rep billings against assigned quarterly quota targets."
    },
    q5: {
        code: `-- QUERY 5: CUSTOMER RFM SEGMENTATION MATRIX
SELECT 
    c.customer_name,
    c.customer_segment,
    DATEDIFF('2025-08-01', MAX(st.order_date)) AS recency_days,
    COUNT(st.transaction_id) AS frequency_orders,
    SUM(st.net_revenue) AS monetary_revenue,
    CASE 
        WHEN DATEDIFF('2025-08-01', MAX(st.order_date)) <= 60 AND SUM(st.net_revenue) >= 50000 THEN 'Platinum Champion'
        WHEN DATEDIFF('2025-08-01', MAX(st.order_date)) <= 120 THEN 'Gold Loyal'
        ELSE 'Silver Regular'
    END AS rfm_tier
FROM customers c
JOIN sales_transactions st ON c.customer_id = st.customer_id
GROUP BY c.customer_id, c.customer_name, c.customer_segment;`,
        desc: "Segments customers into actionable RFM tiers based on recency, frequency, and monetary spending."
    }
};

// Global Chart Variables
let trendChart, regionalChart, salesRepChart, productChart;

// Initialize Dashboard Application
document.addEventListener('DOMContentLoaded', () => {
    setupEventListeners();
    updateDashboard();
    initCharts();
    loadQueryCode();
});

function setupEventListeners() {
    document.getElementById('regionSelect').addEventListener('change', updateDashboard);
    document.getElementById('categorySelect').addEventListener('change', updateDashboard);
    document.getElementById('segmentSelect').addEventListener('change', updateDashboard);
    document.getElementById('searchInput').addEventListener('input', updateDashboard);
}

function getFilteredData() {
    const reg = document.getElementById('regionSelect').value;
    const cat = document.getElementById('categorySelect').value;
    const seg = document.getElementById('segmentSelect').value;
    const search = document.getElementById('searchInput').value.toLowerCase();

    return rawTransactions.filter(item => {
        const matchReg = (reg === 'ALL' || item.region === reg);
        const matchCat = (cat === 'ALL' || item.category === cat);
        const matchSeg = (seg === 'ALL' || item.segment === seg);
        const matchSearch = (
            item.orderNum.toLowerCase().includes(search) ||
            item.customer.toLowerCase().includes(search) ||
            item.rep.toLowerCase().includes(search) ||
            item.product.toLowerCase().includes(search)
        );
        return matchReg && matchCat && matchSeg && matchSearch;
    });
}

function updateDashboard() {
    const data = getFilteredData();

    // 1. Calculate KPIs
    const totalRevenue = data.reduce((acc, i) => acc + i.netRev, 0);
    const totalProfit = data.reduce((acc, i) => acc + i.netProfit, 0);
    const marginPct = totalRevenue > 0 ? (totalProfit / totalRevenue) * 100 : 0;
    const aov = data.length > 0 ? totalRevenue / data.length : 0;

    // Update DOM KPIs
    document.getElementById('kpiNetRevenue').innerText = `$${totalRevenue.toLocaleString(undefined, {minimumFractionDigits: 2, maximumFractionDigits: 2})}`;
    document.getElementById('kpiNetProfit').innerText = `$${totalProfit.toLocaleString(undefined, {minimumFractionDigits: 2, maximumFractionDigits: 2})}`;
    document.getElementById('kpiMargin').innerText = `${marginPct.toFixed(1)}%`;
    document.getElementById('kpiAOV').innerText = `$${aov.toLocaleString(undefined, {minimumFractionDigits: 2, maximumFractionDigits: 2})}`;

    // 2. Render Data Table
    renderTable(data);
}

function renderTable(data) {
    const tbody = document.getElementById('tableBody');
    tbody.innerHTML = '';

    data.forEach(item => {
        const tr = document.createElement('tr');
        tr.innerHTML = `
            <td><strong>${item.orderNum}</strong></td>
            <td>${item.date}</td>
            <td>${item.customer}</td>
            <td><span class="badge" style="background:rgba(255,255,255,0.06); color:#94A3B8;">${item.segment}</span></td>
            <td>${item.category}</td>
            <td>${item.product}</td>
            <td>${item.rep}</td>
            <td>${item.region}</td>
            <td>${item.channel}</td>
            <td>${item.qty}</td>
            <td><strong>$${item.netRev.toLocaleString(undefined, {minimumFractionDigits: 2})}</strong></td>
            <td style="color:#10B981;">$${item.netProfit.toLocaleString(undefined, {minimumFractionDigits: 2})}</td>
            <td>${item.margin.toFixed(1)}%</td>
        `;
        tbody.appendChild(tr);
    });

    document.getElementById('displayedCount').innerText = data.length;
    document.getElementById('totalCount').innerText = rawTransactions.length;
}

function initCharts() {
    // 1. Monthly Trend Chart (ApexCharts)
    const trendOptions = {
        series: [{
            name: 'Net Revenue ($)',
            type: 'column',
            data: [42000, 52000, 69000, 31000, 48000, 59000, 146000, 98000, 45000, 62000]
        }, {
            name: 'Net Profit ($)',
            type: 'line',
            data: [26000, 32000, 38000, 18000, 29000, 37000, 89000, 58000, 27000, 39000]
        }],
        chart: { height: 320, type: 'line', toolbar: { show: false }, background: 'transparent' },
        stroke: { width: [0, 3], curve: 'smooth' },
        plotOptions: { bar: { columnWidth: '45%', borderRadius: 6 } },
        colors: ['#0EA5E9', '#10B981'],
        xaxis: { categories: ['Jan 24', 'Feb 24', 'Mar 24', 'Apr 24', 'May 24', 'Jun 24', 'Jan 25', 'Feb 25', 'Mar 25', 'Apr 25'], labels: { style: { colors: '#94A3B8' } } },
        yaxis: { labels: { style: { colors: '#94A3B8' }, formatter: (val) => `$${val/1000}k` } },
        theme: { mode: 'dark' },
        grid: { borderColor: 'rgba(255, 255, 255, 0.08)' }
    };
    trendChart = new ApexCharts(document.querySelector("#monthlyTrendChart"), trendOptions);
    trendChart.render();

    // 2. Regional Revenue Share Chart
    const regionalOptions = {
        series: [148000, 118000, 42000, 68000, 32000],
        labels: ['NA - East', 'NA - West', 'NA - Central', 'NA - South', 'Europe'],
        chart: { type: 'donut', height: 320, background: 'transparent' },
        colors: ['#0EA5E9', '#8B5CF6', '#10B981', '#F59E0B', '#F43F5E'],
        theme: { mode: 'dark' },
        legend: { position: 'bottom', labels: { colors: '#94A3B8' } }
    };
    regionalChart = new ApexCharts(document.querySelector("#regionalShareChart"), regionalOptions);
    regionalChart.render();

    // 3. Sales Rep Quota Target vs Actual
    const repOptions = {
        series: [{
            name: 'Actual Revenue ($)',
            data: [134000, 112000, 48000, 72000, 38000, 32000]
        }, {
            name: 'Target Revenue ($)',
            data: [170000, 200000, 150000, 180000, 140000, 110000]
        }],
        chart: { type: 'bar', height: 320, toolbar: { show: false }, background: 'transparent' },
        plotOptions: { bar: { horizontal: true, borderRadius: 4 } },
        colors: ['#10B981', '#475569'],
        xaxis: { categories: ['S. Jenkins', 'M. Chang', 'D. Rossi', 'E. Watson', 'J. Wilson', 'P. Sharma'], labels: { style: { colors: '#94A3B8' } } },
        yaxis: { labels: { style: { colors: '#94A3B8' } } },
        theme: { mode: 'dark' },
        grid: { borderColor: 'rgba(255, 255, 255, 0.08)' }
    };
    salesRepChart = new ApexCharts(document.querySelector("#salesRepChart"), repOptions);
    salesRepChart.render();

    // 4. Top Products Performance
    const productOptions = {
        series: [{
            name: 'Revenue ($)',
            data: [184000, 112000, 48000, 39000, 28000]
        }],
        chart: { type: 'bar', height: 320, toolbar: { show: false }, background: 'transparent' },
        colors: ['#0EA5E9'],
        plotOptions: { bar: { columnWidth: '40%', borderRadius: 6 } },
        xaxis: { categories: ['Enterprise ERP', 'UltraBook Pro', 'CyberShield', '4K Monitor', 'Smart Desk'], labels: { style: { colors: '#94A3B8' } } },
        yaxis: { labels: { style: { colors: '#94A3B8' } } },
        theme: { mode: 'dark' },
        grid: { borderColor: 'rgba(255, 255, 255, 0.08)' }
    };
    productChart = new ApexCharts(document.querySelector("#productPerformanceChart"), productOptions);
    productChart.render();
}

// SQL Explorer Modal Controls
function openSqlModal() {
    document.getElementById('sqlModal').classList.add('active');
}

function closeSqlModal() {
    document.getElementById('sqlModal').classList.remove('active');
}

function loadQueryCode() {
    const key = document.getElementById('querySelect').value;
    const q = sqlQueries[key];
    if (q) {
        document.getElementById('sqlCodeDisplay').innerText = q.code;
        document.getElementById('sqlQueryDescription').innerText = q.desc;
    }
}

// Export Data Table to CSV
function exportTableToCSV() {
    const data = getFilteredData();
    if (!data.length) return alert('No data to export!');

    const headers = ["Order Number", "Date", "Customer", "Segment", "Category", "Product", "Sales Rep", "Region", "Sales Channel", "Quantity", "Net Revenue ($)", "Net Profit ($)", "Margin %"];
    const rows = data.map(i => [
        i.orderNum, i.date, `"${i.customer}"`, i.segment, i.category, `"${i.product}"`, `"${i.rep}"`, `"${i.region}"`, i.channel, i.qty, i.netRev, i.netProfit, i.margin
    ]);

    let csvContent = "data:text/csv;charset=utf-8," + [headers.join(","), ...rows.map(e => e.join(","))].join("\n");
    const encodedUri = encodeURI(csvContent);
    const link = document.createElement("a");
    link.setAttribute("href", encodedUri);
    link.setAttribute("download", "Sales_Data_Analytics_Export.csv");
    document.body.appendChild(link);
    link.click();
    document.body.removeChild(link);
}
