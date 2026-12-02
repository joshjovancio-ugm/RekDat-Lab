
    

    create  table
      "retail"."dw"."mart_revenue_growth__dbt_tmp"
  
    
    as (
      with monthly as (
    select
        d.ym,
        sum(f.total_amount) as revenue
    from "retail"."dw"."fact_sales" f
    join "retail"."dw"."dim_date" d on f.date_key = d.date_key
    group by 1
)

select
    ym,
    revenue,
    lag(revenue) over (order by ym)                               as prev_month_revenue,
    revenue - lag(revenue) over (order by ym)                     as revenue_diff,
    round(
        (revenue - lag(revenue) over (order by ym)) * 100.0
        / nullif(lag(revenue) over (order by ym), 0),
        2
    )                                                             as mom_growth_pct
from monthly
order by ym
    );
    
  