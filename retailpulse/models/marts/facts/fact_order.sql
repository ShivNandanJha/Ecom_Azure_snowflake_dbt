{{ config(
    materialized='table'
) }}

with orders as (

    select *

    from {{ ref('int_orders_clean') }}

),

customer as (

    select
        customer_key,
        customer_id
    from {{ ref('dim_customers') }}

),

product as (

    select
        product_key,
        product_id
    from {{ ref('dim_product') }}

),

date_dim as (

    select
        date_key,
        order_date
    from {{ ref('dim_date') }}

)

select

    {{ dbt_utils.generate_surrogate_key(
        ['o.order_id']
    ) }} as order_key,

    c.customer_key,

    p.product_key,

    d.date_key,

    o.order_id,

    o.quantity,

    o.unit_price,

    o.discount_amount,

    o.shipping_cost,

    o.tax_amount,

    o.order_amount,

    o.profit_amount,

    o.delivery_days,

    o.review_rating,

    o.returned,

    o.high_value_order,

    o.shipping_method,
o.warehouse_region,

o.device_type,
o.traffic_source,
o.coupon_used,

o.order_status,
o.payment_method

from orders o

left join customer c
    on o.customer_id = c.customer_id

left join product p
    on o.product_id = p.product_id

left join date_dim d
    on o.order_date = d.order_date