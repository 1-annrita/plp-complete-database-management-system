# 📌 Assignment Question

## Question 1: Build a Complete Database Management System

### 🎯 Objective:
-Design and implement a full-featured relational database using MySQL.

#### 🛒 Use Case: 
- E-commerce Store

#### Description
-This project simulates a small e-commerce system where customers place orders for products.

#### Entities included:

A. Customers – people who buy products
B. Products – items available for sale
C. Orders – customer purchase records
D. Order_Items – products included within each order

#### ⚙️ Database Schema

1. Customers Table
-Stores customer information (id, name, email, phone, status).
2. Products Table
-Stores product details (id, name, description, price, stock, availability).
3. Orders Table
-Stores orders made by customers (id, order status, date).
4. Order_Items Table
-Stores items belonging to an order (id, quantity, price).

#### 🔑 Constraints Used
1. Primary Keys – unique identifiers for each table (e.g., customer_id, product_id).

2.Foreign Keys – enforce relationships between tables (e.g., orders.customer_id → customers.customer_id).

3.NOT NULL – ensures required fields (e.g., customer name, product name, price).

4. UNIQUE – prevents duplicate emails in customers.

5. ENUM – restricts status values to valid options (e.g., pending, shipped).

#### 📊 Relationships

1. One-to-Many: One customer → many orders

Example: Customer Carol Mutua has 2 orders.

```
SELECT c.customer_id, c.first_name, c.last_name, o.order_id, o.order_date, o.status
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id;

```


2. One-to-Many: One order → many order items

Example: Order #1 has 2 products (Laptop + Headphones).

```
SELECT o.order_id, oi.order_item_id, p.product_name, oi.quantity, oi.price
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id;

```

✅ Sample Data Inserted

- 4 Customers (Carol, Alice, David, Eve)

- 4 Products (Laptop, Smartphone, Headphones, Monitor)

- 5 Orders (with different statuses: pending, shipped, delivered, cancelled)

- 5 Order Items (Order 1 contains 2 products)

#### 📂 Deliverables

- A single .sql file that includes:

    -->CREATE DATABASE

    -->CREATE TABLE with proper constraints

    -->Sample INSERT statements

    -->Example SELECT queries to demonstrate relationships