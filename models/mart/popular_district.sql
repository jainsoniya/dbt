  -- Top 3 disctricts
  
    select 
        district,
         count( distinct fulfillment_id) as fulfillment_count,
        dense_rank () over (order by fulfillment_count desc) as ranks

    from {{ ref('product_fulfillments') }}


group by all
  qualify ranks <= 3
order by 2 desc
