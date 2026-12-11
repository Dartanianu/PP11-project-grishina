CREATE TABLE first_session_traffic_filtered AS
SELECT * FROM first_session_traffic
WHERE session_start >= '01.01.2026 00:00' AND session_start < '01.02.2026 00:00'