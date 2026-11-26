CREATE DATABASE ecommerce_analytics;
USE ecommerce_analytics;
SELECT DATABASE();
CREATE TABLE customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(15),
    city VARCHAR(50),
    state VARCHAR(50),
    signup_date DATE
);
SHOW TABLES;
DESCRIBE customers;
INSERT INTO customers
(first_name, last_name, email, phone, city, state, signup_date)
VALUES
('Rahul', 'Sharma', 'rahul@gmail.com', '9876543210', 'Hyderabad', 'Telangana', '2026-01-05'),
('Priya', 'Reddy', 'priya@gmail.com', '9876543211', 'Bangalore', 'Karnataka', '2026-01-08'),
('Arjun', 'Kumar', 'arjun@gmail.com', '9876543212', 'Chennai', 'Tamil Nadu', '2026-01-10'),
('Sneha', 'Patel', 'sneha@gmail.com', '9876543213', 'Mumbai', 'Maharashtra', '2026-01-12'),
('Kiran', 'Rao', 'kiran@gmail.com', '9876543214', 'Hyderabad', 'Telangana', '2026-01-15'),
('Ananya', 'Gupta', 'ananya@gmail.com', '9876543215', 'Delhi', 'Delhi', '2026-01-18'),
('Vikram', 'Singh', 'vikram@gmail.com', '9876543216', 'Pune', 'Maharashtra', '2026-01-20'),
('Divya', 'Nair', 'divya@gmail.com', '9876543217', 'Kochi', 'Kerala', '2026-01-22'),
('Rohit', 'Verma', 'rohit@gmail.com', '9876543218', 'Bangalore', 'Karnataka', '2026-01-25'),
('Meena', 'Reddy', 'meena@gmail.com', '9876543219', 'Vizag', 'Andhra Pradesh', '2026-01-28'),
('Suresh', 'Kumar', 'suresh@gmail.com', '9876543220', 'Chennai', 'Tamil Nadu', '2026-02-01'),
('Pooja', 'Shah', 'pooja@gmail.com', '9876543221', 'Mumbai', 'Maharashtra', '2026-02-03'),
('Amit', 'Joshi', 'amit@gmail.com', '9876543222', 'Pune', 'Maharashtra', '2026-02-05'),
('Neha', 'Das', 'neha@gmail.com', '9876543223', 'Kolkata', 'West Bengal', '2026-02-08'),
('Manoj', 'Reddy', 'manoj@gmail.com', '9876543224', 'Hyderabad', 'Telangana', '2026-02-10'),
('Kavya', 'Iyer', 'kavya@gmail.com', '9876543225', 'Bangalore', 'Karnataka', '2026-02-12'),
('Ajay', 'Mehta', 'ajay@gmail.com', '9876543226', 'Delhi', 'Delhi', '2026-02-15'),
('Swathi', 'Rao', 'swathi@gmail.com', '9876543227', 'Vizag', 'Andhra Pradesh', '2026-02-18'),
('Nikhil', 'Bose', 'nikhil@gmail.com', '9876543228', 'Kolkata', 'West Bengal', '2026-02-20'),
('Harsha', 'Reddy', 'harsha@gmail.com', '9876543229', 'Hyderabad', 'Telangana', '2026-02-22');
SELECT * FROM customers;
SELECT COUNT(*) AS total_customers
FROM customers;
SELECT *
FROM customers
WHERE city = 'Hyderabad';
SELECT *
FROM customers
WHERE signup_date > '2026-02-01';
SELECT
    city,
    COUNT(*) AS total_customers
