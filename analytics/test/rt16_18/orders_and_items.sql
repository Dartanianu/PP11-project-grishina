CREATE TABLE orders_and_items AS
SELECT o.order_id, oi.order_item_id, o.discount_percent, oi.quantity
FROM orders o
INNER JOIN order_items oi ON oi.order_id = o.order_id
WHERE o.status = 'completed'
AND o.order_date >= '01.01.2026 00:00'
AND o.order_date < '01.04.2026 00:00'
GROUP BY o.order_id, oi.order_item_id
ORDER BY o.order_id