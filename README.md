# Ecommerce User Behavior Analysis

## At a Glance

- **Question:** How do users move through an ecommerce store — from first visit to purchase — and where do they drop off?
- **Data:** Google Analytics 4 obfuscated sample ecommerce dataset in BigQuery, mainly 1–7 December 2020 (extended ranges for activation and retention)
- **Tools:** SQL, Google BigQuery
- **Headline findings:** 33.86% of product viewers added to cart, 23.39% of cart users purchased, seven-day activation proxy was 8.45%, and Week 1 retention for the 30 November cohort was 4.73%

## Project Overview

This project explores user behavior on the Google Merchandise Store using SQL and the Google Analytics 4 public ecommerce demo dataset.

The objective is to understand how users interact with the store, explore products, progress through the shopping journey, and return over time.

The analysis covers event activity, page performance, activation proxies, funnel behavior, user retention, device segmentation, and purchase metrics.

## Tools and Technologies

- SQL
- Google BigQuery
- Google Analytics 4 public ecommerce demo dataset
- GitHub

## Dataset

**Source:** Google Analytics 4 obfuscated sample ecommerce dataset.

**BigQuery table:**
`bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`

The main behavioral analysis uses December 1–7, 2020. Activation and retention analyses use extended date ranges where required.

## Business Questions

1. Which events occur most frequently?
2. Which pages receive the most user attention?
3. How many users progress from their first recorded touch to adding a product to their cart?
4. Where do users drop off in the simplified shopping funnel?
5. How does user activity change over subsequent weeks?
6. Do purchase behaviors differ across device categories?
7. What do purchase activity and recorded revenue tell us about the ecommerce experience?

## Key Findings

### 1. User Activity

- Total page views: 132,803
- Unique page-view users: 25,000
- Average page views per user: 5.31

https://github.com/alfanosofi-lang/productanalysiscasestudyecommerce/blob/c8db3f90594564224720e21513006c4ed0a33f89/Case%20study/01_grouping-events.sql

### 2. Event Analysis

The most frequently recorded event was `page_view`, with 132,803 events.

Other notable events included:

- Product views: 43,708
- Add-to-cart events: 8,945
- Begin-checkout events: 4,749
- Purchase events: 614

https://github.com/alfanosofi-lang/productanalysiscasestudyecommerce/blob/c8db3f90594564224720e21513006c4ed0a33f89/Case%20study/02_ctes-foundation.sql

### 3. Page-Level Analysis

The Home page received 23,056 page views from 11,754 unique users.

The Shopping Cart was the second most viewed page, with 8,957 page views from 2,684 unique 

https://github.com/alfanosofi-lang/productanalysiscasestudyecommerce/blob/c8db3f90594564224720e21513006c4ed0a33f89/Case%20study/03_event-properties.sql

### 4. Activation Proxy

Using `add_to_cart` as the selected activation action:

- Eligible users: 21,876
- Activated users: 1,849
- Seven-day activation proxy rate: 8.45%

This is an ecommerce activation proxy, not a SaaS signup activation rate.

https://github.com/alfanosofi-lang/productanalysiscasestudyecommerce/blob/c8db3f90594564224720e21513006c4ed0a33f89/Case%20study/%2004_activation-rate.sql

### 5. Funnel Analysis

| Funnel Stage | Unique Users |
|---|---|
| Product viewers | 6,780 |
| Cart users | 2,296 |
| Purchasers | 537 |

Conversion rates:

- Product view to cart: 33.86%
- Cart to purchase: 23.39%
- Product view to purchase: 7.92%

This is a simplified event-presence funnel and does not enforce chronological event order.

https://github.com/alfanosofi-lang/productanalysiscasestudyecommerce/blob/c8db3f90594564224720e21513006c4ed0a33f89/Case%20study/%2005_funnel-analysis.sql


### 6. Retention Analysis

The November 30 cohort had:

- Week 1 retention: 4.73%
- Week 2 retention: 1.98%
- Week 3 retention: 0.82%
- Week 4 retention: 0.35%

