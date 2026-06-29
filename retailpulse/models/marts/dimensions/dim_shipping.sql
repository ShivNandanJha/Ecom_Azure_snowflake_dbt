{{ config(materialized='table') }}

with shipping as (

select *

from {{ ref('int_orders_clean') }}

)

select distinct

{{ dbt_utils.generate_surrogate_key(

['shipping_method','warehouse_region']

) }}

as shipping_key,

shipping_method,

warehouse_region

from shipping