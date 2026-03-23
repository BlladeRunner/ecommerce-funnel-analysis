SELECT
    funnel_stage,
    COUNT(DISTINCT user_id) AS users_count
FROM funnel_events
GROUP BY funnel_stage
ORDER BY users_count DESC;