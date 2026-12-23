create database bharath;
use bharath

CREATE TABLE customers (
    customer_id VARCHAR(20) PRIMARY KEY,
    customer_name VARCHAR(100),
    email VARCHAR(150),
    phone VARCHAR(30),
    city VARCHAR(100),
    state VARCHAR(100),
    region VARCHAR(20),
    gender VARCHAR(30),
    signup_date DATE,
    loyalty_tier VARCHAR(30)
);

CREATE TABLE products (
    product_id VARCHAR(20) PRIMARY KEY,
    product_name VARCHAR(150),
    category VARCHAR(100),
    subcategory VARCHAR(100),
    brand VARCHAR(100),
    mrp DECIMAL(12,2),
    unit_cost DECIMAL(12,2),
    product_status VARCHAR(30)
);

CREATE TABLE orders (
    order_id VARCHAR(20) PRIMARY KEY,
    order_datetime DATETIME,
    customer_id VARCHAR(20),
    shipping_city VARCHAR(100),
    shipping_state VARCHAR(100),
    region VARCHAR(20),
    order_status VARCHAR(30),
    sales_channel VARCHAR(30),
    payment_method VARCHAR(50),
    promised_delivery_date DATE,
    actual_delivery_date DATE,
    FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id)
);

CREATE TABLE order_items (
    order_item_id VARCHAR(30) PRIMARY KEY,
    order_id VARCHAR(20),
    product_id VARCHAR(20),
    quantity INT,
    unit_selling_price DECIMAL(12,2),
    discount_percent DECIMAL(5,2),
    discount_amount DECIMAL(12,2),
    line_revenue DECIMAL(12,2),
    line_cost DECIMAL(12,2),
    FOREIGN KEY (order_id)
        REFERENCES orders(order_id),
    FOREIGN KEY (product_id)
        REFERENCES products(product_id)
);

CREATE TABLE payments (
    payment_id VARCHAR(20) PRIMARY KEY,
    order_id VARCHAR(20),
    payment_method VARCHAR(50),
    payment_amount DECIMAL(12,2),
    payment_status VARCHAR(30),
    payment_datetime DATETIME,
    FOREIGN KEY (order_id)
        REFERENCES orders(order_id)
);

CREATE TABLE returns (
    return_id VARCHAR(20) PRIMARY KEY,
    order_id VARCHAR(20),
    return_requested_date DATE,
    return_received_date DATE,
    return_reason VARCHAR(100),
    refund_amount DECIMAL(12,2),
    refund_status VARCHAR(30),
    FOREIGN KEY (order_id)
        REFERENCES orders(order_id)
);

-- Validate our imported data

SELECT COUNT(*) FROM customers;

SELECT COUNT(*) FROM products;

SELECT COUNT(*) FROM orders;

SELECT COUNT(*) FROM order_items;

SELECT COUNT(*) FROM payments;

SELECT COUNT(*) FROM returns;


SELECT customer_id, COUNT(*)
FROM customers
GROUP BY customer_id
HAVING COUNT(*) > 1;

SELECT order_id, COUNT(*)
FROM orders
GROUP BY order_id
HAVING COUNT(*) > 1;

SELECT order_item_id, COUNT(*)
FROM order_items
GROUP BY order_item_id
HAVING COUNT(*) > 1;

-- Business analysis

-- 1. Monthly revenue analysis
-- How is revenue changing month by month?

SELECT
    DATE_FORMAT(o.order_datetime, '%Y-%m') AS month,
    ROUND(SUM(oi.line_revenue), 2) AS revenue
FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id
WHERE LOWER(TRIM(o.order_status)) = 'delivered'
GROUP BY DATE_FORMAT(o.order_datetime, '%Y-%m')
ORDER BY month;

-- 2. Top 10 products by revenue
-- Which products generate the highest revenue?

SELECT
    p.product_id,
    p.product_name,
    p.category,
    SUM(oi.quantity) AS units_sold,
    ROUND(SUM(oi.line_revenue), 2) AS revenue
FROM products p
JOIN order_items oi
    ON p.product_id = oi.product_id
JOIN orders o
    ON oi.order_id = o.order_id
WHERE LOWER(TRIM(o.order_status)) = 'delivered'
  AND oi.quantity > 0
  AND oi.unit_selling_price > 0
GROUP BY
    p.product_id,
    p.product_name,
    p.category
ORDER BY revenue DESC
LIMIT 10;

-- 3. Category-wise profitability
-- Which categories generate the highest profit?

