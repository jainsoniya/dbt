with fulfillments as (
    select *
    from {{ ref('int__fulfillment_line_item') }}

)

, products as (
    select *
    from {{ ref('stg__products') }}

)
, facilities as (
    select *
    from {{ ref('stg__facilities') }}
)

, final as (
    select 
    fulfillments.*,
    case when created_time < delivery_time then timediff('minute', created_time, delivery_time) else 0 end as time_to_delivery,
    products.category,
    products.sub_category,        
    facilities.country,
    facilities.district, 
    facilities.facility_type as true_facility_type,
    facilities.time_operationalized,
    facilities.km_to_alt_product_supply_warehouse,
    current_timestamp() as _loaded_at
  
    from fulfillments
     left join products on products.product_id = fulfillments.product_id
    left join facilities on facilities.facility_id = fulfillments.facility_id


group by all


)

select *
from final



-- qualify row_number() over (partition by fulfillment_line_item_id order by fulfillment_line_item_id) > 1