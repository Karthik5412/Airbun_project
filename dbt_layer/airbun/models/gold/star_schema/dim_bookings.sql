{{
  config(materialized = "ephemeral")
}}


SELECT 
  booking_id,
  listing_id,
  booking_status,
  customer_category
FROM {{ref("enr_bookings")}}