{{ config(
    materialized='view'
) }}

with source as (

    select
        order_id,
        customer_id,
        order_date,
        customer_age,
        year,
        month,
        day,
        day_of_week,
        quarter,
        customer_gender,
        country,
        city,
        customer_segment,
        product_id,
        product_category,
        product_subcategory,
        brand,
        unit_price,
        quantity,
        discount_percent,
        discount_amount,
        coupon_used,
        shipping_cost,
        tax_amount,
        order_amount,
        payment_method,
        device_type,
        traffic_source,
        membership_status,
        shipping_method,
        warehouse_region,
        delivery_days,
        order_status,
        returned,
        review_rating,
        customer_lifetime_value,
        profit_margin_percent,
        profit_amount,
        season,
        holiday_season,
        high_value_order

    from {{ ref('stg_orders') }}

)

select
    order_id,

    customer_id,

    order_date,

    customer_age,
    product_id,
    year,
    month,
    day,
    day_of_week,
    day_of_week in ('Saturday','Sunday') as weekend_order,
    quarter,

    case

    when customer_age < 25 then 'Young Adult'

    when customer_age between 25 and 40 then 'Adult'

    when customer_age between 41 and 60 then 'Middle Age'

    else 'Senior'

    end as age_group,

    initcap(trim(customer_gender)) as customer_gender,

    trim(country) as country,

    trim(city) as city,

   

    trim(customer_segment) as customer_segment,

    trim(product_category) as product_category,

    trim(product_subcategory) as product_subcategory,

    trim(brand) as brand,

    unit_price,

    quantity,

    coalesce(discount_percent,0) as discount_percent,

    coalesce(discount_amount,0) as discount_amount,
    case

    when discount_percent = 0 then 'No Discount'

    when discount_percent <=20 then 'Low Discount'

    when discount_percent <=50 then 'Medium Discount'

    else 'Heavy Discount'

    end as discount_bucket,

    coupon_used,

    coalesce(shipping_cost,0) as shipping_cost,


    coalesce(tax_amount,0) as tax_amount,

    order_amount,

    trim(payment_method) as payment_method,

    trim(device_type) as device_type,

    trim(traffic_source) as traffic_source,

    trim(membership_status) as membership_status,

    trim(shipping_method) as shipping_method,
    
    trim(warehouse_region) as warehouse_region,

    delivery_days,
    case

    when delivery_days <= 2 then 'Fast'

    when delivery_days <= 5 then 'Normal'

    else 'Delayed'

    end as delivery_category,

    trim(order_status) as order_status,

    returned,

    review_rating,

    customer_lifetime_value,

    profit_margin_percent,

    profit_amount,
    case

    when profit_amount <100 then 'Low'

    when profit_amount <500 then 'Medium'

    else 'High'

    end as profit_bucket,

    trim(season) as season,

    holiday_season,

    high_value_order

from source