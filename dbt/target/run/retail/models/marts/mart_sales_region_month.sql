
    

    create  table
      "retail"."dw"."mart_sales_region_month__dbt_tmp"
  
    
    as (
      select
    d.ym,
    c.region,
    count(distinct f.order_id) as total_orders,
    sum(f.total_amount)        as revenue
from "retail"."dw"."fact_sales" f
join "retail"."dw"."dim_customer" c on f.customer_id = c.customer_id
join "retail"."dw"."dim_date"     d on f.date_key = d.date_key
group by 1, 2
order by 1, 4 desc
    );
    
  