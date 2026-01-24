{% snapshot customer_snap_check%}

{{ config(strategy='check',unique_key='customer_id',check_cols=['email','phone_number','status'])}}


select * from {{source("datafeed_shared_schema",'customer_snap')}}

{% endsnapshot%}