FROM customers
GROUP BY city
ORDER BY total_customers DESC;
CREATE TABLE categories (
    category_id INT AUTO_INCREMENT PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL UNIQUE,
    description VARCHAR(255)
);
INSERT INTO categories
(category_name, description)
VALUES
('Electronics', 'Electronic devices and gadgets'),
('Clothing', 'Men and women fashion products'),
('Furniture', 'Home and office furniture'),
('Books', 'Educational and general books'),
('Accessories', 'Mobile and computer accessories');
SELECT * FROM categories;
DESCRIBE categories;
SELECT category_name
FROM categories;
SELECT *
FROM categories
WHERE category_name LIKE '%o%';
SELECT COUNT(*) AS total_categories
FROM categories;
CREATE TABLE products (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category_id INT,
    price DECIMAL(10,2),
    stock_quantity INT,
    FOREIGN KEY (category_id)
        REFERENCES categories(category_id)
);
DESCRIBE products;
INSERT INTO products
(product_name, category_id, price, stock_quantity)
VALUES
('Laptop', 1, 55000.00, 25),
('Smartphone', 1, 25000.00, 40),
('Headphones', 1, 1500.00, 60),
('Smart Watch', 1, 3500.00, 30),
('Bluetooth Speaker', 1, 2200.00, 45),

('Men T-Shirt', 2, 799.00, 100),
('Women Kurti', 2, 1299.00, 70),
('Jeans', 2, 1499.00, 80),
('Jacket', 2, 2499.00, 35),
('Formal Shirt', 2, 1199.00, 50),

('Office Chair', 3, 6500.00, 15),
('Dining Table', 3, 12000.00, 10),
('Bookshelf', 3, 4500.00, 20),
('Study Table', 3, 5500.00, 18),

('SQL Beginner Book', 4, 499.00, 100),
('Python Programming Book', 4, 699.00, 75),
('Data Analytics Book', 4, 599.00, 60),

('Wireless Mouse', 5, 599.00, 90),
('Keyboard', 5, 999.00, 65),
('USB Cable', 5, 199.00, 120);
SELECT * FROM products;
SELECT COUNT(*) AS total_products
FROM products;
SELECT
    p.product_name,
    c.category_name,
    p.price
FROM products p
JOIN categories c
    ON p.category_id = c.category_id;
    CREATE TABLE orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    order_status VARCHAR(30),
    total_amount DECIMAL(10,2),
    FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id)
);
DESCRIBE orders;
INSERT INTO orders
(customer_id, order_date, order_status, total_amount)
VALUES
(1, '2026-01-05', 'Delivered', 55000.00),
(2, '2026-01-08', 'Delivered', 25000.00),
(3, '2026-01-12', 'Pending', 3500.00),
(4, '2026-01-15', 'Delivered', 12000.00),
(5, '2026-01-18', 'Cancelled', 1500.00),
(6, '2026-02-02', 'Delivered', 6500.00),
(7, '2026-02-05', 'Delivered', 2499.00),
(8, '2026-02-09', 'Pending', 4500.00),
(9, '2026-02-12', 'Delivered', 699.00),
(10, '2026-02-18', 'Delivered', 999.00),
(11, '2026-03-01', 'Delivered', 25000.00),
(12, '2026-03-04', 'Cancelled', 799.00),
(13, '2026-03-08', 'Delivered', 12000.00),
(14, '2026-03-12', 'Pending', 5500.00),
(15, '2026-03-16', 'Delivered', 599.00),
(16, '2026-04-02', 'Delivered', 3500.00),
(17, '2026-04-06', 'Delivered', 1499.00),
(18, '2026-04-10', 'Pending', 2200.00),
(19, '2026-04-15', 'Delivered', 1199.00),
(20, '2026-04-20', 'Delivered', 599.00);
SELECT * FROM orders;
SELECT COUNT(*) AS total_orders
FROM orders;
SELECT
    order_status,
    COUNT(*) AS total_orders
