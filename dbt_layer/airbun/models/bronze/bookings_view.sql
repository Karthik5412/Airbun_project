{{config(
    materialized='view',
    schema='_bronze'
)}}

SELECT 
  * except( _rescued_data)
FROM delta.`/Volumes/airbun/bronze/bookings/data/`
