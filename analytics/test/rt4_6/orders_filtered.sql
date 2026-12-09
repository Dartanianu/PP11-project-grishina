CREATE TABLE orders_filtered AS
SELECT * FROM orders
WHERE order_date >= '2026-01-01 00:00:00'
AND order_date < '2026-04-01 00:00:00'
AND status = 'completed'
