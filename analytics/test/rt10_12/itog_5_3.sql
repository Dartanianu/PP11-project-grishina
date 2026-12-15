WITH final_cohort_report AS (
	SELECT 
	    f.user_id,
	    f.session_start AS first_session_date,
	    f.session_id AS first_session_id,
	    f.traffic_source AS first_channel,
	    m.returned
	FROM 
	    first_session_traffic_filtered f
	JOIN 
	    match_users m ON f.user_id = m.user_id
	ORDER BY 
	    f.user_id),
		
number_session AS (
	SELECT user_id, session_start, session_id, traffic_source
	FROM (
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
	) AS number_session
	WHERE rn = 1)

SELECT 
    first_channel AS traffic_source,
    COUNT(*) AS cohort_size,
    SUM(returned) AS returns_count,
    ROUND(
        CAST(SUM(returned) AS numeric) / COUNT(*) * 100, 
        2
    ) AS retention_percent

FROM 
    final_cohort_report
GROUP BY 
    first_channel
ORDER BY 
    cohort_size DESC;