{{config 
  (
  materialized = 'incremental',
  unique_key = 'booking_id',
  strategy = 'merge',
  on_schema_change = "append_new_columns",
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
  coalesce(load_at, current_timestamp()) as load_at


FROM {{ source('_bronze', 'bookings_view') }}
{% if is_incremental() %}
WHERE load_at > (SELECT max(coalesce(load_at, '1900-01-01 00:00:00')) FROM {{ this }})
{% endif %}
