-- Lesson 9: User Segmentation
-- Project: User Behavior Analysis
-- Dataset: GA4 Public Ecommerce Demo
-- Objective: Compare user behavior and purchase activity
-- across device categories.
-- Date range: December 1–7, 2020.

SELECT
    device.category AS device_category,

    COUNT(DISTINCT user_pseudo_id) AS total_users,

    COUNTIF(event_name = 'page_view') AS total_page_views,

    COUNT(
        DISTINCT IF(
            event_name = 'purchase',
            user_pseudo_id,
            NULL
        )
    ) AS purchasers,

    COUNTIF(event_name = 'purchase') AS purchase_events,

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
    ) AS purchase_user_rate_percent

FROM
    `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`

WHERE
    _TABLE_SUFFIX BETWEEN '20201201' AND '20201207'
    AND user_pseudo_id IS NOT NULL

GROUP BY
    device_category

ORDER BY
    total_users DESC;
