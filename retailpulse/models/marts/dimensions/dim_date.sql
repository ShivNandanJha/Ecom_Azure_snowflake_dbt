{{
    config(
        materialized = 'table'
    )
}}

with dates as (
    select distinct
        order_date,
        year,
        month,
        day,
        day_of_week,
        quarter,
        season,
        holiday_season
    from {{ ref('int_orders_clean') }}
)

select 
   to_number(
    to_varchar(
        to_date(order_date),
        'YYYYMMDD'
    )
) as date_key
    , order_date,

    year,

    quarter,

    month,

    day,

    day_of_week,

    season,

    holiday_season

from dates