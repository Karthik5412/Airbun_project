{{config(
  materialized = 'incremental',
  unique_key = 'listing_id',
  incremental_strategy = 'merge',
  on_schema_change = "append_new_columns"
)}}


select 
  listing_id,
  host_id,
  {{low_case('property_type')}} as property_type,
  {{low_case('room_type')}} as room_type,
  replace({{low_case('city')}}, ' ', '_')as city,
  {{low_case('country')}} as country,
  accommodates,
  bedrooms,
  bathrooms,
  price_per_night,
  created_at,
  current_timestamp() as load_at
from {{ source('_bronze', 'listings_view') }}

{% if is_incremental() %}
  where created_at >= (select max(coalesce(created_at, '1900-01-01 00:00:00')) from {{ this }})
{% endif %}
QUALIFY ROW_NUMBER() OVER (PARTITION BY listing_id ORDER BY listing_id DESC) = 1