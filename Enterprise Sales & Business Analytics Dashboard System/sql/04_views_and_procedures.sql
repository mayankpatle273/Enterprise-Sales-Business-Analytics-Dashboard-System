-- =============================================================================
-- Database Analytical Views & Stored Procedures
-- Author: Data BI Engineering Team
-- Description: Reusable database objects for BI tools (Power BI, Excel, Tableau).
-- =============================================================================

-- -----------------------------------------------------------------------------
-- VIEW 1: EXECUTIVE MONTHLY SALES PERFORMANCE
-- -----------------------------------------------------------------------------
CREATE OR REPLACE VIEW vw_executive_monthly_sales AS
SELECT 
    YEAR(st.order_date) AS sales_year,
    MONTH(st.order_date) AS sales_month,
    DATE_FORMAT(st.order_date, '%Y-%m') AS year_month,
    r.region_name,
    p.category AS product_category,
    st.sales_channel,
    COUNT(DISTINCT st.transaction_id) AS total_orders,
    SUM(st.quantity) AS total_units,
    SUM(st.net_revenue) AS net_revenue,
    SUM(st.total_cost) AS total_cost,
    SUM(st.net_profit) AS net_profit,
    ROUND((SUM(st.net_profit) / NULLIF(SUM(st.net_revenue), 0)) * 100, 2) AS profit_margin_pct
FROM sales_transactions st
JOIN regions r ON st.region_id = r.region_id
JOIN products p ON st.product_id = p.product_id
WHERE st.order_status = 'Completed'
GROUP BY YEAR(st.order_date), MONTH(st.order_date), DATE_FORMAT(st.order_date, '%Y-%m'), r.region_name, p.category, st.sales_channel;

-- -----------------------------------------------------------------------------
-- VIEW 2: SALES REP QUOTA VS ACTUAL SUMMARY VIEW
-- -----------------------------------------------------------------------------
CREATE OR REPLACE VIEW vw_sales_rep_quota_performance AS
SELECT 
    t.target_year,
    t.target_quarter,
    sr.rep_id,
    CONCAT(sr.first_name, ' ', sr.last_name) AS sales_rep_name,
    r.region_name,
    t.target_revenue,
    COALESCE(SUM(st.net_revenue), 0) AS actual_revenue,
    COALESCE(SUM(st.net_profit), 0) AS actual_profit,
    ROUND((COALESCE(SUM(st.net_revenue), 0) / t.target_revenue) * 100, 2) AS achievement_pct
FROM targets t
JOIN sales_reps sr ON t.rep_id = sr.rep_id
JOIN regions r ON sr.region_id = r.region_id
LEFT JOIN sales_transactions st 
    ON t.rep_id = st.rep_id 
    AND YEAR(st.order_date) = t.target_year 
    AND QUARTER(st.order_date) = t.target_quarter
    AND st.order_status = 'Completed'
GROUP BY t.target_year, t.target_quarter, sr.rep_id, sr.first_name, sr.last_name, r.region_name, t.target_revenue;

-- -----------------------------------------------------------------------------
-- VIEW 3: CUSTOMER 360 RFM SUMMARY VIEW
-- -----------------------------------------------------------------------------
CREATE OR REPLACE VIEW vw_customer_360_rfm AS
SELECT 
    c.customer_id,
    c.customer_code,
    c.customer_name,
    c.customer_segment,
    r.region_name,
    MIN(st.order_date) AS first_order_date,
    MAX(st.order_date) AS last_order_date,
    COUNT(DISTINCT st.transaction_id) AS total_lifetime_orders,
    SUM(st.net_revenue) AS total_lifetime_revenue,
    SUM(st.net_profit) AS total_lifetime_profit,
    ROUND(AVG(st.net_revenue), 2) AS avg_order_value
FROM customers c
JOIN regions r ON c.region_id = r.region_id
LEFT JOIN sales_transactions st ON c.customer_id = st.customer_id AND st.order_status = 'Completed'
GROUP BY c.customer_id, c.customer_code, c.customer_name, c.customer_segment, r.region_name;

-- -----------------------------------------------------------------------------
-- STORED PROCEDURE: GET DYNAMIC REGIONAL SALES SUMMARY REPORT
-- -----------------------------------------------------------------------------
DELIMITER //
CREATE PROCEDURE sp_GetRegionalSalesReport(
    IN p_start_date DATE,
    IN p_end_date DATE,
    IN p_region_id INT
)
BEGIN
    SELECT 
        r.region_name,
        p.product_name,
        p.category,
        COUNT(st.transaction_id) AS order_count,
        SUM(st.quantity) AS total_quantity,
        SUM(st.net_revenue) AS total_revenue,
        SUM(st.net_profit) AS total_profit
    FROM sales_transactions st
    JOIN regions r ON st.region_id = r.region_id
    JOIN products p ON st.product_id = p.product_id
    WHERE st.order_date BETWEEN p_start_date AND p_end_date
      AND (p_region_id IS NULL OR st.region_id = p_region_id)
      AND st.order_status = 'Completed'
    GROUP BY r.region_name, p.product_name, p.category
    ORDER BY total_revenue DESC;
END //
DELIMITER ;
