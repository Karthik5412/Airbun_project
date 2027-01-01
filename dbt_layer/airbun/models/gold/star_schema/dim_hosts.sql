{{
  config( 
    materialized='ephemeral',
    schema='gold'
  )
}}

SELECT 
  host_id,
  host_name,
  host_since,
  is_superhost,
  category
FROM {{ ref('enr_hosts') }}