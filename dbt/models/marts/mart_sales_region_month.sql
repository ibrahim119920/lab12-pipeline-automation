-- Sales per region per month
select
    d.ym,
    c.region,
    count(distinct f.order_id) as orders,
    sum(f.quantity) as units_sold,
    sum(f.total_amount) as revenue
from {{ ref('fact_sales') }} as f
inner join {{ ref('dim_customer') }} as c
    on f.customer_id = c.customer_id
inner join {{ ref('dim_date') }} as d
    on f.date_key = d.date_key
group by
    d.ym,
    c.region
order by
    d.ym,
    revenue desc