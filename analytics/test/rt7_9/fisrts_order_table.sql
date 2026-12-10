CREATE TABLE first_order_users AS
SELECT user_id, MIN(order_date) AS first_order_date
FROM orders
WHERE status = 'completed'
GROUP BY user_id;