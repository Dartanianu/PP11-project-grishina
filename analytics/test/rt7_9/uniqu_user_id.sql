CREATE TABLE one_user_id AS
SELECT COALESCE(s.user_id, o.user_id) AS user_id,
	s.first_session,
	o.first_order_date AS fisrt_order
FROM first_session_user s
FULL OUTER JOIN first_order_users o ON s.user_id = o.user_id;
