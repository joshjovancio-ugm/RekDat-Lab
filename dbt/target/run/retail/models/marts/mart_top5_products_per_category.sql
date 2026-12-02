
    

    create  table
      "retail"."dw"."mart_top5_products_per_category__dbt_tmp"
  
    
    as (
      with product_sales as (
    select
        p.category,
        p.product_id,
        p.product_name,
        sum(f.quantity)     as total_quantity,
        sum(f.total_amount) as total_revenue
    from "retail"."dw"."fact_sales" f
    join "retail"."dw"."dim_product" p on f.product_id = p.product_id
    group by 1, 2, 3
)

select
    category,
    product_id,
    product_name,
    total_quantity,
    total_revenue,
    row_number() over (
        partition by category
        order by total_revenue desc
    ) as rank_in_category
from product_sales
qualify rank_in_category <= 5
order by category, rank_in_category
    );
    
  