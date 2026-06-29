{{ config(materialized='table') }}

with status as (

select *

from {{ ref('int_orders_clean') }}

)

select distinct

{{ dbt_utils.generate_surrogate_key(

['order_status','returned', 'high_value_order']

) }}

as status_key,
order_status,
returned,
high_value_order
from status