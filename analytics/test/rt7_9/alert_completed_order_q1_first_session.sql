ALTER TABLE completed_order_q1_first_session
ADD COLUMN interval_minutes NUMERIC(10, 2);

UPDATE completed_order_q1_first_session
SET interval_minutes = EXTRACT(EPOCH FROM (first_order_date - first_session)) / 60.0;