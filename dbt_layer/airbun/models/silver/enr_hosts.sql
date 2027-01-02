{{config
  (
  materialized = 'incremental',
  unique_key = 'host_id',
  incremental_strategy = 'merge',
  on_schema_change = "append_new_columns"
  )
}}


SELECT 
  host_id,
  replace({{low_case('host_name')}}," ", "_") as host_name,
  host_since,
  is_superhost,
  response_rate,
  created_at,
  case 
    when response_rate >= 90 and is_superhost = true then 'elite'
    when response_rate >= 90 and is_superhost = false then 'high'
    when response_rate < 90 and is_superhost = true then 'high'
    when response_rate >= 90 and is_superhost = true then 'high'
    when response_rate <= 80 and is_superhost = true then 'medium'
    when response_rate < 80 and is_superhost = false then 'below_average'
    when response_rate <= 80 and is_superhost = false then 'low'
    else 'low'
  end as category,
  current_timestamp as load_at
FROM {{source("_bronze","hosts_view")}}

{% if is_incremental() %}
  WHERE created_at >= (SELECT max(coalesce(created_at, '1900-01-01 00:00:00')) FROM {{this}})
{% endif %}
QUALIFY ROW_NUMBER() OVER (PARTITION BY host_id ORDER BY host_id DESC) = 1