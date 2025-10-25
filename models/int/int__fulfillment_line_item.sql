with product_flatten as (
select 
        fulfillment_id,
        distribution_site_id,
        facility_id,
        product_ids_flatten.value as product_id,
        facility_type,
        priority,
        created_time,
        canceled_time,
        delivery_time,
        flight_time, -- what is  this ? 
        estimated_latitude,
        estimated_longitude

from {{ ref('stg__fulfillments') }},
 LATERAL SPLIT_TO_TABLE(product_ids, ',') product_ids_flatten -- flattening product_ids

 group by all -- remove duplicates, if any
)

, final as (
select *,
{{ dbt_utils.generate_surrogate_key(['fulfillment_id', 'product_id'])}} as fulfillment_line_item_id
from product_flatten
 
)

select * 
from final
--  qualify row_number() over (partition by order_id, product_id order by order_id, product_id) > 1

-- order by distribution_site_id,facility_id,product_id,created_time