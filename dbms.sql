-- Assignment Question
-- Question 1: Build a Complete Database Management System

-- Objective:
-- Design and implement a full-featured relational database using MySQL.

-- USE CASE: 
-- E-commerce Store

-- Entities:
-- 1. Customers
-- 2. Products
-- 3. Orders
-- 4. Order_Items


-- -- Step 1: Delete database if it exists
DROP DATABASE ecommerce;

-- Step 2: Create Database
CREATE DATABASE ecommerce;

-- Step 3: Use Database
USE ecommerce;

-- Step 4: Create Tables

-- Table: Customers
CREATE TABLE customers (
customer_id INT AUTO_INCREMENT PRIMARY KEY,
first_name VARCHAR(100) NOT NULL,
last_name VARCHAR(100) NOT NULL,
email VARCHAR(255) NOT NULL UNIQUE,
phone VARCHAR(15),
status ENUM('active', 'inactive') DEFAULT 'active'
);

-- Table: Products
CREATE TABLE products (
product_id INT AUTO_INCREMENT PRIMARY KEY,
product_name VARCHAR(100) NOT NULL,
description TEXT,
price DECIMAL(10, 2) NOT NULL,
stock_quantity INT NOT NULL,
status ENUM('available', 'out_of_stock') DEFAULT 'available'
);

-- Table: Orders
CREATE TABLE orders (
order_id INT AUTO_INCREMENT PRIMARY KEY,
customer_id INT NOT NULL,
order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
status ENUM('pending', 'shipped', 'delivered', 'cancelled') DEFAULT 'pending',
FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

-- Table: Order_Items
CREATE TABLE order_items (
order_item_id INT AUTO_INCREMENT PRIMARY KEY,
order_id INT NOT NULL,
product_id INT NOT NULL,
quantity INT NOT NULL,
price DECIMAL(10, 2) NOT NULL,
FOREIGN KEY (order_id) REFERENCES orders(order_id),
FOREIGN KEY (product_id) REFERENCES products(product_id)
);

-- Step 5: Insert Sample Data

-- Insert into Customers
INSERT INTO customers (first_name, last_name, email, phone)
VALUES 
('Carol', 'Mutua', 'carol@example.com', '0700111222'),
('Alice', 'Wanjiku', 'alice@example.com', '0710333444'),
('David', 'Otieno', 'david@example.com', '0700222333'),
('Eve', 'Achieng', 'eve@example.com', '0700444555')
;

-- Insert into Products
INSERT INTO products (product_name, description, price, stock_quantity)
VALUES 
('Laptop', 'High performance laptop', 1200, 10),
('Smartphone', 'Latest model smartphone', 800, 20),
('Headphones', 'Noise-cancelling headphones', 150, 15),
('Monitor', '4K UHD Monitor', 400, 5)
;

-- Insert into Orders
INSERT INTO orders (customer_id, status)
VALUES
(1, 'pending'),
(1, 'shipped'),
(2, 'shipped'),
(3, 'delivered'),
(4, 'cancelled')
;

-- Insert into Order_Items
INSERT INTO order_items (order_id, product_id, quantity, price)
VALUES
(1, 1, 1, 1200),
(1, 3, 2, 300),
(2, 2, 1, 800),
(3, 1, 1, 1200),
(4, 4, 1, 400)
;


-- Step 6. Relationships 

-- 1. One-to-Many: One customer can have many orders.

SELECT c.customer_id, c.first_name, c.last_name, o.order_id, o.order_date, o.status
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id;
-- Analysis:
-- Customer 1 (Carol Mutua) has two orders
    -- Order 1 → pending
    -- Order 2 → shipped


-- 2. One-to-Many: One order can have many order items.
SELECT o.order_id, oi.order_item_id, p.product_name, oi.quantity, oi.price
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id;

-- Analysis:
-- Order 1 has two order items:
    -- Laptop (product_id 1)
    -- Headphones (product_id 3)