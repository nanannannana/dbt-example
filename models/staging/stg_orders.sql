{{ config(materialized='view') }}

with source as (
    select *
    from {{ source('raw', 'raw_orders') }}
),
renamed as (
    select
        order_id,
        user_id,
        product_id,
        amount,
        status,
        TIMESTAMP(created_at) AS created_at
    from source
    where status = 'completed'
)
select * from renamed