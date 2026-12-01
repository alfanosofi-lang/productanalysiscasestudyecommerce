-- Business question:
-- How many page views occurred, how many unique users
-- generated them, and what is the average per user?

SELECT
    COUNT(*) AS total_page_views,
    COUNT(DISTINCT user_pseudo_id) AS unique_users,
    ROUND(
        COUNT(*) / COUNT(DISTINCT user_pseudo_id),
        2
    ) AS avg_page_views_per_user
FROM
    `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`
WHERE
    _TABLE_SUFFIX BETWEEN '20201201' AND '20201207'
    AND event_name = 'page_view';
