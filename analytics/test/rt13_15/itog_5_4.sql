WITH 
order_total AS (
    SELECT
        o.order_id,
        o.order_date,
        o.status,
        o.discount_percent,
        SUM(oi.quantity) AS total_count,
        SUM(ROUND(oi.unit_price * oi.quantity * (1 - o.discount_percent / 100.0), 2)) AS order_total
    FROM orders o
    INNER JOIN order_items oi ON o.order_id = oi.order_id
    WHERE o.status = 'completed'
    AND order_date >= '01.01.2026 00:00' AND order_date < '01.04.2026 00:00'
    GROUP BY o.order_id
    ORDER BY o.order_id),
q AS (
	SELECT
		percentile_cont(0.25) WITHIN GROUP (ORDER BY order_total) AS q1,
		percentile_cont(0.75) WITHIN GROUP (ORDER BY order_total) AS q3
	FROM order_total
)
SELECT
	q1,
	q3,
	q3 - q1 AS iqr,
	q1 - 1.5 * (q3 - q1) AS low_bound,
	q3 + 1.5 * (q3 - q1) AS upper_bound
FROM q