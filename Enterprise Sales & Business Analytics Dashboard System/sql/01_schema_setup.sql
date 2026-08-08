-- =============================================================================
-- Enterprise Sales & Business Analytics Database Schema
-- Author: Data Analytics & Business Intelligence Team
-- Description: DDL script creating normalized tables for multi-region sales analysis.
-- Compatibility: MySQL 8.0+, PostgreSQL 12+, MS SQL Server 2019+
-- =============================================================================

-- Drop tables if they exist (in reverse dependency order)
DROP TABLE IF EXISTS sales_transactions;
DROP TABLE IF EXISTS targets;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS sales_reps;
DROP TABLE IF EXISTS regions;

-- 1. REGIONS DIMENSION
CREATE TABLE regions (
    region_id INT PRIMARY KEY AUTO_INCREMENT,
    region_name VARCHAR(50) NOT NULL UNIQUE,
    country VARCHAR(50) NOT NULL DEFAULT 'USA',
    headquarters VARCHAR(50) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 2. SALES REPS DIMENSION
CREATE TABLE sales_reps (
    rep_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(20),
    region_id INT NOT NULL,
    hire_date DATE NOT NULL,
    status VARCHAR(20) DEFAULT 'Active' CHECK (status IN ('Active', 'On Leave', 'Terminated')),
    FOREIGN KEY (region_id) REFERENCES regions(region_id) ON DELETE RESTRICT
);

-- 3. PRODUCTS DIMENSION
CREATE TABLE products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_sku VARCHAR(30) UNIQUE NOT NULL,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50) NOT NULL,
    sub_category VARCHAR(50) NOT NULL,
    unit_cost DECIMAL(10, 2) NOT NULL CHECK (unit_cost >= 0),
    unit_price DECIMAL(10, 2) NOT NULL CHECK (unit_price >= unit_cost),
    stock_quantity INT DEFAULT 0,
    is_active BOOLEAN DEFAULT TRUE
);

-- 4. CUSTOMERS DIMENSION
CREATE TABLE customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_code VARCHAR(20) UNIQUE NOT NULL,
    customer_name VARCHAR(100) NOT NULL,
    customer_segment VARCHAR(30) NOT NULL CHECK (customer_segment IN ('Enterprise', 'SMB', 'Consumer', 'Government')),
    contact_email VARCHAR(100),
    city VARCHAR(50),
    state VARCHAR(50),
    region_id INT NOT NULL,
    registration_date DATE NOT NULL,
    FOREIGN KEY (region_id) REFERENCES regions(region_id) ON DELETE RESTRICT
);

-- 5. ANNUAL & QUARTERLY SALES TARGETS
CREATE TABLE targets (
    target_id INT PRIMARY KEY AUTO_INCREMENT,
    rep_id INT NOT NULL,
    target_year INT NOT NULL,
    target_quarter INT NOT NULL CHECK (target_quarter BETWEEN 1 AND 4),
    target_revenue DECIMAL(12, 2) NOT NULL,
    FOREIGN KEY (rep_id) REFERENCES sales_reps(rep_id) ON DELETE CASCADE,
    UNIQUE (rep_id, target_year, target_quarter)
);

-- 6. SALES TRANSACTIONS FACT TABLE
CREATE TABLE sales_transactions (
    transaction_id INT PRIMARY KEY AUTO_INCREMENT,
    order_number VARCHAR(30) UNIQUE NOT NULL,
    order_date DATE NOT NULL,
    ship_date DATE,
    customer_id INT NOT NULL,
    product_id INT NOT NULL,
    rep_id INT NOT NULL,
    region_id INT NOT NULL,
    sales_channel VARCHAR(30) NOT NULL CHECK (sales_channel IN ('Direct B2B', 'Online Store', 'Retail Partner', 'Field Sales')),
    quantity INT NOT NULL CHECK (quantity > 0),
    unit_price DECIMAL(10, 2) NOT NULL,
    discount_percent DECIMAL(5, 2) DEFAULT 0.00 CHECK (discount_percent BETWEEN 0 AND 100),
    total_gross_revenue DECIMAL(12, 2) GENERATED ALWAYS AS (quantity * unit_price) STORED,
    discount_amount DECIMAL(12, 2) GENERATED ALWAYS AS (quantity * unit_price * (discount_percent / 100)) STORED,
    net_revenue DECIMAL(12, 2) GENERATED ALWAYS AS ((quantity * unit_price) - (quantity * unit_price * (discount_percent / 100))) STORED,
    unit_cost DECIMAL(10, 2) NOT NULL,
    total_cost DECIMAL(12, 2) GENERATED ALWAYS AS (quantity * unit_cost) STORED,
    net_profit DECIMAL(12, 2) GENERATED ALWAYS AS (((quantity * unit_price) - (quantity * unit_price * (discount_percent / 100))) - (quantity * unit_cost)) STORED,
    order_status VARCHAR(20) DEFAULT 'Completed' CHECK (order_status IN ('Completed', 'Pending', 'Shipped', 'Cancelled', 'Returned')),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id),
    FOREIGN KEY (rep_id) REFERENCES sales_reps(rep_id),
    FOREIGN KEY (region_id) REFERENCES regions(region_id)
);

-- INDEXES FOR QUERY OPTIMIZATION
CREATE INDEX idx_transactions_order_date ON sales_transactions(order_date);
CREATE INDEX idx_transactions_customer ON sales_transactions(customer_id);
CREATE INDEX idx_transactions_product ON sales_transactions(product_id);
CREATE INDEX idx_transactions_rep ON sales_transactions(rep_id);
CREATE INDEX idx_transactions_region ON sales_transactions(region_id);
CREATE INDEX idx_transactions_channel ON sales_transactions(sales_channel);
