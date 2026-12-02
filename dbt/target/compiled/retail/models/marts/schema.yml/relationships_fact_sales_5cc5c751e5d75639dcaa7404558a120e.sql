
    
    

with child as (
    select customer_id as from_field
    from "retail"."dw"."fact_sales"
    where customer_id is not null
),

parent as (
    select customer_id as to_field
    from "retail"."dw"."dim_customer"
)

select
    from_field

from child
left join parent
    on child.from_field = parent.to_field

where parent.to_field is null


