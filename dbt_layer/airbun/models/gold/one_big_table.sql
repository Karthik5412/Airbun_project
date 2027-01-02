{{
config(
    materialized='incremental',
    schema='gold',
    unique_key='booking_id',
    incremental_strategy='merge',
    on_schema_change='add_new_columns'
)
}}

{% set configurations = [
  {
    "table" : "AIRBUN.SILVER.ENR_BOOKINGS",
    "columns" : "b.* except(created_at)",
    "alias" : "b"
  },
  
  {
    "table" : "AIRBUN.SILVER.ENR_LISTINGS",
    "columns" : "l.* except(listing_id,created_at, load_at)",
    "alias" : "l",
    "join_clause" : "b.listing_id = l.listing_id"
  },
  {
    "table" : "AIRBUN.SILVER.ENR_HOSTS",
    "columns" : "h.* except(host_id,created_at, load_at)",
    "alias" : "h",
    "join_clause" : "l.host_id = h.host_id"
  }
]%}

SELECT 
  {% for con in configurations %}
    {{con["columns"]}} {% if not loop.last %} , {% endif%}
  {% endfor %}
FROM 
  {% for con in configurations %}
  {% if not loop.first %}
    LEFT JOIN {{con["table"]}} as {{ con["alias"]}} ON {{con["join_clause"]}}
  {% else %}
    {{ con["table"]}} as {{ con["alias"]}}
  {%endif%}
  {% endfor %}
{% if is_incremental() %}

WHERE b.load_at > (SELECT MAX(load_at) FROM {{ this }})
{% endif %}