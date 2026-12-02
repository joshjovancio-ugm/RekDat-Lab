
    

    create  table
      "retail"."dw"."dim_product__dbt_tmp"
  
    
    as (
      select distinct
    product_id,
    product_name,
    category
from "retail"."staging"."stg_products"
    );
    
  