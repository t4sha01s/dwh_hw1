\c order_service_db;

CREATE OR REPLACE VIEW cohort_analysis_view AS

WITH user_orders AS (
    SELECT 
        user_external_id,
        total_amount,
        DATE_TRUNC('month', order_date) AS current_order_month,
        MIN(DATE_TRUNC('month', order_date)) OVER (PARTITION BY user_external_id) AS first_purchase_month
    FROM orders
),

order_periods AS (
    SELECT 
        user_external_id,
        first_purchase_month,
        total_amount,
        (DATE_PART('year', current_order_month) - DATE_PART('year', first_purchase_month)) * 12 + 
        (DATE_PART('month', current_order_month) - DATE_PART('month', first_purchase_month)) AS period_index
    FROM user_orders
),

cohort_aggregations AS (
    SELECT 
        first_purchase_month AS cohort_month,
        COUNT(DISTINCT user_external_id) AS cohort_size,
        SUM(total_amount) AS total_cohort_revenue,
        COUNT(DISTINCT CASE WHEN period_index = 0 THEN user_external_id END) AS active_p0,
        COUNT(DISTINCT CASE WHEN period_index = 1 THEN user_external_id END) AS active_p1,
        COUNT(DISTINCT CASE WHEN period_index = 2 THEN user_external_id END) AS active_p2,
        COUNT(DISTINCT CASE WHEN period_index = 3 THEN user_external_id END) AS active_p3,
        COUNT(DISTINCT CASE WHEN period_index = 4 THEN user_external_id END) AS active_p4,
        COUNT(DISTINCT CASE WHEN period_index = 5 THEN user_external_id END) AS active_p5
    FROM order_periods
    GROUP BY first_purchase_month
)

SELECT 
    cohort_month,
    cohort_size,
    ROUND(CAST(active_p0 AS NUMERIC) / cohort_size * 100, 2) AS period_0_pct,
    ROUND(CAST(active_p1 AS NUMERIC) / cohort_size * 100, 2) AS period_1_pct,
    ROUND(CAST(active_p2 AS NUMERIC) / cohort_size * 100, 2) AS period_2_pct,
    ROUND(CAST(active_p3 AS NUMERIC) / cohort_size * 100, 2) AS period_3_pct,
    ROUND(CAST(active_p4 AS NUMERIC) / cohort_size * 100, 2) AS period_4_pct,
    ROUND(CAST(active_p5 AS NUMERIC) / cohort_size * 100, 2) AS period_5_pct,
    total_cohort_revenue,
    ROUND(total_cohort_revenue / cohort_size, 2) AS avg_revenue_per_customer
FROM cohort_aggregations
ORDER BY cohort_month;