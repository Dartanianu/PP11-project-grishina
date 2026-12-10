WITH q1_filtr_first_orders AS (
	SELECT * FROM first_order_users
	WHERE first_order_date >= '01-01-2026 00:00:00'
	AND first_order_date < '01-04-2026 00:00:00'
)

SELECT 
COUNT(o.user_id) AS buyes_in_q1,
COUNT(o.user_id) FILTER (WHERE s.user_id IS NULL) AS buyers_without_session
FROM q1_filtr_first_orders o
LEFT JOIN first_session_user s ON o.user_id = s.user_id;
