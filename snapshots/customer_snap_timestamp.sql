{% snapshot customer_snap_timestamp%}

{{ config(strategy='timestamp',unique_key='customer_id',updated_at='load_date' )}}

select * from {{source("datafeed_shared_schema","customer_snap")}}

{% endsnapshot%}