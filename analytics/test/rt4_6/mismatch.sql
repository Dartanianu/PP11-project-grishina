WITH mismatch AS (
	SELECT o.session_id
	FROM orders_filtered o
	LEFT JOIN sessions_filtered s ON o.session_id = s.session_id
	WHERE o.user_id <> s.user_id
)

SELECT COUNT(*) AS number_cases,
(SELECT session_id FROM mismatch LIMIT 1) AS example FROM mismatch