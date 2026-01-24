{{
    config(materialized='table',
    pre_hook="truncate table {{source('datafeed_shared_schema','customers')}}")
}}

select * from {{source("datafeed_shared_schema","customers")}}