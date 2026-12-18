

USE ecommerce_analytics_db;
GO

-- 1. Create your project database
CREATE DATABASE ecommerce_analytics_db;

-- 2. Create Customers Table
CREATE TABLE customers (
    customer_id VARCHAR(50) PRIMARY KEY,
    customer_name VARCHAR(100),
    region VARCHAR(50),
    signup_date DATE
);

-- 3. Create Products Table
CREATE TABLE products (
    product_id VARCHAR(50) PRIMARY KEY,
    product_name VARCHAR(100),
    product_category VARCHAR(100),
    unit_price DECIMAL(10, 2)
);

-- 4. Create Order Items / Transactions Table
CREATE TABLE order_items (
    order_id VARCHAR(50),
    customer_id VARCHAR(50),
    product_id VARCHAR(50),
    quantity INT,
    unit_price DECIMAL(10, 2),
    discount_percentage DECIMAL(5, 2),
    order_date DATE,
    is_returned INT, -- 1 if returned, 0 if kept
    return_reason VARCHAR(255)
);