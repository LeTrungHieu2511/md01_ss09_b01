CREATE TABLE Orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    total_amount NUMERIC(10,2)
);
--1
CREATE INDEX idx_orders_customer_id
ON Orders USING BTREE(customer_id);
--2
EXPLAIN ANALYZE
SELECT *
FROM Orders
WHERE customer_id = 100;
/*
Kết quả:
Index Scan using idx_orders_customer_id on orders
Index Cond: (customer_id = 100)

Execution Time: 0.3 ms
*/