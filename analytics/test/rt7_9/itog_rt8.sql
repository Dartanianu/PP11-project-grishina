SELECT 
    'МЕДИАНА' AS user_id,
    PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY c.interval_minutes) AS median_minutes,
    COUNT(com.user_id) FILTER (WHERE com.interval_minutes >= 0
		AND com.interval_minutes <= 10080) AS counting,
    COUNT(com.user_id) FILTER (WHERE com.interval_minutes > 10080) AS out_counting
FROM 
    completed_order_q1_first_session com
LEFT JOIN completed_order_q1_first_session_interval c ON c.user_id = com.user_id;
