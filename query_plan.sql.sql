
-- =====================================================
-- PROJECT: QUERY PLANS ANALYSIS
-- PostgreSQL 19
-- =====================================================

-- STEP 1: CREATE TABLES

DROP TABLE IF EXISTS qp_order_items CASCADE;
DROP TABLE IF EXISTS qp_orders CASCADE;
DROP TABLE IF EXISTS qp_products CASCADE;
DROP TABLE IF EXISTS qp_customers CASCADE;

CREATE TABLE qp_customers (
    customer_id SERIAL PRIMARY KEY,
    customer_name VARCHAR(100),
    email VARCHAR(100),
    city VARCHAR(50)
);

CREATE TABLE qp_products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(100),
    price NUMERIC(10,2)
);

CREATE TABLE qp_orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES qp_customers(customer_id),
    order_date DATE,
    status VARCHAR(20)
);

CREATE TABLE qp_order_items (
    item_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES qp_orders(order_id),
    product_id INT REFERENCES qp_products(product_id),
    quantity INT
);

-- STEP 2: INSERT SAMPLE DATA

INSERT INTO qp_customers (customer_name, email, city)
SELECT
    'Customer ' || i,
    'customer' || i || '@gmail.com',
    CASE
        WHEN i % 3 = 0 THEN 'Chennai'
        WHEN i % 3 = 1 THEN 'Salem'
        ELSE 'Coimbatore'
    END
FROM generate_series(1, 10000) AS i;

INSERT INTO qp_products (product_name, price)
SELECT
    'Product ' || i,
    (i * 100)::NUMERIC(10,2)
FROM generate_series(1, 100) AS i;

INSERT INTO qp_orders (customer_id, order_date, status)
SELECT
    ((i - 1) % 10000) + 1,
    DATE '2026-01-01' + (i % 300),
    CASE
        WHEN i % 3 = 0 THEN 'Completed'
        WHEN i % 3 = 1 THEN 'Pending'
        ELSE 'Cancelled'
    END
FROM generate_series(1, 50000) AS i;

INSERT INTO qp_order_items (order_id, product_id, quantity)
SELECT
    i,
    ((i - 1) % 100) + 1,
    (i % 5) + 1
FROM generate_series(1, 50000) AS i;

-- STEP 3: CREATE INDEXES

CREATE INDEX idx_qp_customers_city
ON qp_customers(city);

CREATE INDEX idx_qp_orders_customer
ON qp_orders(customer_id);

CREATE INDEX idx_qp_orders_date
ON qp_orders(order_date);

-- STEP 4: UPDATE STATISTICS

ANALYZE qp_customers;
ANALYZE qp_products;
ANALYZE qp_orders;
ANALYZE qp_order_items;

-- =====================================================
-- QUERY 1: SEQUENTIAL SCAN
-- =====================================================

EXPLAIN ANALYZE
SELECT *
FROM qp_orders;

-- =====================================================
-- QUERY 2: INDEX SCAN
-- =====================================================

SET enable_seqscan = OFF;

EXPLAIN ANALYZE
SELECT *
FROM qp_customers
WHERE customer_id = 500;

RESET enable_seqscan;

-- =====================================================
-- QUERY 3: JOIN OPERATION
-- =====================================================

EXPLAIN ANALYZE
SELECT
    c.customer_name,
    o.order_id,
    o.order_date,
    o.status
FROM qp_customers c
INNER JOIN qp_orders o
ON c.customer_id = o.customer_id
WHERE c.customer_id = 500;

-- =====================================================
-- QUERY 4: MULTIPLE TABLE JOIN
-- =====================================================

EXPLAIN ANALYZE
SELECT
    c.customer_name,
    p.product_name,
    oi.quantity,
    p.price,
    (oi.quantity * p.price) AS total_amount
FROM qp_customers c
JOIN qp_orders o
ON c.customer_id = o.customer_id
JOIN qp_order_items oi
ON o.order_id = oi.order_id
JOIN qp_products p
ON oi.product_id = p.product_id
WHERE c.customer_id = 100;

-- =====================================================
-- QUERY 5: AGGREGATION AND QUERY COST
-- =====================================================

EXPLAIN ANALYZE
SELECT
    status,
    COUNT(*) AS total_orders,
    AVG(customer_id) AS average_customer_id
FROM qp_orders
GROUP BY status;

-- =====================================================
-- PROJECT COMPLETED
-- =====================================================
