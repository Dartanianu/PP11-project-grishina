CREATE TABLE match_users AS
SELECT 
    fs.user_id,
    CASE 
        WHEN EXISTS (
            SELECT 1 
            FROM session_traffic_filtered s 
            WHERE s.user_id = fs.user_id
        ) THEN 1 
        ELSE 0 
    END AS returned
FROM 
    first_session_traffic_filtered fs
ORDER BY 
    fs.user_id;