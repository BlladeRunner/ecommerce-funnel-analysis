WITH events_base AS (
    SELECT
        visitorid,
        event,
        datetime(timestamp / 1000, 'unixepoch') AS event_time,
        strftime('%Y-%m', datetime(timestamp / 1000, 'unixepoch')) AS event_month
    FROM events
),

funnel AS (
    SELECT
        event_month,
        visitorid,
        MAX(CASE WHEN event = 'view' THEN 1 ELSE 0 END) AS viewed,
        MAX(CASE WHEN event = 'addtocart' THEN 1 ELSE 0 END) AS added_to_cart,
        MAX(CASE WHEN event = 'transaction' THEN 1 ELSE 0 END) AS purchased
    FROM events_base
    GROUP BY event_month, visitorid
)

SELECT
    event_month,
    COUNT(*) AS total_users,
    SUM(viewed) AS viewed_users,
    SUM(added_to_cart) AS cart_users,
    SUM(purchased) AS buyers,
    ROUND(1.0 * SUM(added_to_cart) / NULLIF(SUM(viewed), 0), 4) AS view_to_cart_rate,
    ROUND(1.0 * SUM(purchased) / NULLIF(SUM(added_to_cart), 0), 4) AS cart_to_purchase_rate,
    ROUND(1.0 * SUM(purchased) / NULLIF(SUM(viewed), 0), 4) AS overall_conversion_rate
FROM funnel
GROUP BY event_month
ORDER BY event_month;