{{config(
    materialized='view',
    schema='_bronze'
)}}

SELECT 
  * except( _rescued_data)
FROM delta.`/Volumes/airbun/bronze/listings/data/`
QUALIFY ROW_NUMBER() OVER (PARTITION BY listing_id ORDER BY listing_id ASC) = 1