FROM orders
GROUP BY order_status;
CREATE TABLE order_items (
    order_item_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    unit_price DECIMAL(10,2),
    subtotal DECIMAL(10,2),
    FOREIGN KEY (order_id)
        REFERENCES orders(order_id),
    FOREIGN KEY (product_id)
        REFERENCES products(product_id)
);
DESCRIBE order_items;
INSERT INTO order_items
(order_id, product_id, quantity, unit_price, subtotal)
VALUES
(1, 1, 1, 55000, 55000),
(1, 3, 2, 1500, 3000),
(2, 2, 1, 25000, 25000),
(3, 4, 1, 3500, 3500),
(4, 12, 1, 12000, 12000),
(5, 3, 1, 1500, 1500),
(6, 11, 1, 6500, 6500),
(7, 9, 1, 2499, 2499),
(8, 13, 1, 4500, 4500),
(9, 16, 1, 699, 699),
(10, 19, 1, 999, 999),
(11, 2, 1, 25000, 25000),
(12, 6, 1, 799, 799),
(13, 12, 1, 12000, 12000),
(14, 14, 1, 5500, 5500),
(15, 17, 1, 599, 599),
(16, 4, 1, 3500, 3500),
(17, 8, 1, 1499, 1499),
(18, 5, 1, 2200, 2200),
(19, 10, 1, 1199, 1199),
(20, 17, 1, 599, 599);
SELECT * FROM order_items;
SELECT COUNT(*) AS total_order_items
FROM order_items;
SELECT
    o.order_id,
    p.product_name,
    oi.quantity,
    oi.unit_price,
    oi.subtotal
FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id
JOIN products p
    ON oi.product_id = p.product_id;
    CREATE TABLE payments (
    payment_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT,
    payment_date DATE,
    payment_method VARCHAR(50),
    payment_status VARCHAR(30),
    amount DECIMAL(10,2),
    FOREIGN KEY (order_id)
        REFERENCES orders(order_id)
);
DESCRIBE payments;
INSERT INTO payments
(order_id, payment_date, payment_method, payment_status, amount)
VALUES
(1, '2026-01-05', 'UPI', 'Success', 55000),
(2, '2026-01-08', 'Credit Card', 'Success', 25000),
(3, '2026-01-12', 'UPI', 'Pending', 3500),
(4, '2026-01-15', 'Debit Card', 'Success', 12000),
(5, '2026-01-18', 'UPI', 'Failed', 1500),
(6, '2026-02-02', 'Net Banking', 'Success', 6500),
(7, '2026-02-05', 'UPI', 'Success', 2499),
(8, '2026-02-09', 'Credit Card', 'Pending', 4500),
(9, '2026-02-12', 'UPI', 'Success', 699),
(10, '2026-02-18', 'Debit Card', 'Success', 999),
(11, '2026-03-01', 'Credit Card', 'Success', 25000),
(12, '2026-03-04', 'UPI', 'Failed', 799),
(13, '2026-03-08', 'Net Banking', 'Success', 12000),
(14, '2026-03-12', 'UPI', 'Pending', 5500),
(15, '2026-03-16', 'Debit Card', 'Success', 599),
(16, '2026-04-02', 'UPI', 'Success', 3500),
(17, '2026-04-06', 'Credit Card', 'Success', 1499),
(18, '2026-04-10', 'UPI', 'Pending', 2200),
(19, '2026-04-15', 'Debit Card', 'Success', 1199),
(20, '2026-04-20', 'UPI', 'Success', 599);
SELECT * FROM payments;
SELECT COUNT(*) AS total_payments
FROM payments;
SELECT
    payment_method,
    SUM(amount) AS total_amount
FROM payments
WHERE payment_status = 'Success'
GROUP BY payment_method
ORDER BY total_amount DESC;
CREATE TABLE returns (
    return_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT,
    product_id INT,
    return_date DATE,
    return_reason VARCHAR(255),
    refund_amount DECIMAL(10,2),
    return_status VARCHAR(30),
    FOREIGN KEY (order_id)
        REFERENCES orders(order_id),
    FOREIGN KEY (product_id)
        REFERENCES products(product_id)
);
DESCRIBE returns;
INSERT INTO returns
(order_id, product_id, return_date, return_reason, refund_amount, return_status)
VALUES
(1, 1, '2026-01-10', 'Product damaged', 55000, 'Approved'),
(5, 3, '2026-01-22', 'Wrong product', 1500, 'Approved'),
(7, 9, '2026-02-10', 'Size issue', 2499, 'Approved'),
(9, 16, '2026-02-15', 'Not as described', 699, 'Pending'),
(12, 6, '2026-03-08', 'Quality issue', 799, 'Approved'),
(15, 17, '2026-03-20', 'Product defective', 599, 'Rejected'),
(18, 5, '2026-04-15', 'Damaged packaging', 2200, 'Pending'),
(20, 17, '2026-04-25', 'Wrong item delivered', 599, 'Approved');
SELECT * FROM returns;
SELECT COUNT(*) AS total_returns
FROM returns;
SELECT
    return_status,
    COUNT(*) AS total_returns,
    SUM(refund_amount) AS total_refund
