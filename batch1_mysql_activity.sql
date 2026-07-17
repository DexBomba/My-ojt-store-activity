-- ============================================================
-- OJT Batch 1: MySQL Store Database Activity
-- Student: JOHN DEXTER P. OBUT
-- ============================================================

-- ============================================================
-- STEP 1-2: DATABASE SETUP
-- ============================================================

-- Drop the database if it already exists (for a clean run)
DROP DATABASE IF EXISTS ojt_store;

-- Create the new database
CREATE DATABASE ojt_store;

-- Use the new database
USE ojt_store;

-- Verify we are in the right database
SELECT DATABASE();


-- ============================================================
-- STEP 3-6: TABLE CREATION
-- ============================================================

-- STEP 3: Create customers table
CREATE TABLE customers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

DESCRIBE customers;

-- STEP 4: Create products table (with price and stock >= 0)
CREATE TABLE products (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    category VARCHAR(100) NOT NULL,
    price DECIMAL(10, 2) NOT NULL,
    stock INT NOT NULL DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CHECK (price >= 0),
    CHECK (stock >= 0)
);

DESCRIBE products;

-- STEP 5: Create orders table
CREATE TABLE orders (
    id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    status VARCHAR(50) DEFAULT 'Pending',
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (customer_id) REFERENCES customers(id)
);

DESCRIBE orders;

-- STEP 6: Create order_items table
CREATE TABLE order_items (
    id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    unit_price DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(id),
    FOREIGN KEY (product_id) REFERENCES products(id),
    CHECK (quantity > 0),
    CHECK (unit_price >= 0)
);

DESCRIBE order_items;


-- ============================================================
-- STEP 7-10: SAMPLE DATA
-- ============================================================

-- STEP 7: Insert at least 5 customers
INSERT INTO customers (first_name, last_name, email)
VALUES
    ('Juan', 'Dela Cruz', 'juan@example.com'),
    ('Maria', 'Santos', 'maria@example.com'),
    ('Pedro', 'Reyes', 'pedro@example.com'),
    ('Ana', 'Garcia', 'ana@example.com'),
    ('Carlo', 'Mendoza', 'carlo@example.com');

SELECT * FROM customers;

-- STEP 8: Insert at least 10 products
INSERT INTO products (name, category, price, stock)
VALUES
    ('Laptop', 'Electronics', 35000.00, 10),
    ('Keyboard', 'Electronics', 1200.00, 25),
    ('Mouse', 'Electronics', 700.00, 30),
    ('Monitor', 'Electronics', 8500.00, 8),
    ('Office Chair', 'Furniture', 4500.00, 12),
    ('Desk', 'Furniture', 6500.00, 5),
    ('Notebook', 'School Supplies', 50.00, 100),
    ('Ballpen', 'School Supplies', 15.00, 200),
    ('USB Cable', 'Accessories', 250.00, 40),
    ('Headphones', 'Accessories', 1800.00, 15);

SELECT * FROM products;

-- STEP 9: Insert at least 5 orders
INSERT INTO orders (customer_id, status)
VALUES
    (1, 'Completed'),
    (2, 'Pending'),
    (1, 'Completed'),
    (3, 'Pending'),
    (4, 'Cancelled');

SELECT * FROM orders;

-- STEP 10: Insert at least 10 order items
INSERT INTO order_items (order_id, product_id, quantity, unit_price)
VALUES
    (1, 1, 1, 35000.00),
    (1, 2, 1, 1200.00),
    (2, 3, 2, 700.00),
    (2, 9, 1, 250.00),
    (3, 4, 1, 8500.00),
    (3, 10, 1, 1800.00),
    (4, 5, 2, 4500.00),
    (4, 6, 1, 6500.00),
    (5, 7, 5, 50.00),
    (5, 8, 10, 15.00);

SELECT * FROM order_items;


-- ============================================================
-- STEP 11: CRUD - CREATE RECORDS
-- ============================================================

-- Add one new customer
INSERT INTO customers (first_name, last_name, email)
VALUES ('Mark', 'Flores', 'mark@example.com');

-- Add one new product
INSERT INTO products (name, category, price, stock)
VALUES ('webcam', 'Electronics', 2200.00, 10);


-- ============================================================
-- STEP 12: CRUD - READ RECORDS
-- ============================================================

