{{config(
    materialized='view',
    schema='_bronze'
)}}

SELECT 
  * except( _rescued_data)
FROM delta.`/Volumes/airbun/bronze/hosts/data/`
QUALIFY ROW_NUMBER() OVER (PARTITION BY host_id ORDER BY host_id ASC) = 1