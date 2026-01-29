WITH source AS (
    SELECT * FROM {{ source('raw_retail', 'lineitem') }}
),

renamed AS (
    SELECT
        -- Primary Keys / Foreign Keys
        {{ dbt_utils.generate_surrogate_key(['l_orderkey', 'l_linenumber']) }} AS lineitem_id,
        l_orderkey AS order_id,
        l_partkey AS part_id,
        l_suppkey AS supplier_id,
        l_linenumber AS line_number,

        -- Quantities and Prices
        l_quantity AS quantity,
        l_extendedprice AS extended_price,
        l_discount AS discount_percentage,
        l_tax AS tax_rate,

        -- Status and Dates
        l_returnflag AS return_flag,
        l_linestatus AS line_status,
        l_shipdate AS ship_date,
        l_commitdate AS commit_date,
        l_receiptdate AS receipt_date,
        
        -- Shipping Info
        l_shipinstruct AS shipping_instructions,
        l_shipmode AS shipping_mode,
        l_comment AS comment

    FROM source
)

SELECT * FROM renamed
