SELECT
	COUNT(*) AS total_count_orders,
	COUNT(*) FILTER (WHERE o.order_total BETWEEN q.low_bound AND q.upper_bound) AS in_interval,
	COUNT(*) FILTER (WHERE o.order_total < q.low_bound OR o.order_total > q.upper_bound) AS out_interval,
	COUNT(*) FILTER (WHERE o.order_total = q.low_bound OR o.order_total = q.upper_bound) AS on_limit
FROM order_total o
CROSS JOIN q1_q3_iqr q;