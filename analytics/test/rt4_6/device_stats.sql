WITH session_counts AS (
    SELECT device_type, COUNT(*) AS total_sessions, COUNT(DISTINCT user_id) AS unique_visitors
    FROM sessions_filtered
    GROUP BY device_type
),
order_counts AS (
    SELECT s.device_type, COUNT(o.session_id) AS total_orders, COUNT(DISTINCT o.user_id) AS unique_buyers
    FROM sessions_filtered s
    JOIN orders_filtered o ON s.session_id = o.session_id
    GROUP BY s.device_type
)
SELECT 
    sc.device_type,
    -- Покупатели ÷ посетители, %
    ROUND(COALESCE(oc.unique_buyers, 0)::numeric / NULLIF(sc.unique_visitors, 0) * 100, 2) AS buyer_visitor_conv,
    -- Заказы ÷ сессии, %
    ROUND(COALESCE(oc.total_orders, 0)::numeric / NULLIF(sc.total_sessions, 0) * 100, 2) AS order_session_ratio,
    -- Разница в п.п.
    ROUND(
        (COALESCE(oc.unique_buyers, 0)::numeric / NULLIF(sc.unique_visitors, 0) * 100) - 
        (COALESCE(oc.total_orders, 0)::numeric / NULLIF(sc.total_sessions, 0) * 100), 
    2) AS diff_pp
FROM session_counts sc
LEFT JOIN order_counts oc ON sc.device_type = oc.device_type
ORDER BY sc.device_type;