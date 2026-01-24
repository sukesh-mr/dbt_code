
{{config(materialized="table")}}



select 
c.id, 
replace(first_name||' '||last_name,'.','') name,
max(order_date) latest_order_date,
min(order_date) first_order_date,
coalesce(count(o.id),'0') Total_orders
from {{source("datafeed_shared_schema","customers")}} c
left join {{source("datafeed_shared_schema","orders")}} o on o.user_id=c.id
group by 1,2
