{{ config(
    materialized='table'
) }}

with ranked_products as (

    select

        product_id,

        product_category,

        product_subcategory,

        brand,

        count(*) as frequency,

        row_number() over(

            partition by product_id

            order by count(*) desc

        ) as rn

    from {{ ref('int_orders_clean') }}

    group by

        product_id,

        product_category,

        product_subcategory,

        brand

)

select

    {{ dbt_utils.generate_surrogate_key(
        ['product_id']
    ) }}

    as product_key,

    product_id,

    product_category,

    product_subcategory,

    brand

from ranked_products

where rn=1