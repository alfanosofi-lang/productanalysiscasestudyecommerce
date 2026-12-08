-- =========================================================
-- PROJECT 01: USER BEHAVIOR & CONVERSION ANALYSIS
-- LESSON 07: FUNNEL ANALYSIS
-- TOOL: GOOGLE BIGQUERY
-- DATA SOURCE: PUBLIC GA4 ECOMMERCE SAMPLE
-- =========================================================

-- Business question:
-- How many unique users view products, add products
-- to their carts, and complete purchases?
--
-- NOTE:
-- This is a simplified event-presence funnel.
-- It does not enforce chronological event order.

WITH user_funnel AS (

    SELECT
        user_pseudo_id,

        MAX(
            CASE WHEN event_name = 'view_item'
            THEN 1 ELSE 0 END
        ) AS viewed_product,

        MAX(
            CASE WHEN event_name = 'add_to_cart'
            THEN 1 ELSE 0 END
        ) AS added_to_cart,

        MAX(
            CASE WHEN event_name = 'purchase'
            THEN 1 ELSE 0 END
        ) AS purchased

    FROM
        `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`

    WHERE
        _TABLE_SUFFIX BETWEEN '20201201' AND '20201207'
        AND user_pseudo_id IS NOT NULL

    GROUP BY
        user_pseudo_id

)

SELECT
    COUNTIF(viewed_product = 1) AS product_viewers,
    COUNTIF(added_to_cart = 1) AS cart_users,
    COUNTIF(purchased = 1) AS purchasers,

    ROUND(
        SAFE_DIVIDE(
            COUNTIF(added_to_cart = 1),
            COUNTIF(viewed_product = 1)
        ) * 100,
        2
    ) AS view_to_cart_rate,

    ROUND(
        SAFE_DIVIDE(
            COUNTIF(purchased = 1),
            COUNTIF(viewed_product = 1)
        ) * 100,
        2
    ) AS overall_conversion_rate

FROM
    user_funnel;

-- Key learnings:
-- CASE WHEN creates conditional indicators.
-- MAX() identifies whether an action occurred at least once.
-- COUNTIF() counts users meeting a condition.
-- Conversion rates compare the size of funnel stages.
-- This query does not enforce chronological event order.
