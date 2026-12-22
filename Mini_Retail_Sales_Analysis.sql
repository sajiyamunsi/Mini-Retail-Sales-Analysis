CREATE DATABASE IF NOT EXISTS Mini_Retail_Sales;
USE Mini_Retail_Sales;

CREATE TABLE IF NOT EXISTS sales (
    sale_id INT PRIMARY KEY,
    sale_date DATE,
    customer_name VARCHAR(100),
    city VARCHAR(50),
    product_name VARCHAR(100),
    category VARCHAR(50),
    quantity INT,
    unit_price DECIMAL(10,2),
    payment_method VARCHAR(30)
);

INSERT INTO sales VALUES
(1, '2026-01-05', 'Aarav', 'Pune', 'Laptop', 'Electronics', 1, 45000, 'UPI'),
(2, '2026-01-06', 'Diya', 'Mumbai', 'Headphones', 'Accessories', 2, 1500, 'Card'),
(3, '2026-01-07', 'Kabir', 'Pune', 'Office Chair', 'Furniture', 1, 5500, 'Cash'),
(4, '2026-01-08', 'Anaya', 'Nashik', 'Mobile', 'Electronics', 1, 25000, 'UPI'),
(5, '2026-01-10', 'Ishaan', 'Mumbai', 'Mouse', 'Accessories', 3, 500, 'Cash'),
(6, '2026-01-12', 'Sara', 'Delhi', 'Monitor', 'Electronics', 1, 12000, 'Card'),
(7, '2026-01-14', 'Vivaan', 'Pune', 'Keyboard', 'Accessories', 2, 800, 'UPI'),
(8, '2026-01-15', 'Myra', 'Nashik', 'Study Table', 'Furniture', 1, 7000, 'Card'),
(9, '2026-01-18', 'Arjun', 'Mumbai', 'Laptop', 'Electronics', 1, 45000, 'UPI'),
(10, '2026-01-20', 'Zara', 'Delhi', 'USB Drive', 'Accessories', 4, 600, 'Cash');

-- 1. View all sales
SELECT * FROM sales;

-- 2. Calculate total amount
SELECT sale_id, product_name, quantity, unit_price,
quantity * unit_price AS total_amount
FROM sales;

-- 3. Total revenue and quantity
SELECT SUM(quantity * unit_price) AS total_revenue,
SUM(quantity) AS total_quantity_sold
FROM sales;

-- 4. Category-wise revenue
SELECT category, SUM(quantity * unit_price) AS category_revenue
FROM sales
GROUP BY category
ORDER BY category_revenue DESC;

-- 5. City-wise revenue
SELECT city, SUM(quantity * unit_price) AS city_revenue
FROM sales
GROUP BY city
ORDER BY city_revenue DESC;

-- 6. Top 5 selling products
SELECT product_name, SUM(quantity) AS units_sold
FROM sales
GROUP BY product_name
ORDER BY units_sold DESC
LIMIT 5;

-- 7. Sales above 5000
SELECT sale_id, customer_name, product_name,
quantity * unit_price AS total_amount
FROM sales
WHERE quantity * unit_price > 5000
ORDER BY total_amount DESC;