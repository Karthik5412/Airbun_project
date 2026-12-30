{{config(
  materialized = 'incremental',
  unique_key = 'host_id',
  strategy = 'merge',
  on_schema_change = "append_new_columns"
)}}


SELECT 
  host_id,
  host_name,
  host_since,
  is_superhost,
  response_rate,
  coalesce(load_at,current_timestamp) as load_at
FROM {{source("_bronze","hosts_view")}}

{% if is_incremental() %}
  WHERE load_at > (SELECT max(coalesce(load_at, '1900-01-01 00:00:00')) FROM {{this}})
{% endif %}