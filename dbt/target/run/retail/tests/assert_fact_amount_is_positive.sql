
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  -- A "singular" test: any row returned = test FAILS.
select *
from "retail"."dw"."fact_sales"
where total_amount < 0
   or price is null
  
  
      
    ) dbt_internal_test