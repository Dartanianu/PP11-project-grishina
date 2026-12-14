CREATE TABLE orders_items_models AS
SELECT
    o.order_id,
    o.order_date,
    o.status,
    oi.order_item_id,
    oi.model_id,
    oi.quantity,
    m.category
FROM orders o
JOIN order_items oi ON oi.order_id = o.order_id
LEFT JOIN models m   ON m.model_id = oi.model_id
WHERE o.status = 'completed'
  AND o.order_date >= '2026-01-01 00:00:00'
  AND o.order_date <  '2026-04-01 00:00:00'
ORDER BY o.order_id, oi.order_item_id;