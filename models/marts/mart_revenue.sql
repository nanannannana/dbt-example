{{ config(materialized='table') }}
with orders as (
    select *
    from {{ ref('stg_orders') }}
),
daily_revenue as (
    select
        DATE(created_at) AS date,
        SUM(amount) AS daily_amount,
        COUNT(order_id) AS order_count
    from orders
    group by date
)
select date, daily_amount, order_count, SUM(daily_amount) OVER (ORDER BY date) AS running_total
from daily_revenue
order by date