WITH no_session AS (
	SELECT o.session_id
	FROM orders_filtered o
	LEFT JOIN sessions_filtered s ON o.session_id = s.session_id
	WHERE s.session_id IS NULL
)

SELECT COUNT(*) AS number_cases,
(SELECT session_id FROM no_session LIMIT 1) AS example FROM no_session