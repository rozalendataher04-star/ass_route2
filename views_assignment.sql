-- =====================================================
-- ASSIGNMENT: DATABASE VIEWS  (MySQL - hardware_store)
-- =====================================================
USE hardware_store;

-- 1. Total revenue by customer
CREATE VIEW vw_total_revenue_by_customer AS
SELECT c.name AS customer_name,
       SUM(o.amount) AS total_revenue
FROM customers c
JOIN orders o ON o.customer_id = c.customer_id
GROUP BY c.customer_id, c.name;

-- 2. Customers with at least 3 orders
CREATE VIEW vw_customers_with_3_plus_orders AS
SELECT c.name AS customer_name,
       COUNT(o.order_id) AS order_count
FROM customers c
JOIN orders o ON o.customer_id = c.customer_id
GROUP BY c.customer_id, c.name
HAVING COUNT(o.order_id) >= 3;

-- 3. Average order value per customer
CREATE VIEW vw_avg_order_value_by_customer AS
SELECT c.name AS customer_name,
       AVG(o.amount) AS average_amount
FROM customers c
JOIN orders o ON o.customer_id = c.customer_id
GROUP BY c.customer_id, c.name;

-- 4. Total revenue by product
CREATE VIEW vw_total_revenue_by_product AS
SELECT p.product_name,
       SUM(o.amount) AS total_revenue
FROM products p
JOIN orders o ON o.product_id = p.product_id
GROUP BY p.product_id, p.product_name;

-- 5. Total quantity sold by product
CREATE VIEW vw_total_quantity_sold_by_product AS
SELECT p.product_name,
       SUM(o.quantity) AS total_quantity_sold
FROM products p
JOIN orders o ON o.product_id = p.product_id
GROUP BY p.product_id, p.product_name;

-- 6. Number of orders per day
CREATE VIEW vw_orders_per_day AS
SELECT order_date,
       COUNT(order_id) AS order_count
FROM orders
GROUP BY order_date;

-- 7. Total sales per day
CREATE VIEW vw_daily_sales AS
SELECT order_date,
       SUM(amount) AS daily_sales_amount
FROM orders
GROUP BY order_date;

-- 8. Total payments by payment method
CREATE VIEW vw_payments_by_method AS
SELECT payment_method,
       SUM(payment_amount) AS total_collected
FROM payments
GROUP BY payment_method;

-- 9. Total payments per day
CREATE VIEW vw_payments_per_day AS
SELECT payment_date,
       SUM(payment_amount) AS total_payment_amount
FROM payments
GROUP BY payment_date;

-- 10. Shipment summary by carrier
CREATE VIEW vw_shipment_summary_by_carrier AS
SELECT carrier AS carrier_name,
       COUNT(shipment_id)  AS shipment_count,
       MIN(shipping_date)  AS first_shipping_date,
       MAX(shipping_date)  AS last_shipping_date
FROM shipments
GROUP BY carrier;

-- =====================================================
-- BONUS PROBLEMS
-- =====================================================

-- B1. Orders with shipping status
CREATE VIEW vw_orders_shipping_status AS
SELECT DISTINCT
       o.order_id,
       c.name AS customer_name,
       o.order_date,
       CASE WHEN s.order_id IS NULL THEN 'not_shipped'
            ELSE 'shipped'
       END AS shipped_status
FROM orders o
JOIN customers c ON c.customer_id = o.customer_id
LEFT JOIN shipments s ON s.order_id = o.order_id;

-- B2. Product price rank band
CREATE VIEW vw_product_price_band AS
SELECT product_name,
       price,
       CASE WHEN price < 50   THEN 'budget'
            WHEN price <= 200 THEN 'standard'
            ELSE 'premium'
       END AS price_band
FROM products;
