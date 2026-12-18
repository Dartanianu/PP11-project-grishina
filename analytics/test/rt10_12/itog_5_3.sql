WITH first_sessions AS (
    SELECT
        user_id,
        session_start,
        session_id,
        traffic_source,
        ROW_NUMBER() OVER (
            PARTITION BY user_id
            ORDER BY session_start, CAST(session_id AS INT)
        ) AS rn
    FROM sessions
),
cohort AS (
    SELECT user_id, traffic_source
    FROM first_sessions
    WHERE rn = 1
      AND session_start >= '2026-01-01'
      AND session_start <  '2026-02-01'
),
returned_users AS (
    SELECT DISTINCT user_id
    FROM sessions
    WHERE session_start >= '2026-02-01'
      AND session_start <  '2026-03-01'
)
SELECT
    c.traffic_source,
    COUNT(*) AS cohort_size,
    COUNT(r.user_id) AS returns_count,
    ROUND(COUNT(r.user_id)::numeric / COUNT(*) * 100, 2) AS retention_percent
FROM cohort c
LEFT JOIN returned_users r ON r.user_id = c.user_id
GROUP BY c.traffic_source
ORDER BY cohort_size DESC;