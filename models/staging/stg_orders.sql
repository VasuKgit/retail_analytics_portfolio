-- models/staging/stg_orders.sql
with source as (
    select * from {{ source('raw_retail', 'orders') }}
)

select
    o_orderkey as order_id,
    o_custkey as customer_id,
    o_orderstatus as order_status, -- Note the name here
    o_totalprice as total_price,
    o_orderdate as order_date,
    o_orderpriority as order_priority
from source
