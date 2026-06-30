{{ config(
    materialized='table'
) }}

select

warehouse_region,

count(order_id) as total_orders,

sum(order_amount) as revenue,

sum(profit_amount) as profit,

avg(review_rating) as avg_rating,

avg(delivery_days) as avg_delivery_days,

sum(case when to_boolean(returned) then 1 else 0 end) as returned_orders,

round(

100.0*sum(case when to_boolean(returned) then 1 else 0 end)

/

count(order_id),

2

)

as return_rate

from {{ ref('fact_order') }}

group by warehouse_region