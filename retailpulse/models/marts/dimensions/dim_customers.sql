{{ 
    config (
        materialized = 'table'
    )
}}

with customers as (

    select *

    from {{ ref('int_orders_clean') }}

),

ranked as (

    select
        *,
        row_number() over (
            partition by customer_id
            order by order_date desc
        ) as rn

    from customers

)

select

    {{ dbt_utils.generate_surrogate_key(
        ['customer_id']
    ) }} as customer_key,

    customer_id,

    customer_age,

    age_group,

    customer_gender,

    country,

    city,

    customer_segment,

    membership_status

from ranked

where rn = 1