{{config(
    materialized='view',
    schema='_bronze'
)}}

SELECT 
  * except( _rescued_data)
FROM delta.`/Volumes/airbun/bronze/bookings/data/`
QUALIFY ROW_NUMBER() OVER (PARTITION BY booking_id ORDER BY _rescued_data DESC) = 1