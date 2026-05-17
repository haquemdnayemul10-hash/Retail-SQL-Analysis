-- Create a table

CREATE DATABASE Super_Store;

USE Super_Store;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    country VARCHAR(50),
    signup_date DATE
);

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10,2)
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    product_id INT,
    quantity INT,
    order_date DATE,
    total_amount DECIMAL(10,2)
);
INSERT INTO customers VALUES
(1, 'John Smith', 'USA', '2024-01-10'),
(2, 'Emma Brown', 'UK', '2024-02-15'),
(3, 'Michael Lee', 'Canada', '2024-03-05'),
(4, 'Sarah Khan', 'Bangladesh', '2024-03-18'),
(5, 'David Wilson', 'USA', '2024-04-01');

select * FROM customers

INSERT INTO products VALUES
(101, 'Laptop', 'Electronics', 1200),
(102, 'Phone', 'Electronics', 800),
(103, 'Desk Chair', 'Furniture', 150),
(104, 'Monitor', 'Electronics', 300),
(105, 'Keyboard', 'Accessories', 50);

SELECT * FROM products

INSERT INTO orders VALUES
(1001, 1, 101, 1, '2025-01-05', 1200),
(1002, 2, 102, 2, '2025-01-10', 1600),
(1003, 1, 105, 3, '2025-01-12', 150),
(1004, 3, 103, 1, '2025-02-01', 150),
(1005, 4, 104, 2, '2025-02-10', 600),
(1006, 5, 101, 1, '2025-02-15', 1200),
(1007, 2, 105, 5, '2025-03-01', 250),
(1008, 1, 104, 1, '2025-03-05', 300);

SELECT * FROM orders
