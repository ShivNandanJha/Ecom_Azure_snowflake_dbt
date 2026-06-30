{{ config(
    materialized='table'
) }}

select

    d.year,

    d.quarter,

    d.month,

    p.product_category,

    sum(f.order_amount) as revenue,

    sum(f.profit_amount) as profit,

    count(f.order_id) as total_orders,

    avg(f.review_rating) as avg_rating,

    sum(f.quantity) as quantity_sold

from {{ ref('fact_order') }} f

join {{ ref('dim_date') }} d
on f.date_key=d.date_key

join {{ ref('dim_product') }} p
on f.product_key=p.product_key

group by

d.year,

d.quarter,

d.month,

p.product_category