FROM returns
GROUP BY return_status
ORDER BY total_returns DESC;
SELECT COUNT(*) AS total_customers FROM customers;
SELECT COUNT(*) AS total_categories FROM categories;
SELECT COUNT(*) AS total_products FROM products;
SELECT COUNT(*) AS total_orders FROM orders;
SELECT COUNT(*) AS total_order_items FROM order_items;
SELECT COUNT(*) AS total_payments FROM payments;
SELECT COUNT(*) AS total_returns FROM returns;
SELECT
    SUM(total_amount) AS total_revenue
FROM orders
WHERE order_status = 'Delivered';

SELECT
    COUNT(*) AS delivered_orders
FROM orders
WHERE order_status = 'Delivered';

SELECT
    order_status,
    COUNT(*) AS total_orders,
    SUM(total_amount) AS total_revenue
FROM orders
GROUP BY order_status
ORDER BY total_revenue DESC;

SELECT
    c.customer_id,
    c.first_name,
    c.city,
    SUM(o.total_amount) AS total_spending
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
WHERE o.order_status = 'Delivered'
GROUP BY
    c.customer_id,
    c.first_name,
    c.city
ORDER BY total_spending DESC;

SELECT
    p.product_id,
    p.product_name,
    SUM(oi.quantity) AS total_quantity_sold
FROM products p
JOIN order_items oi
    ON p.product_id = oi.product_id
GROUP BY
    p.product_id,
    p.product_name
ORDER BY total_quantity_sold DESC
LIMIT 5;

SELECT
    c.category_name,
    SUM(oi.subtotal) AS total_revenue
FROM categories c
JOIN products p
    ON c.category_id = p.category_id
JOIN order_items oi
    ON p.product_id = oi.product_id
GROUP BY c.category_name
ORDER BY total_revenue DESC;

SELECT
    MONTH(order_date) AS month_number,
    MONTHNAME(order_date) AS month_name,
    SUM(total_amount) AS monthly_revenue
FROM orders
WHERE order_status = 'Delivered'
GROUP BY
    MONTH(order_date),
    MONTHNAME(order_date)
ORDER BY month_number;

SELECT
    c.city,
    SUM(o.total_amount) AS total_revenue,
    COUNT(o.order_id) AS total_orders
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
WHERE o.order_status = 'Delivered'
GROUP BY c.city
ORDER BY total_revenue DESC;

SELECT
    COUNT(order_id) AS total_orders,
    SUM(total_amount) AS total_revenue,
    AVG(total_amount) AS average_order_value
FROM orders
WHERE order_status = 'Delivered';

SELECT
    c.customer_id,
    c.first_name,
    COUNT(o.order_id) AS total_orders
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY
    c.customer_id,
    c.first_name
HAVING COUNT(o.order_id) > 1
ORDER BY total_orders DESC;

SELECT
    payment_method,
    COUNT(*) AS total_transactions,
    SUM(amount) AS total_amount
FROM payments
GROUP BY payment_method
ORDER BY total_transactions DESC;

SELECT
    payment_status,
    COUNT(*) AS total_transactions,
    SUM(amount) AS total_amount
FROM payments
WHERE payment_status = 'Success'
GROUP BY payment_status;

SELECT
    return_status,
    COUNT(*) AS total_returns,
    SUM(refund_amount) AS total_refund