The results suggest that relatively few users returned to perform the selected ecommerce activities in subsequent weeks.

https://github.com/alfanosofi-lang/productanalysiscasestudyecommerce/blob/c8db3f90594564224720e21513006c4ed0a33f89/Case%20study/06_retention-and-cohorts.sql

### 7. Device Segmentation

| Device | Users | Purchasers | Purchase-User Rate |
|---|---|---|---|
| Desktop | 14,706 | 313 | 2.13% |
| Mobile | 9,966 | 213 | 2.14% |
| Tablet | 570 | 13 | 2.28% |

Desktop had the largest user population. Tablet had the highest observed purchase-user rate, but its smaller sample requires caution.

https://github.com/alfanosofi-lang/productanalysiscasestudyecommerce/blob/c8db3f90594564224720e21513006c4ed0a33f89/Case%20study/%2007_user-segmentation.sql

### 8. Purchase Metrics

- Purchase events: 614
- Unique purchasers: 537
- Total unique users: 25,199
- Purchaser rate: 2.13%
- Recorded purchase revenue: 39,430.00

https://github.com/alfanosofi-lang/productanalysiscasestudyecommerce/blob/9955485c1468c90cb564fb2a45ad33992320c299/Case%20study/08_metric-validation.sql

## Visualizations

![Most Common User Events](Visualizations/Most%20Common%20User%20Events.png)

![Purchase Funnel – Unique Users](Visualizations/Purchase%20Funnel%20%E2%80%93%20Unique%20Users.png)

![Purchase rate vs. Device](Visualizations/Purchase%20rate%20vs.%20Device.png)

*Visuals in progress: funnel, retention, and device segmentation charts.*

## Product Recommendations

Based on the observed patterns, the following areas are worth investigating:

1. **Product discovery:** Explore how users move from the home page to product pages and whether product discovery can be improved.
2. **Shopping cart experience:** Investigate why some users who add products to their carts do not complete purchases.
3. **Checkout experience:** Examine potential friction around shipping information and payment.
4. **Returning users:** Investigate what might encourage users to revisit the store after their first recorded interaction.
5. **Device experience:** Continue monitoring mobile and desktop behavior and investigate device-specific usability issues.

These are investigation opportunities, not proven explanations of user behavior.

## Repository Structure

All queries are in the `queries/` folder:

- `01_grouping-events.sql` — event counts and grouping
- `02_ctes-foundation.sql` — CTE structure used across the analysis
- `03_event-properties.sql` — extracting and using event properties
- `04_activation-rate.sql` — seven-day activation proxy
- `05_funnel-analysis.sql` — product view → cart → purchase funnel
- `06_retention-and-cohorts.sql` — cohort retention
- `07_user-segmentation.sql` — segmentation, including by device
- `08_metric-validation.sql` — checks that metrics reconcile

## SQL Skills Demonstrated

- SELECT, FROM, WHERE, LIMIT
- COUNT and COUNT DISTINCT
- GROUP BY and ORDER BY
- Common Table Expressions (CTEs)
- UNNEST and nested event parameters
- Conditional aggregation and IF
- CASE WHEN
- SAFE_DIVIDE and COALESCE
- Activation and conversion metrics
- Funnel analysis
- Cohort and retention analysis
- User segmentation
- Metric validation

## Limitations

- The dataset is an obfuscated historical ecommerce sample, not a live SaaS product dataset.
- `user_pseudo_id` represents an analytics identifier, not necessarily a unique real-world person.
- First recorded touch is not necessarily a signup date.
- The activation metric uses add-to-cart as an ecommerce proxy.
- The simplified funnel does not enforce chronological event order.
- Device categories can overlap because users may use multiple devices.
- Later retention cohorts have incomplete observation windows.
- Observational results do not establish the causes of user behavior.

## Conclusion

This project demonstrates how SQL can be used to explore user behavior, calculate product-related metrics, analyze shopping journeys, compare user segments, and identify opportunities for further investigation.

The analysis provides a foundation for making evidence-based product recommendations while recognizing the limitations of the underlying data.
