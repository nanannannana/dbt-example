{{ config(materialized='table') }}

with orders as (
    select *
    from {{ ref('stg_orders') }}
),
users as (
    select *
    from {{ ref('stg_users') }}
),
user_stats as (
    select o.user_id, u.name, u.email,
        COUNT(o.order_id) AS total_orders, -- 총 주문 수
        SUM(o.amount) AS total_amount, -- 총 주문 금액
        AVG(o.amount) AS avg_amount, -- 주문 금액 평균
        MIN(o.created_at) as first_order_date,
        MAX(o.created_at) as last_order_date
    from orders o
    join users u on o.user_id = u.user_id
    group by o.user_id, u.name, u.email
)
select * from user_stats
order by total_amount DESC