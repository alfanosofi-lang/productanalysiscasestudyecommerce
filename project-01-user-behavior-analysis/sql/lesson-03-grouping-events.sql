-- Business question:
-- Which event types occur most frequently?
-- How many unique users perform each event?

SELECT
    event_name,
    COUNT(*) AS total_events,
    COUNT(DISTINCT user_pseudo_id) AS unique_users
FROM
    `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`
WHERE
    _TABLE_SUFFIX BETWEEN '20201201' AND '20201207'
GROUP BY
    event_name
ORDER BY
    total_events DESC;
