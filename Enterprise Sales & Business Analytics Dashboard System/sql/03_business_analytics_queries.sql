-- =============================================================================
-- Enterprise Business Analytics SQL Queries
-- Author: Data Analytics & BI Team
-- Description: Production SQL queries for Executive KPI reporting, customer RFM,
--              Sales Rep target achievement, product margins, and growth metrics.
-- =============================================================================

-- -----------------------------------------------------------------------------
-- QUERY 1: EXECUTIVE KPI SUMMARY OVERVIEW
-- Purpose: Calculate High-Level Business Metrics (Revenue, Profit, Orders, AOV)
-- -----------------------------------------------------------------------------
SELECT 
    COUNT(DISTINCT transaction_id) AS total_orders,
    SUM(quantity) AS total_units_sold,
    SUM(net_revenue) AS total_net_revenue,
    SUM(net_profit) AS total_net_profit,
    ROUND((SUM(net_profit) / SUM(net_revenue)) * 100, 2) AS overall_profit_margin_pct,
    ROUND(SUM(net_revenue) / COUNT(DISTINCT transaction_id), 2) AS avg_order_value_aov
FROM sales_transactions
WHERE order_status = 'Completed';

-- -----------------------------------------------------------------------------
-- QUERY 2: MONTHLY REVENUE & PROFIT TREND WITH YEAR-OVER-YEAR (YoY) ANALYSIS
-- Purpose: Track monthly financial performance and revenue momentum across years
-- -----------------------------------------------------------------------------
WITH monthly_sales AS (
    SELECT 
        YEAR(order_date) AS sales_year,
        MONTH(order_date) AS sales_month,
        DATE_FORMAT(order_date, '%Y-%m') AS year_month_str,
        SUM(net_revenue) AS monthly_revenue,
        SUM(net_profit) AS monthly_profit
    FROM sales_transactions
    WHERE order_status = 'Completed'
    GROUP BY YEAR(order_date), MONTH(order_date), DATE_FORMAT(order_date, '%Y-%m')
)
SELECT 
    m1.year_month_str,
    m1.sales_year,
    m1.sales_month,
    m1.monthly_revenue,
    m1.monthly_profit,
    LAG(m1.monthly_revenue, 12) OVER (ORDER BY m1.sales_year, m1.sales_month) AS prior_year_revenue,
    ROUND(
        ((m1.monthly_revenue - LAG(m1.monthly_revenue, 12) OVER (ORDER BY m1.sales_year, m1.sales_month)) 
        / NULLIF(LAG(m1.monthly_revenue, 12) OVER (ORDER BY m1.sales_year, m1.sales_month), 0)) * 100, 2
    ) AS yoy_growth_pct
FROM monthly_sales m1
ORDER BY m1.sales_year ASC, m1.sales_month ASC;

-- -----------------------------------------------------------------------------
-- QUERY 3: TOP 10 HIGHEST REVENUE & PROFIT GENERATING PRODUCTS
-- Purpose: Identify hero products vs low-margin drag products
-- -----------------------------------------------------------------------------
SELECT 
    p.product_sku,
    p.product_name,
    p.category,
    p.sub_category,
    SUM(st.quantity) AS total_units_sold,
    SUM(st.net_revenue) AS total_revenue,
    SUM(st.net_profit) AS total_profit,
    ROUND((SUM(st.net_profit) / SUM(st.net_revenue)) * 100, 2) AS profit_margin_pct
FROM sales_transactions st
JOIN products p ON st.product_id = p.product_id
WHERE st.order_status = 'Completed'
GROUP BY p.product_id, p.product_sku, p.product_name, p.category, p.sub_category
ORDER BY total_revenue DESC
LIMIT 10;

-- -----------------------------------------------------------------------------
-- QUERY 4: SALES REP QUOTA & TARGET ACHIEVEMENT RATE %
-- Purpose: Compare actual sales rep performance against assigned quarterly targets
-- -----------------------------------------------------------------------------
SELECT 
    sr.rep_id,
    CONCAT(sr.first_name, ' ', sr.last_name) AS sales_rep_name,
    r.region_name,
    t.target_year,
    t.target_quarter,
    t.target_revenue,
    COALESCE(SUM(st.net_revenue), 0) AS actual_revenue,
    ROUND(COALESCE(SUM(st.net_revenue), 0) - t.target_revenue, 2) AS target_variance,
    ROUND((COALESCE(SUM(st.net_revenue), 0) / t.target_revenue) * 100, 2) AS target_achievement_pct,
    CASE 
        WHEN COALESCE(SUM(st.net_revenue), 0) >= t.target_revenue THEN 'Exceeded Target'
        WHEN COALESCE(SUM(st.net_revenue), 0) >= (t.target_revenue * 0.85) THEN 'Near Target'
        ELSE 'Underperformed'
    END AS performance_tier
