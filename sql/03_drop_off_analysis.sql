WITH funnel AS (
    SELECT
        visitorid,
        MAX(CASE WHEN event = 'view' THEN 1 ELSE 0 END) AS viewed,
        MAX(CASE WHEN event = 'addtocart' THEN 1 ELSE 0 END) AS added_to_cart,
        MAX(CASE WHEN event = 'transaction' THEN 1 ELSE 0 END) AS purchased
    FROM events
    GROUP BY visitorid
)

SELECT
    COUNT(*) AS total_users,
    SUM(viewed) AS viewed_users,
    SUM(added_to_cart) AS cart_users,
    SUM(purchased) AS buyers,
    COUNT(*) - SUM(added_to_cart) AS dropped_before_cart,
    SUM(added_to_cart) - SUM(purchased) AS dropped_before_purchase
FROM funnel;