FROM returns
GROUP BY return_status
ORDER BY total_returns DESC;

SELECT
    p.product_name,
    COUNT(r.return_id) AS total_returns,
    SUM(r.refund_amount) AS total_refund
FROM products p
JOIN returns r
    ON p.product_id = r.product_id
GROUP BY
    p.product_id,
    p.product_name
ORDER BY total_returns DESC;

SELECT
    p.product_name,
    SUM(oi.quantity) AS total_quantity_sold,
    SUM(oi.subtotal) AS total_revenue
FROM products p
JOIN order_items oi
    ON p.product_id = oi.product_id
GROUP BY
    p.product_id,
    p.product_name
ORDER BY total_revenue DESC
LIMIT 10;

SELECT
    c.customer_id,
    c.first_name,
    SUM(o.total_amount) AS total_spending,
    RANK() OVER (
        ORDER BY SUM(o.total_amount) DESC
    ) AS customer_rank
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
WHERE o.order_status = 'Delivered'
GROUP BY
    c.customer_id,
    c.first_name;
    
    WITH customer_spending AS (
    SELECT
        c.customer_id,
        c.first_name,
        SUM(o.total_amount) AS total_spending
    FROM customers c
    JOIN orders o
        ON c.customer_id = o.customer_id
    WHERE o.order_status = 'Delivered'
    GROUP BY
        c.customer_id,
        c.first_name
)
SELECT *
FROM customer_spending
WHERE total_spending > (
    SELECT AVG(total_spending)
    FROM customer_spending
)
ORDER BY total_spending DESC;

SELECT
    product_name,
    price
FROM products
WHERE price > (
    SELECT AVG(price)
    FROM products
)
ORDER BY price DESC;

SELECT
    order_date,
    order_id,
    total_amount,
    SUM(total_amount) OVER (
        ORDER BY order_date, order_id
    ) AS running_revenue
FROM orders
WHERE order_status = 'Delivered';

SELECT
    (SELECT COUNT(*) FROM customers) AS total_customers,

    (SELECT COUNT(*) FROM orders) AS total_orders,

    (SELECT COUNT(*)
     FROM orders
     WHERE order_status = 'Delivered') AS delivered_orders,

    (SELECT SUM(total_amount)
     FROM orders
     WHERE order_status = 'Delivered') AS total_revenue,

    (SELECT AVG(total_amount)
     FROM orders
     WHERE order_status = 'Delivered') AS average_order_value,

    (SELECT COUNT(*) FROM returns) AS total_returns,

    (SELECT SUM(refund_amount)
     FROM returns
     WHERE return_status = 'Approved') AS approved_refunds;
     
     SELECT
    o.order_id,
    o.total_amount AS recorded_total,
    SUM(oi.subtotal) AS calculated_total
FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY o.order_id, o.total_amount
HAVING o.total_amount <> SUM(oi.subtotal);

UPDATE orders
SET total_amount = 58000
WHERE order_id = 1;

SELECT
    o.order_id,
    o.total_amount AS recorded_total,
    SUM(oi.subtotal) AS calculated_total
FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY o.order_id, o.total_amount
HAVING o.total_amount <> SUM(oi.subtotal);

SELECT
    o.order_id,
    o.total_amount AS order_amount,
    p.amount AS payment_amount,
    p.payment_status
FROM orders o
JOIN payments p
    ON o.order_id = p.order_id
WHERE o.total_amount <> p.amount;

UPDATE payments
SET amount = 58000
WHERE order_id = 1
AND payment_status = 'Success';

SELECT
    o.order_id,
    o.total_amount,
    p.amount,
    p.payment_status
FROM orders o
JOIN payments p
    ON o.order_id = p.order_id
WHERE o.order_id = 1;

SELECT
    COUNT(*) AS payment_mismatches
FROM orders o
JOIN payments p
    ON o.order_id = p.order_id
WHERE p.payment_status = 'Success'
AND o.total_amount <> p.amount;

