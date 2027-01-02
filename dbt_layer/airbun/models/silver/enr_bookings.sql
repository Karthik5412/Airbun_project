{{config 
  (
  materialized = 'incremental',
  unique_key = 'booking_id',
  incremental_strategy = 'merge',
  on_schema_change = "append_new_columns"
  ) 
}}


SELECT 
  booking_id,
  listing_id,
  booking_date,
  nights_booked,
  booking_amount,
  cleaning_fee,
  service_fee,
  booking_status,
  ((booking_amount * cast(nights_booked as integer)) + cleaning_fee + service_fee) as total_amount,
  case 
    when booking_amount < 100 then 'budget'
    when booking_amount >= 100 and booking_amount < 300 then 'mid_range'
    when booking_amount >= 300 then 'premium'
  end
  as customer_category,
  created_at,
  current_timestamp() as load_at


FROM {{ source('_bronze', 'bookings_view') }} as s

{% if is_incremental() %}
WHERE s.created_at >= (SELECT max(coalesce(t.created_at, '1900-01-01 00:00:00')) FROM {{ this }} as t)
{% endif %}
QUALIFY ROW_NUMBER() OVER (PARTITION BY booking_id ORDER BY booking_id DESC) = 1