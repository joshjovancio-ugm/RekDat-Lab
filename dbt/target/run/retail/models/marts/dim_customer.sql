
    

    create  table
      "retail"."dw"."dim_customer__dbt_tmp"
  
    
    as (
      select distinct
    customer_id,
    customer_name,
    region
from "retail"."staging"."stg_customers"
    );
    
  