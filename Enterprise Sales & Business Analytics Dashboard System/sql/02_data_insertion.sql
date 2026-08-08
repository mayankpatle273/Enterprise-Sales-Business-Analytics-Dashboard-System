-- =============================================================================
-- Enterprise Sales & Business Analytics Data Insertion Script
-- Author: Data Analytics & Business Intelligence Team
-- Description: Population script providing multi-year transactional and master data.
-- =============================================================================

USE sales_analytics_db; -- Optional depending on environment

-- 1. INSERT REGIONS
INSERT INTO regions (region_id, region_name, country, headquarters) VALUES
(1, 'North America - East', 'USA', 'New York'),
(2, 'North America - West', 'USA', 'San Francisco'),
(3, 'North America - Central', 'USA', 'Chicago'),
(4, 'North America - South', 'USA', 'Austin'),
(5, 'International - Europe', 'UK', 'London');

-- 2. INSERT SALES REPS
INSERT INTO sales_reps (rep_id, first_name, last_name, email, phone, region_id, hire_date, status) VALUES
(1, 'Sarah', 'Jenkins', 'sarah.j@enterpriseanalytics.com', '+1-555-0101', 1, '2021-03-15', 'Active'),
(2, 'Michael', 'Chang', 'michael.c@enterpriseanalytics.com', '+1-555-0102', 2, '2020-06-01', 'Active'),
(3, 'David', 'Rossi', 'david.r@enterpriseanalytics.com', '+1-555-0103', 3, '2022-01-10', 'Active'),
(4, 'Emily', 'Watson', 'emily.w@enterpriseanalytics.com', '+1-555-0104', 4, '2019-11-20', 'Active'),
(5, 'James', 'Wilson', 'james.w@enterpriseanalytics.com', '+1-555-0105', 5, '2022-08-05', 'Active'),
(6, 'Priya', 'Sharma', 'priya.s@enterpriseanalytics.com', '+1-555-0106', 1, '2023-02-14', 'Active'),
(7, 'Alex', 'Martinez', 'alex.m@enterpriseanalytics.com', '+1-555-0107', 2, '2021-09-01', 'Active'),
(8, 'Jessica', 'Taylor', 'jessica.t@enterpriseanalytics.com', '+1-555-0108', 3, '2023-05-18', 'Active');

-- 3. INSERT PRODUCTS
INSERT INTO products (product_id, product_sku, product_name, category, sub_category, unit_cost, unit_price, stock_quantity, is_active) VALUES
(1, 'PROD-ELE-001', 'UltraBook Pro 15', 'Technology', 'Laptops & Computers', 850.00, 1499.99, 120, TRUE),
(2, 'PROD-ELE-002', 'CloudSync Wireless Earbuds', 'Technology', 'Audio Accessories', 35.00, 119.99, 450, TRUE),
(3, 'PROD-ELE-003', '4K Curved Monitor 32"', 'Technology', 'Displays', 240.00, 499.99, 200, TRUE),
(4, 'PROD-OFF-001', 'ErgoComfort Executive Chair', 'Furniture', 'Office Seating', 180.00, 429.99, 85, TRUE),
(5, 'PROD-OFF-002', 'Smart Motorized Standing Desk', 'Furniture', 'Desks & Workstations', 290.00, 699.99, 60, TRUE),
(6, 'PROD-OFF-003', 'Modular Acoustic Wall Panel', 'Furniture', 'Office Décor', 45.00, 129.99, 300, TRUE),
(7, 'PROD-SOFT-001', 'Enterprise ERP Suite (Annual)', 'Software & Services', 'Cloud Subscriptions', 1200.00, 3999.00, 9999, TRUE),
(8, 'PROD-SOFT-002', 'BI Data Analytics Pro License', 'Software & Services', 'Cloud Subscriptions', 150.00, 599.00, 9999, TRUE),
(9, 'PROD-SOFT-003', 'CyberShield Security Suite', 'Software & Services', 'Security Software', 300.00, 899.00, 9999, TRUE),
(10, 'PROD-ACC-001', 'USB-C Multi-Dock Station', 'Technology', 'Computer Accessories', 25.00, 89.99, 600, TRUE);

