CREATE TABLE first_session_user AS
SELECT user_id, MIN(session_start) AS first_session
FROM sessions
GROUP BY user_id;