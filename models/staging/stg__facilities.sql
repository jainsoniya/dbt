-- facility_id 615695 is not unique. chances that they have multiple facility_type
-- few null facility_type. Replaced with "unknown"


with source as (
select *
from {{ source('zipline', 'facilities') }}

)

, final as (
    select 
        facility_id,
        country,
        nvl(district, 'unknown') as district, 
        nvl(facility_type,'unknown') as facility_type,
        time_operationalized,
        coalesce(km_to_alt_product_supply_warehouse,0) as km_to_alt_product_supply_warehouse,
        -- assuming the way to remove duplicates to have latest time_operationalized facility that has closest alternate supply warehouse
        row_number() over (partition by facility_id order by time_operationalized desc, km_to_alt_product_supply_warehouse asc) as dedups 

    from source

    qualify dedups = 1 
)

select *
from final
--  qualify row_number() over (partition by facility_id order by facility_id) > 1