-- 4. INSERT CUSTOMERS
INSERT INTO customers (customer_id, customer_code, customer_name, customer_segment, contact_email, city, state, region_id, registration_date) VALUES
(1, 'CUST-ENT-001', 'Acme Corporation', 'Enterprise', 'procurement@acme.com', 'New York', 'NY', 1, '2023-01-15'),
(2, 'CUST-SMB-002', 'Apex Global Logistics', 'SMB', 'info@apexlogistics.com', 'Boston', 'MA', 1, '2023-03-22'),
(3, 'CUST-ENT-003', 'Nexus Tech Solutions', 'Enterprise', 'contact@nexustech.io', 'San Francisco', 'CA', 2, '2022-11-05'),
(4, 'CUST-GOV-004', 'State Department of Ed', 'Government', 'bids@state.gov', 'Sacramento', 'CA', 2, '2021-08-19'),
(5, 'CUST-SMB-005', 'Midwest Financial Group', 'SMB', 'accounts@midwestfin.com', 'Chicago', 'IL', 3, '2023-06-10'),
(6, 'CUST-ENT-006', 'Vanguard Health Systems', 'Enterprise', 'supply@vanguardhealth.org', 'Austin', 'TX', 4, '2022-04-12'),
(7, 'CUST-CON-007', 'Horizon Retail Group', 'Consumer', 'orders@horizonretail.com', 'Dallas', 'TX', 4, '2023-09-01'),
(8, 'CUST-ENT-008', 'EuroStar Holdings', 'Enterprise', 'procurement@eurostar.co.uk', 'London', 'UK', 5, '2023-02-28');

-- 5. INSERT QUARTERLY TARGETS FOR SALES REPS (2024 & 2025)
INSERT INTO targets (rep_id, target_year, target_quarter, target_revenue) VALUES
(1, 2024, 1, 150000.00), (1, 2024, 2, 160000.00), (1, 2024, 3, 170000.00), (1, 2024, 4, 190000.00),
(2, 2024, 1, 180000.00), (2, 2024, 2, 200000.00), (2, 2024, 3, 210000.00), (2, 2024, 4, 230000.00),
(3, 2024, 1, 130000.00), (3, 2024, 2, 140000.00), (3, 2024, 3, 145000.00), (3, 2024, 4, 160000.00),
(4, 2024, 1, 160000.00), (4, 2024, 2, 175000.00), (4, 2024, 3, 180000.00), (4, 2024, 4, 200000.00),
(5, 2024, 1, 140000.00), (5, 2024, 2, 150000.00), (5, 2024, 3, 155000.00), (5, 2024, 4, 175000.00),
(6, 2024, 1, 100000.00), (6, 2024, 2, 115000.00), (6, 2024, 3, 125000.00), (6, 2024, 4, 140000.00),
(7, 2024, 1, 120000.00), (7, 2024, 2, 130000.00), (7, 2024, 3, 135000.00), (7, 2024, 4, 150000.00),
(8, 2024, 1, 90000.00),  (8, 2024, 2, 105000.00), (8, 2024, 3, 110000.00), (8, 2024, 4, 125000.00),
-- 2025 Targets
(1, 2025, 1, 170000.00), (1, 2025, 2, 180000.00), (1, 2025, 3, 190000.00), (1, 2025, 4, 210000.00),
(2, 2025, 1, 200000.00), (2, 2025, 2, 220000.00), (2, 2025, 3, 230000.00), (2, 2025, 4, 260000.00),
(3, 2025, 1, 150000.00), (3, 2025, 2, 160000.00), (3, 2025, 3, 165000.00), (3, 2025, 4, 180000.00),
(4, 2025, 1, 180000.00), (4, 2025, 2, 195000.00), (4, 2025, 3, 200000.00), (4, 2025, 4, 225000.00);

-- 6. INSERT TRANSACTIONS DATA (2024 - 2026)
INSERT INTO sales_transactions (order_number, order_date, ship_date, customer_id, product_id, rep_id, region_id, sales_channel, quantity, unit_price, discount_percent, unit_cost, order_status) VALUES
('ORD-2024-1001', '2024-01-10', '2024-01-12', 1, 1, 1, 1, 'Direct B2B', 10, 1499.99, 5.00, 850.00, 'Completed'),
('ORD-2024-1002', '2024-01-14', '2024-01-16', 3, 7, 2, 2, 'Field Sales', 5, 3999.00, 10.00, 1200.00, 'Completed'),
('ORD-2024-1003', '2024-01-18', '2024-01-20', 5, 4, 3, 3, 'Online Store', 15, 429.99, 0.00, 180.00, 'Completed'),
('ORD-2024-1004', '2024-01-22', '2024-01-25', 6, 9, 4, 4, 'Direct B2B', 20, 899.00, 12.00, 300.00, 'Completed'),
('ORD-2024-1005', '2024-01-28', '2024-01-30', 8, 8, 5, 5, 'Field Sales', 12, 599.00, 5.00, 150.00, 'Completed'),

('ORD-2024-1006', '2024-02-05', '2024-02-08', 2, 2, 6, 1, 'Online Store', 50, 119.99, 8.00, 35.00, 'Completed'),
('ORD-2024-1007', '2024-02-12', '2024-02-15', 4, 5, 7, 2, 'Direct B2B', 8, 699.99, 0.00, 290.00, 'Completed'),
('ORD-2024-1008', '2024-02-18', '2024-02-21', 7, 3, 4, 4, 'Retail Partner', 15, 499.99, 5.00, 240.00, 'Completed'),
('ORD-2024-1009', '2024-02-25', '2024-02-27', 1, 7, 1, 1, 'Direct B2B', 10, 3999.00, 15.00, 1200.00, 'Completed'),
('ORD-2024-1010', '2024-03-02', '2024-03-05', 3, 1, 2, 2, 'Field Sales', 25, 1499.99, 7.50, 850.00, 'Completed'),

