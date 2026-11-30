-- Monthly revenue growth (MoM)
with monthly_revenue as (
    select
        d.ym,
        sum(f.total_amount) as revenue
    from {{ ref('fact_sales') }} as f
    inner join {{ ref('dim_date') }} as d
        on f.date_key = d.date_key
    group by d.ym
),

revenue_growth as (
    select
        ym,
        revenue,
        lag(revenue) over (order by ym) as previous_revenue
    from monthly_revenue
)

select
    ym,
    revenue,
    previous_revenue,
    revenue - previous_revenue as revenue_change,
    round(
        (revenue - previous_revenue) * 100.0
        / nullif(previous_revenue, 0),
        2
    ) as growth_pct
from revenue_growth
order by ym