CREATE TABLE completed_order_q1_first_session AS
SELECT o.user_id, MIN(o.order_date) AS first_order_date, s.first_session
FROM orders_filtered o
LEFT JOIN first_session_user s ON o.user_id = s.user_id
GROUP BY o.user_id, s.first_session
ORDER BY o.user_id;