-- records are not unique. doesnt have primary key

with
    source as (
        select * 
        from {{ source("zipline", "fulfillment") }}
),
    
final as (
    select
        distribution_site_id,
        facility_id,
        product_ids,
        nvl(facility_type, 'unknown') as facility_type,
        priority,
        created_time,
        canceled_time,
        delivery_time,
        flight_time, -- what is  this ? 
        estimated_latitude,
        estimated_longitude
    from source

    )

select *, 
{{ dbt_utils.generate_surrogate_key(['distribution_site_id', 'facility_id', 'product_ids', 'created_time'])}} as fulfillment_id -- create primary key


from final
-- qualify row_number() over (partition by distribution_site_id,facility_id,product_ids, created_time order by distribution_site_id,facility_id,product_ids,created_time ) > 1
