-- Top 3 categories
    select 
        category,
         count(product_id)  as product_count,
        dense_rank () over (order by product_count desc) as ranks

    from {{ ref('product_fulfillments') }}


group by all
 qualify ranks <= 3
order by 2 desc