SELECT
    p.category,
    ROUND(SUM(oi.line_revenue), 2) AS revenue,
    ROUND(SUM(oi.line_cost), 2) AS cost,
    ROUND(
        SUM(oi.line_revenue - oi.line_cost), 2
    ) AS profit,
    ROUND(
        100 * SUM(oi.line_revenue - oi.line_cost)
        / NULLIF(SUM(oi.line_revenue), 0), 2
    ) AS profit_margin
FROM products p
JOIN order_items oi
    ON p.product_id = oi.product_id
JOIN orders o
    ON oi.order_id = o.order_id
WHERE LOWER(TRIM(o.order_status)) = 'delivered'
GROUP BY p.category
ORDER BY profit DESC;

-- 4. Regional sales performance
-- Which region performs best?

SELECT
    o.region,
    COUNT(DISTINCT o.order_id) AS total_orders,
    ROUND(SUM(oi.line_revenue), 2) AS revenue,
    ROUND(SUM(oi.line_revenue - oi.line_cost), 2) AS profit
FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id
WHERE LOWER(TRIM(o.order_status)) = 'delivered'
GROUP BY o.region
ORDER BY revenue DESC;

-- 5. Loyalty tier analysis
-- Which loyalty segment contributes the most revenue?

SELECT
    c.loyalty_tier,
    COUNT(DISTINCT c.customer_id) AS customers,
    COUNT(DISTINCT o.order_id) AS orders,
    ROUND(SUM(oi.line_revenue), 2) AS revenue
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
JOIN order_items oi
    ON o.order_id = oi.order_id
WHERE LOWER(TRIM(o.order_status)) = 'delivered'
GROUP BY c.loyalty_tier
ORDER BY revenue DESC;

-- 6. Average order value
-- What is the average revenue generated per delivered order?

WITH order_revenue AS (
    SELECT
        o.order_id,
        SUM(oi.line_revenue) AS revenue
    FROM orders o
    JOIN order_items oi
        ON o.order_id = oi.order_id
    WHERE LOWER(TRIM(o.order_status)) = 'delivered'
    GROUP BY o.order_id
)
SELECT
    COUNT(*) AS delivered_orders,
    ROUND(SUM(revenue), 2) AS total_revenue,
    ROUND(AVG(revenue), 2) AS average_order_value
FROM order_revenue;

-- 7. Payment success analysis
-- Which payment methods have the highest success rates?

SELECT
    payment_method,
    COUNT(*) AS total_transactions,
    SUM(
        CASE WHEN LOWER(TRIM(payment_status)) = 'success'
        THEN 1 ELSE 0 END
    ) AS successful_payments,
    ROUND(
        100.0 * SUM(
            CASE WHEN LOWER(TRIM(payment_status)) = 'success'
            THEN 1 ELSE 0 END
        ) / COUNT(*), 2
    ) AS success_rate
FROM payments
GROUP BY payment_method
ORDER BY success_rate DESC;

-- 8. Return reason analysis
-- Why are customers returning products?

SELECT
    return_reason,
    COUNT(*) AS total_returns,
    ROUND(SUM(refund_amount), 2) AS refund_amount
FROM returns
GROUP BY return_reason
ORDER BY total_returns DESC;

-- 9. Delayed delivery analysis
-- How many delivered orders missed their promised date?

SELECT
    COUNT(*) AS delivered_with_both_dates,
    SUM(
        CASE WHEN actual_delivery_date >
                  promised_delivery_date
        THEN 1 ELSE 0 END
    ) AS delayed_orders,
    ROUND(
        100.0 * SUM(
            CASE WHEN actual_delivery_date >
                      promised_delivery_date
            THEN 1 ELSE 0 END
        ) / NULLIF(COUNT(*), 0), 2
    ) AS delay_rate
FROM orders
WHERE LOWER(TRIM(order_status)) = 'delivered'
  AND actual_delivery_date IS NOT NULL
  AND promised_delivery_date IS NOT NULL;

-- 10. Repeat customers
-- How many customers have made multiple delivered orders?

WITH customer_orders AS (
    SELECT
        customer_id,
        COUNT(DISTINCT order_id) AS order_count
    FROM orders
    WHERE LOWER(TRIM(order_status)) = 'delivered'
    GROUP BY customer_id
)
SELECT
    COUNT(*) AS customers_with_orders,
    SUM(CASE WHEN order_count > 1 THEN 1 ELSE 0 END)
        AS repeat_customers,
    ROUND(
        100.0 * SUM(
            CASE WHEN order_count > 1 THEN 1 ELSE 0 END
        ) / NULLIF(COUNT(*), 0), 2
    ) AS repeat_customer_rate
FROM customer_orders;
