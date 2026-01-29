{{
  config(
    materialized='incremental',
    unique_key='order_id'
  )
}}

with orders as (
    select * from {{ ref('stg_orders') }}
    {% if is_incremental() %}
    where order_date >= (select max(order_date) from {{ this }})
    {% endif %}
),

lineitem as (
    select
        order_id,
        sum(extended_price) as gross_item_sales_amount,
        sum(extended_price * (1 - discount_percentage)) as item_discount_amount,
        sum(extended_price * (1 - discount_percentage) * (1 + tax_rate)) as net_item_sales_amount,
        count(lineitem_id) as total_items
    from {{ ref('stg_lineitem') }}
    group by 1
),

final as (
    select
        o.order_id,
        o.customer_id,
        o.order_date,
        o.order_status, -- Matches the name in stg_orders
        l.total_items,
        l.gross_item_sales_amount,
        l.item_discount_amount,
        l.net_item_sales_amount
    from orders o
    left join lineitem l on o.order_id = l.order_id
)

select * from final
