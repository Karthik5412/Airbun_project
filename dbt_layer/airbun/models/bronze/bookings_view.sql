{{config(
    materialized='view',
    schema='_bronze'
)}}

SELECT 
  *,
  _rescued_data as load_at
FROM delta.`/Volumes/airbun/bronze/bookings/data/`