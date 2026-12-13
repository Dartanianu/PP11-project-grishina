CREATE TABLE order_and_total_count AS
SELECT
	o.order_id,
	o.order_date,
	o.status,
	o.discount_percent,
	oi.order_item_id,
	oi.quantity,
	oi.unit_price,
	oi.unit_price * oi.quantity AS total_sum,
	ROUND(oi.unit_price * oi.quantity * (1 - o.discount_percent / 100.0), 2) AS total_sum_precent
FROM order_items oi
INNER JOIN orders o ON o.order_id = oi.order_id
WHERE o.status = 'completed'
AND order_date >= '01.01.2026 00:00' AND order_date < '01.04.2026 00:00'