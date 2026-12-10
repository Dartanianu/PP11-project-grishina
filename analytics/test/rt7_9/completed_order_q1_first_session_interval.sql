CREATE TABLE completed_order_q1_first_session_interval AS
SELECT * FROM completed_order_q1_first_session
WHERE interval_minutes >= 0 AND interval_minutes <= 10080