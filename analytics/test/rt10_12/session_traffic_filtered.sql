CREATE TABLE session_traffic_filtered AS
SELECT DISTINCT user_id, session_start, device_type, traffic_source FROM sessions
WHERE session_start >= '01.02.2026 00:00' AND session_start < '01.03.2026 00:00'