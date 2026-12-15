CREATE TABLE quantity_category AS
SELECT
    m.category,
    SUM(oi.quantity) AS total_quantity
FROM orders o
JOIN order_items oi ON oi.order_id = o.order_id
LEFT JOIN models m   ON m.model_id = oi.model_id
WHERE o.status = 'completed'
  AND o.order_date >= '2026-01-01 00:00:00'
  AND o.order_date <  '2026-04-01 00:00:00'
GROUP BY m.category
ORDER BY total_quantity DESC;