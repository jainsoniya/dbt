    select 
        category,
        --  sub_category,
         count(product_id)  as product_count
      

    from {{ ref('product_fulfillments') }}

    where 1=1
     and category = 'Vaccines'
    and sub_category != 'Consumables'
    and true_facility_type = 'Hospital'
    and date_trunc('year',delivery_time)::date = '2022-01-01'

group by all