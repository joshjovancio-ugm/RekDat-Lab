
    

    create  table
      "retail"."dw"."mart_top_customers__dbt_tmp"
  
    
    as (
      select
    c.customer_id,
    c.customer_name,
    c.region,
    count(distinct f.order_id) as total_orders,
    sum(f.total_amount)        as total_spending
from "retail"."dw"."fact_sales" f
join "retail"."dw"."dim_customer" c on f.customer_id = c.customer_id
group by 1, 2, 3
order by total_spending desc
    );
    
  