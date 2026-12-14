CREATE TABLE orders_filtred AS
SELECT order_id, status, discount_percent
FROM orders
WHERE status = 'completed'
AND order_date >= '01.01.2026 00:00'
AND order_date < '01.04.2026 00:00'