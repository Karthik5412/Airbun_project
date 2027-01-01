{{
  config(
    materialialized = "ephemeral",
  )
}}


select 
  listing_id,
  host_id,
  property_type,
  room_type,
  city,
  country,
  accommodates,
  bedrooms,
  bathrooms
FROM {{ref("enr_listings")}}