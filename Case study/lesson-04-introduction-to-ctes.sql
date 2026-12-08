
-- Business question:
-- Which event types happen most frequently, and how many
-- unique users perform each type of event?

-- STEP 1: Summarize event behavior using a CTE

WITH event_summary AS (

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

)

-- STEP 2: Retrieve and sort the summary

SELECT
    event_name,
    total_events,
    unique_users

FROM
    event_summary

ORDER BY
    total_events DESC;

-- Key learnings:
-- WITH creates a Common Table Expression (CTE).
-- A CTE is a named temporary result within a query.
-- CTEs help organize SQL into logical steps.
-- CTEs improve readability and make complex analysis easier.
-- ORDER BY sorts the final results.
