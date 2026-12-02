
    

    create  table
      "retail"."dw"."mart_monthly_revenue__dbt_tmp"
  
    
    as (
      -- A BI-ready table: the "Analytic Query" from Practice 10, now rebuilt automatically.
select
    d.ym,
    p.category,
    p.product_name,
    sum(f.quantity)     as units_sold,
    sum(f.total_amount) as revenue
from "retail"."dw"."fact_sales"  f
join "retail"."dw"."dim_product" p on f.product_id = p.product_id
join "retail"."dw"."dim_date"    d on f.date_key   = d.date_key
group by all
order by d.ym, revenue desc
    );
    
  