{{config(
  materialized='ephemeral'
)}}

select
  * except(
    booking_status,
    customer_category,
    load_at,
    property_type,
    room_type,
    city,
    country,
    accommodates,
    bedrooms,
    bathrooms,
    host_name,
    host_since,
    is_superhost,
    category
  )
from {{ref("one_big_table")}}