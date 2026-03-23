WITH funnel_counts AS (
    SELECT
        funnel_stage,
        COUNT(DISTINCT user_id) AS users_count
    FROM funnel_events
    GROUP BY funnel_stage
)

SELECT *
FROM funnel_counts;