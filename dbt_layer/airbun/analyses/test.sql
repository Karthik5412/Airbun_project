-- select booking_id,count(*) from 
-- airbun._bronze.bookings_view
-- group by booking_id
-- Order by booking_id desc

-- select * from airbun.silver.enr_hosts 

-- select 
--   host_id, host_name, country, 
--   count(*) as total_bookings,
--   max(load_at) as last_booking_load_at
-- from {{ref('one_big_table')}}
-- group by all 
-- order by total_bookings desc


select * from {{ref("one_big_table")}}