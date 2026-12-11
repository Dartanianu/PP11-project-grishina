SELECT 
    first_channel AS traffic_source,
    COUNT(*) AS cohort_size,
    SUM(returned) AS returns_count,
    ROUND(
        CAST(SUM(returned) AS numeric) / COUNT(*) * 100, 
        2
    ) AS retention_percent

FROM 
    final_cohort_report
GROUP BY 
    first_channel
ORDER BY 
    cohort_size DESC;