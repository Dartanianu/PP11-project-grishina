CREATE TABLE q1_q3_iqr AS
WITH q AS (
	SELECT
		percentile_cont(0.25) WITHIN GROUP (ORDER BY order_total) AS q1,
		percentile_cont(0.75) WITHIN GROUP (ORDER BY order_total) AS q3
	FROM order_total
)
SELECT
	q1,
	q3,
	q3 - q1 AS iqr,
	q1 - 1.5 * (q3 - q1) AS low_bound,
	q3 + 1.5 * (q3 - q1) AS upper_bound
FROM q
