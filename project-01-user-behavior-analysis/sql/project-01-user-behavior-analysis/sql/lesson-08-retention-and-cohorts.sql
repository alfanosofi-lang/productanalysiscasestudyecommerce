-- =========================================================
-- PROJECT 01: USER BEHAVIOR & CONVERSION ANALYSIS
-- LESSON 08: RETENTION AND COHORT ANALYSIS
-- TOOL: GOOGLE BIGQUERY
-- DATA SOURCE: PUBLIC GA4 ECOMMERCE SAMPLE
-- =========================================================

-- Business question:
-- How many users return in the weeks after their first touch?
--
-- Cohort:
-- Users first observed between Dec 1 and Dec 14, 2020.
--
-- Return activity:
-- Page views, product views, add-to-cart and purchase events.
--
-- NOTE:
-- This is an ecommerce retention exercise.
-- It is not a validated SaaS retention KPI.
-- Missing cohort-weeks are not automatically zero.

-- LESSON 08: COHORT RETENTION ANALYSIS
-- Business question:
-- How many users return in the weeks after their first touch?

WITH cohort_users AS (

    SELECT DISTINCT
        user_pseudo_id,

        DATE_TRUNC(
            DATE(TIMESTAMP_MICROS(user_first_touch_timestamp)),
            WEEK(MONDAY)
        ) AS cohort_week

    FROM
        `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`

    WHERE
        _TABLE_SUFFIX BETWEEN '20201201' AND '20201231'
        AND user_pseudo_id IS NOT NULL
        AND user_first_touch_timestamp IS NOT NULL
        AND DATE(
            TIMESTAMP_MICROS(user_first_touch_timestamp)
        ) BETWEEN '2020-12-01' AND '2020-12-14'

),

user_activity AS (

    SELECT DISTINCT
        user_pseudo_id,

        DATE_TRUNC(
            PARSE_DATE('%Y%m%d', event_date),
            WEEK(MONDAY)
        ) AS activity_week

    FROM
        `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`

    WHERE
        _TABLE_SUFFIX BETWEEN '20201201' AND '20201231'
        AND event_name IN (
            'page_view',
            'view_item',
            'add_to_cart',
            'purchase'
        )
        AND user_pseudo_id IS NOT NULL

),

cohort_activity AS (

    SELECT
        c.cohort_week,
        c.user_pseudo_id,
        DATE_DIFF(
            a.activity_week,
            c.cohort_week,
            WEEK(MONDAY)
        ) AS week_number

    FROM
        cohort_users AS c

    INNER JOIN
        user_activity AS a
        ON c.user_pseudo_id = a.user_pseudo_id

    WHERE
        a.activity_week >= c.cohort_week

)

SELECT
    c.cohort_week,

    DATE_DIFF(
        a.activity_week,
        c.cohort_week,
        WEEK(MONDAY)
    ) AS week_number,

    COUNT(DISTINCT c.user_pseudo_id) AS active_users,

    (
        SELECT COUNT(DISTINCT cu.user_pseudo_id)
        FROM cohort_users AS cu
        WHERE cu.cohort_week = c.cohort_week
    ) AS cohort_size,

    ROUND(
        SAFE_DIVIDE(
            COUNT(DISTINCT c.user_pseudo_id),
            (
                SELECT COUNT(DISTINCT cu.user_pseudo_id)
                FROM cohort_users AS cu
                WHERE cu.cohort_week = c.cohort_week
            )
        ) * 100,
        2
    ) AS retention_rate_percent

FROM
    cohort_activity AS c

JOIN
    user_activity AS a
    ON c.user_pseudo_id = a.user_pseudo_id

WHERE
    DATE_DIFF(
        a.activity_week,
        c.cohort_week,
        WEEK(MONDAY)
    ) BETWEEN 0 AND 4

GROUP BY
    c.cohort_week,
    week_number

ORDER BY
    c.cohort_week,
    week_number;
