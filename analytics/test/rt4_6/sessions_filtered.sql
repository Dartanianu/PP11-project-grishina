CREATE TABLE sessions_filtered AS
SELECT * FROM sessions
WHERE session_start >= '2026-01-01 00:00:00'
AND session_start < '2026-04-01 00:00:00'