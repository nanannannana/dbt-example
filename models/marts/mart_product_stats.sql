{{ config(materialized='table') }}

with orders as (
    select *
    from {{ ref('stg_orders') }}
),
products as (
    select *
    from {{ ref('stg_products') }}
),
product_stats as (
    select p.product_id, name, category, price,
        COUNT(order_id) AS total_orders,
        SUM(amount) AS total_amount,
        AVG(amount) AS avg_amount
    from orders o
    join products p on o.product_id = p.product_id
    group by p.product_id, name, category, price
)
select * from product_stats
order by total_amount DESC