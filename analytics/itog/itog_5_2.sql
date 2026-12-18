WITH 
orders_filtered AS (
SELECT user_id, MIN(order_date) AS first_order_date
FROM orders
WHERE status = 'completed'
GROUP BY user_id),

first_session_user AS (
SELECT user_id, MIN(session_start) AS first_session
FROM sessions
GROUP BY user_id),

completed_order_q1_first_session AS (
	SELECT 
	    o.user_id,
	    MIN(o.first_order_date),
	    s.first_session,
	    EXTRACT(EPOCH FROM (MIN(o.first_order_date) - s.first_session)) / 60.0 AS interval_minutes
	FROM orders_filtered o
	LEFT JOIN first_session_user s ON o.user_id = s.user_id
	GROUP BY o.user_id, s.first_session
	ORDER BY o.user_id),

completed_order_q1_first_session_interval AS (
	SELECT * FROM completed_order_q1_first_session
	WHERE interval_minutes >= 0 AND interval_minutes <= 10080)

SELECT 
    PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY c.interval_minutes) AS median_minutes,
    COUNT(com.user_id) FILTER (WHERE com.interval_minutes >= 0
		AND com.interval_minutes <= 10080) AS counting,
    COUNT(com.user_id) FILTER (WHERE com.interval_minutes > 10080) AS out_counting
FROM 
    completed_order_q1_first_session com
LEFT JOIN completed_order_q1_first_session_interval c ON c.user_id = com.user_id;