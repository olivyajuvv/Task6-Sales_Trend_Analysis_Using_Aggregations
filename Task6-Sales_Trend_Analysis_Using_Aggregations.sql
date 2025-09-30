CREATE DATABASE sales_db;

USE sales_db;

CREATE TABLE online_sales (order_id INT NOT NULL, order_date DATE NOT NULL, amount DECIMAL(10,2) NOT NULL, product_id INT NOT NULL, PRIMARY KEY (order_id));

INSERT INTO online_sales (order_id, order_date, amount, product_id) VALUES (1, '2025-01-05', 100.50, 101), (2, '2025-01-15', 250.00, 102), (3, '2025-02-10', 175.75, 101), (4, '2025-03-12', 300.00, 103), (5, '2025-03-15', 150.25, 102), (6, '2025-04-01', 400.00, 104), (7, '2025-04-10', 220.50, 101);

SELECT * FROM online_sales;

SELECT 
    EXTRACT(YEAR FROM order_date) AS order_year,
    EXTRACT(MONTH FROM order_date) AS order_month
FROM online_sales
LIMIT 10;

SELECT 
    EXTRACT(YEAR FROM order_date) AS order_year,
    EXTRACT(MONTH FROM order_date) AS order_month,
    COUNT(*) AS total_orders
FROM online_sales
GROUP BY order_year, order_month
ORDER BY order_year, order_month;

SELECT 
    EXTRACT(YEAR FROM order_date) AS order_year,
    EXTRACT(MONTH FROM order_date) AS order_month,
    SUM(amount) AS total_revenue
FROM online_sales
GROUP BY order_year, order_month
ORDER BY order_year, order_month;

SELECT 
    EXTRACT(YEAR FROM order_date) AS order_year,
    EXTRACT(MONTH FROM order_date) AS order_month,
    COUNT(DISTINCT order_id) AS order_volume
FROM online_sales
GROUP BY order_year, order_month
ORDER BY order_year, order_month;

SELECT 
    EXTRACT(YEAR FROM order_date) AS order_year,
    EXTRACT(MONTH FROM order_date) AS order_month,
    SUM(amount) AS total_revenue,
    COUNT(DISTINCT order_id) AS order_volume
FROM online_sales
GROUP BY order_year, order_month
ORDER BY order_year, order_month;


