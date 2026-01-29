WITH source AS (
    {# 
       Refers to the raw customer table defined in your src_retail.yml 
    #}
    SELECT * FROM {{ source('raw_retail', 'customer') }}
),

renamed AS (
    SELECT
        -- Primary Key
        c_custkey AS customer_id,
        
        -- Customer Attributes
        c_name AS customer_name,
        c_address AS customer_address,
        c_nationkey AS nation_id,
        c_phone AS phone_number,
        c_mktsegment AS market_segment,
        
        -- Financials
        -- Casting to decimal ensures consistency for analytical calculations
        CAST(c_acctbal AS DECIMAL(15, 2)) AS account_balance,
        
        -- Metadata
        c_comment AS comment

    FROM source
)

SELECT * FROM renamed