SELECT * FROM products;
SELECT * FROM products WHERE id = 1;
SELECT * FROM products WHERE stock < 10;
SELECT * FROM products WHERE price > 500;
SELECT * FROM products WHERE category = 'Electronics';
SELECT * FROM products WHERE name LIKE 'phone%';
SELECT * FROM products ORDER BY price ASC;


-- ============================================================
-- STEP 13: CRUD - UPDATE RECORDS
-- ============================================================

-- Update a product price
UPDATE products SET price = 1500.00 WHERE id = 2;

-- Increase stock
UPDATE products SET stock = stock + 10 WHERE id = 2;

-- Decrease stock
UPDATE products SET stock = stock - 2 WHERE id = 2;

-- Update an order status
UPDATE orders SET status = 'Completed' WHERE id = 2;

-- Verify the changes
SELECT * FROM products WHERE id = 2;
SELECT * FROM orders WHERE id = 2;


-- ============================================================
-- STEP 14: CRUD - DELETE RECORDS
-- ============================================================

-- Check if customer 6 (Mark) has orders
SELECT * FROM orders WHERE customer_id = 6;

-- Check if product 11 (webcam) is used in order_items
SELECT * FROM order_items WHERE product_id = 11;

-- Delete only if they are not referenced (they shouldn't be)
DELETE FROM customers WHERE id = 6;
DELETE FROM products WHERE id = 11;


-- ============================================================
-- STEP 16-26: JOIN QUERIES
-- ============================================================

-- 16. Orders with customer names
SELECT orders.id AS order_id, customers.first_name, customers.last_name, orders.status, orders.order_date
FROM orders
INNER JOIN customers ON orders.customer_id = customers.id;

-- 17. Using table aliases
SELECT o.id AS order_id, c.first_name, c.last_name, o.status, o.order_date
FROM orders AS o
INNER JOIN customers AS c ON o.customer_id = c.id;

-- 18. Order items with product names
SELECT oi.id AS order_item_id, oi.order_id, p.name AS product_name, oi.quantity, oi.unit_price
FROM order_items AS oi
INNER JOIN products AS p ON oi.product_id = p.id;

-- 19. Join four tables
SELECT o.id AS order_id, CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
       p.name AS product_name, oi.quantity, oi.unit_price
FROM orders AS o
INNER JOIN customers AS c ON o.customer_id = c.id
INNER JOIN order_items AS oi ON o.id = oi.order_id
INNER JOIN products AS p ON oi.product_id = p.id;

-- 20. Calculate subtotal
SELECT o.id AS order_id, p.name AS product_name, oi.quantity, oi.unit_price,
       oi.quantity * oi.unit_price AS subtotal
FROM orders AS o
INNER JOIN order_items AS oi ON o.id = oi.order_id
INNER JOIN products AS p ON oi.product_id = p.id;

-- 21. Complete order summary
SELECT o.id AS order_id, CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
       p.name AS product_name, oi.quantity, oi.unit_price,
       oi.quantity * oi.unit_price AS subtotal, o.status, o.order_date
FROM orders AS o
INNER JOIN customers AS c ON o.customer_id = c.id
INNER JOIN order_items AS oi ON o.id = oi.order_id
INNER JOIN products AS p ON oi.product_id = p.id
ORDER BY o.id;

-- 22. Customer ID 1 orders
SELECT o.id AS order_id, CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
       o.status, o.order_date
FROM customers AS c
INNER JOIN orders AS o ON c.id = o.customer_id
WHERE c.id = 1;

-- 23. Products in order ID 1
SELECT o.id AS order_id, p.name AS product_name, oi.quantity, oi.unit_price,
       oi.quantity * oi.unit_price AS subtotal
FROM orders AS o
INNER JOIN order_items AS oi ON o.id = oi.order_id
INNER JOIN products AS p ON oi.product_id = p.id
WHERE o.id = 1;

-- 24. LEFT JOIN: All customers with orders (or NULL)
SELECT c.id AS customer_id, CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
       o.id AS order_id, o.status
FROM customers AS c
LEFT JOIN orders AS o ON c.id = o.customer_id;

-- 25. Customers without orders
SELECT c.id, CONCAT(c.first_name, ' ', c.last_name) AS customer_name
FROM customers AS c
LEFT JOIN orders AS o ON c.id = o.customer_id
WHERE o.id IS NULL;

-- 26. Products never ordered
SELECT p.id, p.name
FROM products AS p
LEFT JOIN order_items AS oi ON p.id = oi.product_id
WHERE oi.id IS NULL;


-- ============================================================
-- STEP 27-32: AGGREGATE & GROUP BY QUERIES
-- ============================================================

-- 27. Count records
SELECT COUNT(*) AS total_customers FROM customers;
SELECT COUNT(*) AS total_products FROM products;
SELECT COUNT(*) AS total_orders FROM orders;

-- 28. Product price statistics
SELECT AVG(price) AS average_price FROM products;
SELECT MAX(price) AS highest_price FROM products;
SELECT MIN(price) AS lowest_price FROM products;

-- 29. Total of each order
SELECT o.id AS order_id, SUM(oi.quantity * oi.unit_price) AS order_total
FROM orders AS o
INNER JOIN order_items AS oi ON o.id = oi.order_id
GROUP BY o.id;

-- 30. Customer spending
SELECT c.id AS customer_id, CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
       SUM(oi.quantity * oi.unit_price) AS total_spent
FROM customers AS c
INNER JOIN orders AS o ON c.id = o.customer_id
INNER JOIN order_items AS oi ON o.id = oi.order_id
GROUP BY c.id, c.first_name, c.last_name;

-- 31. Orders per customer (including zero)
SELECT c.id AS customer_id, CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
       COUNT(o.id) AS total_orders
FROM customers AS c
LEFT JOIN orders AS o ON c.id = o.customer_id
GROUP BY c.id, c.first_name, c.last_name;

-- 32. Total quantity sold per product
SELECT p.id AS product_id, p.name AS product_name,
       SUM(oi.quantity) AS total_quantity_sold
FROM products AS p
INNER JOIN order_items AS oi ON p.id = oi.product_id
GROUP BY p.id, p.name;

-- ============================================================
-- INDEPENDENT TASK ANSWERS
-- ============================================================

-- Task 1: Display completed orders with the customer name.
SELECT o.id AS order_id, 
       CONCAT(c.first_name, ' ', c.last_name) AS customer_name, 
       o.status, 
       o.order_date
FROM orders o
INNER JOIN customers c ON o.customer_id = c.id
WHERE o.status = 'Completed';

-- Task 2: Display all Electronics products that have been ordered.
SELECT DISTINCT p.id, p.name, p.category, p.price
FROM products p
INNER JOIN order_items oi ON p.id = oi.product_id
WHERE p.category = 'Electronics';

-- Task 3: Display customers who have spent more than PHP 5,000.
SELECT c.id AS customer_id,
       CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
       SUM(oi.quantity * oi.unit_price) AS total_spent
FROM customers c
INNER JOIN orders o ON c.id = o.customer_id
INNER JOIN order_items oi ON o.id = oi.order_id
GROUP BY c.id, c.first_name, c.last_name
HAVING total_spent > 5000;

-- Task 4: Display orders with a total value greater than PHP 10,000.
SELECT o.id AS order_id,
       SUM(oi.quantity * oi.unit_price) AS order_total
FROM orders o
INNER JOIN order_items oi ON o.id = oi.order_id
GROUP BY o.id
HAVING order_total > 10000;

-- Task 5: Display the three most expensive products.
SELECT id, name, category, price
FROM products
ORDER BY price DESC
LIMIT 3;

-- Task 6: Display the product with the highest total quantity sold.
SELECT p.id, p.name, SUM(oi.quantity) AS total_quantity_sold
FROM products p
INNER JOIN order_items oi ON p.id = oi.product_id
GROUP BY p.id, p.name
ORDER BY total_quantity_sold DESC
LIMIT 1;

-- Task 7: Display customers who have never made an order.
SELECT c.id, CONCAT(c.first_name, ' ', c.last_name) AS customer_name
FROM customers c
LEFT JOIN orders o ON c.id = o.customer_id
WHERE o.id IS NULL;

-- Task 8: Display products that have never been ordered.
SELECT p.id, p.name, p.category
FROM products p
LEFT JOIN order_items oi ON p.id = oi.product_id
WHERE oi.id IS NULL;

-- Task 9: Display the total sales for completed orders only.
SELECT SUM(oi.quantity * oi.unit_price) AS total_sales_completed
FROM orders o
INNER JOIN order_items oi ON o.id = oi.order_id
WHERE o.status = 'Completed';

-- Task 10: Display the number of distinct products included in each order.
SELECT order_id, COUNT(DISTINCT product_id) AS distinct_product_count
FROM order_items
GROUP BY order_id;

-- ============================================================
-- END OF FILE
-- ============================================================
