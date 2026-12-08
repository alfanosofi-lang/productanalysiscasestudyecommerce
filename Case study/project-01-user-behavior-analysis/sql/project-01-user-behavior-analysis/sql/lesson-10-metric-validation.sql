-- Lesson 10: Metric Validation
-- Project: User Behavior Analysis
-- Dataset: GA4 Public Ecommerce Demo
-- Objective: Validate purchase metrics and revenue.
-- Date range: December 1–7, 2020.

SELECT
    COUNTIF(event_name = 'purchase') AS purchase_events,

    COUNT(
        DISTINCT IF(
            event_name = 'purchase',
            user_pseudo_id,
            NULL
        )
    ) AS unique_purchasers,

    COUNT(DISTINCT user_pseudo_id) AS total_users,

    ROUND(
        SAFE_DIVIDE(
            COUNT(
                DISTINCT IF(
                    event_name = 'purchase',
                    user_pseudo_id,
                    NULL
                )
            ),
            COUNT(DISTINCT user_pseudo_id)
        ) * 100,
        2
    ) AS purchaser_rate_percent,

    ROUND(
        SUM(
            IF(
                event_name = 'purchase',
                COALESCE(ecommerce.purchase_revenue, 0),
                0
            )
        ),
        2
    ) AS total_purchase_revenue

FROM
    `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`

WHERE
    _TABLE_SUFFIX BETWEEN '20201201' AND '20201207'
    AND user_pseudo_id IS NOT NULL;
