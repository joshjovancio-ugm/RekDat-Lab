
  
  create view "retail"."staging"."stg_products__dbt_tmp" as (
    select
    cast(trim(product_id) as integer) as product_id,
    trim(product_name)                as product_name,
    trim(category)                    as category
from "retail"."raw"."products"
  );
