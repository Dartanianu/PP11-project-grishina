CREATE TABLE final_cohort_report AS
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
    f.user_id;