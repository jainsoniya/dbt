-- unique product_id present
-- some nulls in sub_caterogy. Replaced with "unknown"

with source as (
select *
from {{ source('zipline', 'products') }}

)

, final as (
    select 
        product_id,
        category,
        nvl(sub_category, 'unknown') as sub_category
    from source
)

select *
from final
