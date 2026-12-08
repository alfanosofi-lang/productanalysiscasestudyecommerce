-- =========================================================
-- PROJECT 01: USER BEHAVIOR & CONVERSION ANALYSIS
-- LESSON 06: ACTIVATION-STYLE METRIC
-- TOOL: GOOGLE BIGQUERY
-- DATA SOURCE: PUBLIC GA4 ECOMMERCE SAMPLE
-- =========================================================

-- Business question:
-- What percentage of newly observed users add an item
-- to their cart within seven days of their first touch?
--
-- NOTE:
-- This is an ecommerce activation proxy, not a SaaS
-- account activation metric.

WITH eligible_users AS (

    SELECT DISTINCT
        user_pseudo_id,
        user_first_touch_timestamp

    FROM
        `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`

    WHERE
        _TABLE_SUFFIX BETWEEN '20201201' AND '20201214'
        AND user_pseudo_id IS NOT NULL
        AND user_first_touch_timestamp IS NOT NULL
        AND DATE(
            TIMESTAMP_MICROS(user_first_touch_timestamp)
        ) BETWEEN '2020-12-01' AND '2020-12-07'

),

activated_users AS (

    SELECT DISTINCT
        e.user_pseudo_id

    FROM
        `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*` AS e

    INNER JOIN
        eligible_users AS u
        ON e.user_pseudo_id = u.user_pseudo_id

    WHERE
        _TABLE_SUFFIX BETWEEN '20201201' AND '20201214'
        AND e.event_name = 'add_to_cart'
        AND e.event_timestamp >= u.user_first_touch_timestamp
        AND e.event_timestamp <=
            u.user_first_touch_timestamp + (7 * 24 * 60 * 60 * 1000000)

)

SELECT
    COUNT(*) AS eligible_users,

    (SELECT COUNT(*) FROM activated_users) AS activated_users,

    ROUND(
        SAFE_DIVIDE(
            (SELECT COUNT(*) FROM activated_users),
            COUNT(*)
        ) * 100,
        2
    ) AS activation_rate_percent

FROM
    eligible_users;

-- Key learnings:
-- Activation measures users reaching a defined value milestone.
-- Activation rate = activated users / eligible users * 100.
-- COUNT DISTINCT prevents repeated events inflating user counts.
-- CTEs separate the eligible and activated user populations.
-- This ecommerce proxy is not a validated SaaS activation metric.
