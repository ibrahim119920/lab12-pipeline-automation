-- top 5 produk per kategori
with rev as (
    select
        product_id, 
        sum(total_amount) as product_revenue
    from {{ ref('fact_sales') }} 
    group by product_id
),

ranked_products as (
    select 
        row_number() over (partition by p.category order by rev.product_revenue desc) as category_rank,
        rev.product_id as product_id,
        p.category,
        p.product_name,
        rev.product_revenue as revenue
    from rev
    inner join {{ ref('dim_product') }} p 
        on rev.product_id = p.product_id
)

select * 
from ranked_products
where category_rank <= 5
order by category, category_rank