FROM targets t
JOIN sales_reps sr ON t.rep_id = sr.rep_id
JOIN regions r ON sr.region_id = r.region_id
LEFT JOIN sales_transactions st 
    ON t.rep_id = st.rep_id 
    AND YEAR(st.order_date) = t.target_year 
    AND QUARTER(st.order_date) = t.target_quarter
    AND st.order_status = 'Completed'
GROUP BY sr.rep_id, sr.first_name, sr.last_name, r.region_name, t.target_year, t.target_quarter, t.target_revenue
ORDER BY t.target_year DESC, t.target_quarter DESC, target_achievement_pct DESC;

-- -----------------------------------------------------------------------------
-- QUERY 5: REGIONAL PERFORMANCE & CHANNEL CONTRIBUTION MATRIX
-- Purpose: Analyze revenue concentration across geographic regions and sales channels
-- -----------------------------------------------------------------------------
SELECT 
    reg.region_name,
    st.sales_channel,
    COUNT(DISTINCT st.transaction_id) AS total_orders,
    SUM(st.net_revenue) AS channel_revenue,
    SUM(st.net_profit) AS channel_profit,
    ROUND((SUM(st.net_profit) / SUM(st.net_revenue)) * 100, 2) AS channel_profit_margin_pct
FROM sales_transactions st
JOIN regions reg ON st.region_id = reg.region_id
WHERE st.order_status = 'Completed'
GROUP BY reg.region_name, st.sales_channel
ORDER BY reg.region_name, channel_revenue DESC;

-- -----------------------------------------------------------------------------
-- QUERY 6: CUSTOMER RFM SEGMENTATION (Recency, Frequency, Monetary)
-- Purpose: Classify customers into Champions, Loyal, At-Risk, and Lost segments
-- -----------------------------------------------------------------------------
WITH customer_stats AS (
    SELECT 
        c.customer_id,
        c.customer_name,
        c.customer_segment,
        DATEDIFF('2025-08-01', MAX(st.order_date)) AS recency_days,
        COUNT(st.transaction_id) AS frequency_orders,
        SUM(st.net_revenue) AS monetary_revenue
    FROM customers c
    JOIN sales_transactions st ON c.customer_id = st.customer_id
    WHERE st.order_status = 'Completed'
    GROUP BY c.customer_id, c.customer_name, c.customer_segment
)
SELECT 
    customer_id,
    customer_name,
    customer_segment,
    recency_days,
    frequency_orders,
    monetary_revenue,
    CASE 
        WHEN recency_days <= 60 AND monetary_revenue >= 50000 THEN 'Platinum Champion'
        WHEN recency_days <= 120 AND monetary_revenue >= 20000 THEN 'Gold Loyal'
        WHEN recency_days <= 180 THEN 'Silver Regular'
        WHEN recency_days > 180 AND monetary_revenue >= 30000 THEN 'At-Risk High Value'
        ELSE 'Dormant / Needs Winback'
    END AS rfm_customer_tier
FROM customer_stats
ORDER BY monetary_revenue DESC;

-- -----------------------------------------------------------------------------
-- QUERY 7: DISCOUNT IMPACT ANALYSIS ON PROFIT MARGINS
-- Purpose: Evaluate whether high discounts erode net profitability
-- -----------------------------------------------------------------------------
SELECT 
    CASE 
        WHEN discount_percent = 0 THEN '0% (Full Price)'
        WHEN discount_percent BETWEEN 0.01 AND 5.00 THEN '1% - 5% Discount'
        WHEN discount_percent BETWEEN 5.01 AND 10.00 THEN '6% - 10% Discount'
        ELSE '> 10% Heavy Discount'
    END AS discount_bracket,
    COUNT(transaction_id) AS order_count,
    SUM(net_revenue) AS total_revenue,
    SUM(discount_amount) AS total_discount_given,
    SUM(net_profit) AS total_profit,
    ROUND((SUM(net_profit) / SUM(net_revenue)) * 100, 2) AS effective_profit_margin_pct
FROM sales_transactions
WHERE order_status = 'Completed'
GROUP BY discount_bracket
ORDER BY MIN(discount_percent) ASC;

-- -----------------------------------------------------------------------------
-- QUERY 8: ROLLING 3-MONTH REVENUE MOVING AVERAGE
-- Purpose: Smooth out seasonal spikes and evaluate real underlying sales velocity
-- -----------------------------------------------------------------------------
WITH monthly_data AS (
    SELECT 
        DATE_FORMAT(order_date, '%Y-%m-01') AS month_start,
        SUM(net_revenue) AS monthly_revenue
    FROM sales_transactions
    WHERE order_status = 'Completed'
    GROUP BY DATE_FORMAT(order_date, '%Y-%m-01')
)
SELECT 
    month_start,
    monthly_revenue,
    ROUND(AVG(monthly_revenue) OVER (
        ORDER BY month_start 
        ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
    ), 2) AS rolling_3_month_avg_revenue
FROM monthly_data
ORDER BY month_start ASC;
