WITH device_stats AS (
    SELECT 
        s.device_type,
        COUNT(DISTINCT s.user_id) AS visitors,
        COUNT(DISTINCT o.user_id) AS buyers
    FROM 
        sessions_filtered s
      LEFT JOIN 
        orders_filtered o ON s.session_id = o.session_id
    GROUP BY 
        s.device_type
)
SELECT 
    device_type,
    visitors,
    buyers,
    ROUND(
        CAST(buyers AS NUMERIC) / NULLIF(visitors, 0) * 100, 
        2
    ) AS conversion_percent
FROM 
    device_stats
ORDER BY 
    device_type;