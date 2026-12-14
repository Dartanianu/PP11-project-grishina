SELECT
    COUNT(*)                          AS pairs_count,
    corr(discount_percent, quantity)  AS pearson_r
FROM orders_and_items
WHERE discount_percent IS NOT NULL
  AND quantity IS NOT NULL;