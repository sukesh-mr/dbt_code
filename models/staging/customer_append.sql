{{config(materialized='incremental',incremental_strategy='merge',unique_key ='id',transient=false)}}

select * from {{source("datafeed_shared_schema","customers")}}