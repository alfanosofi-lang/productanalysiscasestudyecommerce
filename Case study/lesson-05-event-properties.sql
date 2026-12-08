-- =========================================================
-- PROJECT 01: USER BEHAVIOR & CONVERSION ANALYSIS
-- LESSON 05: EXPLORING EVENT PROPERTIES
-- TOOL: GOOGLE BIGQUERY
-- DATA SOURCE: PUBLIC GA4 ECOMMERCE SAMPLE
-- =========================================================

-- Business question:
-- Which page titles receive the most page views?

SELECT
    (
        SELECT value.string_value
        FROM UNNEST(event_params)
        WHERE key = 'page_title'
    ) AS page_title,

    COUNT(*) AS total_page_views,

    COUNT(DISTINCT user_pseudo_id) AS unique_users

FROM
    `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`

WHERE
    _TABLE_SUFFIX BETWEEN '20201201' AND '20201207'
    AND event_name = 'page_view'

GROUP BY
    page_title

ORDER BY
    total_page_views DESC;

-- Key learnings:
-- event_params contains additional event information.
-- UNNEST() lets us access repeated fields.
-- Scalar subqueries can extract individual properties.
-- value.string_value retrieves text parameter values.
-- GROUP BY allows us to compare behavior by property.
