CREATE TABLE itog_17 AS
SELECT
    COUNT(*)                                            AS pairs_count,
    ROUND(corr(discount_percent, quantity)::numeric, 3) AS r_3dp
FROM orders_and_items
WHERE discount_percent IS NOT NULL
  AND quantity IS NOT NULL;