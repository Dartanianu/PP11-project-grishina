CREATE TABLE first_session_traffic AS
WITH number_session AS (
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
)

SELECT user_id, session_start, session_id, traffic_source
FROM number_session
WHERE rn =1;