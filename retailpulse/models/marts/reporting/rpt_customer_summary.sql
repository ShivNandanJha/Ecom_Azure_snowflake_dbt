{{ config(
    materialized='table'
) }}

select

    c.country,

    c.city,

    c.customer_segment,

    c.membership_status,

    c.age_group,

    count(f.order_id) as total_orders,

    sum(f.order_amount) as revenue,

    sum(f.profit_amount) as profit,

    avg(f.review_rating) as avg_rating

from {{ ref('fact_order') }} f

join {{ ref('dim_customers') }} c

on f.customer_key=c.customer_key

group by

c.country,

c.city,

c.customer_segment,

c.membership_status,

c.age_group