('ORD-2024-1011', '2024-03-10', '2024-03-13', 5, 8, 8, 3, 'Online Store', 30, 599.00, 10.00, 150.00, 'Completed'),
('ORD-2024-1012', '2024-03-19', '2024-03-22', 6, 5, 4, 4, 'Direct B2B', 12, 699.99, 5.00, 290.00, 'Completed'),
('ORD-2024-1013', '2024-04-04', '2024-04-06', 8, 9, 5, 5, 'Field Sales', 15, 899.00, 0.00, 300.00, 'Completed'),
('ORD-2024-1014', '2024-04-15', '2024-04-17', 2, 10, 6, 1, 'Online Store', 100, 89.99, 10.00, 25.00, 'Completed'),
('ORD-2024-1015', '2024-04-28', '2024-04-30', 4, 3, 7, 2, 'Retail Partner', 20, 499.99, 4.00, 240.00, 'Completed'),

('ORD-2024-1016', '2024-05-09', '2024-05-11', 1, 7, 1, 1, 'Direct B2B', 12, 3999.00, 8.00, 1200.00, 'Completed'),
('ORD-2024-1017', '2024-05-20', '2024-05-23', 3, 1, 2, 2, 'Field Sales', 18, 1499.99, 5.00, 850.00, 'Completed'),
('ORD-2024-1018', '2024-06-03', '2024-06-05', 7, 6, 4, 4, 'Retail Partner', 40, 129.99, 0.00, 45.00, 'Completed'),
('ORD-2024-1019', '2024-06-18', '2024-06-20', 5, 2, 3, 3, 'Online Store', 75, 119.99, 12.00, 35.00, 'Completed'),
('ORD-2024-1020', '2024-06-27', '2024-06-30', 6, 8, 4, 4, 'Direct B2B', 25, 599.00, 5.00, 150.00, 'Completed'),

-- 2025 TRANSACTIONS (EXPANDING SALES)
('ORD-2025-2001', '2025-01-08', '2025-01-10', 1, 7, 1, 1, 'Direct B2B', 20, 3999.00, 10.00, 1200.00, 'Completed'),
('ORD-2025-2002', '2025-01-15', '2025-01-18', 3, 1, 2, 2, 'Field Sales', 30, 1499.99, 6.00, 850.00, 'Completed'),
('ORD-2025-2003', '2025-01-24', '2025-01-27', 6, 9, 4, 4, 'Direct B2B', 25, 899.00, 5.00, 300.00, 'Completed'),
('ORD-2025-2004', '2025-02-02', '2025-02-05', 8, 8, 5, 5, 'Field Sales', 18, 599.00, 0.00, 150.00, 'Completed'),
('ORD-2025-2005', '2025-02-14', '2025-02-17', 2, 3, 6, 1, 'Online Store', 35, 499.99, 8.00, 240.00, 'Completed'),

('ORD-2025-2006', '2025-02-26', '2025-02-28', 4, 5, 7, 2, 'Direct B2B', 15, 699.99, 5.00, 290.00, 'Completed'),
('ORD-2025-2007', '2025-03-10', '2025-03-13', 5, 4, 3, 3, 'Retail Partner', 22, 429.99, 0.00, 180.00, 'Completed'),
('ORD-2025-2008', '2025-03-22', '2025-03-25', 7, 2, 4, 4, 'Online Store', 90, 119.99, 10.00, 35.00, 'Completed'),
('ORD-2025-2009', '2025-04-05', '2025-04-08', 1, 1, 1, 1, 'Direct B2B', 15, 1499.99, 5.00, 850.00, 'Completed'),
('ORD-2025-2010', '2025-04-18', '2025-04-20', 3, 7, 2, 2, 'Field Sales', 10, 3999.00, 12.00, 1200.00, 'Completed'),

('ORD-2025-2011', '2025-05-02', '2025-05-05', 6, 8, 4, 4, 'Direct B2B', 40, 599.00, 7.50, 150.00, 'Completed'),
('ORD-2025-2012', '2025-05-19', '2025-05-22', 8, 9, 5, 5, 'Field Sales', 20, 899.00, 5.00, 300.00, 'Completed'),
('ORD-2025-2013', '2025-06-08', '2025-06-11', 2, 10, 6, 1, 'Online Store', 150, 89.99, 15.00, 25.00, 'Completed'),
('ORD-2025-2014', '2025-06-25', '2025-06-28', 4, 5, 7, 2, 'Direct B2B', 20, 699.99, 10.00, 290.00, 'Completed'),
('ORD-2025-2015', '2025-07-11', '2025-07-14', 5, 3, 8, 3, 'Retail Partner', 28, 499.99, 0.00, 240.00, 'Completed');
