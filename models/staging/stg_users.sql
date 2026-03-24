{{ config(materialized='view') }}

with source as (
    select *
    from{{ source('raw', 'raw_users') }}
),
renamed as (
    select user_id,
        name,
        COALESCE(email, 'unknown') AS email,
        gender,
        TIMESTAMP(created_at) AS created_at
    from source
)
select * from renamed