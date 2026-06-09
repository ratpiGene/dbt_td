WITH source AS (
    SELECT
        ctid_fivetran_id,
        quantity,
        shipping_cost,
        price,
        product_id,
        pickup_limit_date,
        order_id,
        seller_id,
        _fivetran_deleted,
        _fivetran_synced
    FROM {{ source('sales_database', 'order_item') }}
),

deduplicated AS (
    SELECT DISTINCT
        CONCAT(CAST(order_id AS STRING), '-', CAST(product_id AS STRING), '-', CAST(seller_id AS STRING)) AS order_item_id,
        CAST(ctid_fivetran_id AS STRING) AS ctid_fivetran_id,
        CAST(quantity AS INT64) AS quantity,
        CAST(shipping_cost AS FLOAT64) AS shipping_cost,
        CAST(price AS FLOAT64) AS price,
        CAST(product_id AS STRING) AS product_id,
        CAST(pickup_limit_date AS TIMESTAMP) AS pickup_limit_at,
        CAST(order_id AS STRING) AS order_id,
        CAST(seller_id AS STRING) AS seller_id,
        CAST(_fivetran_deleted AS BOOL) AS is_deleted,
        CAST(_fivetran_synced AS TIMESTAMP) AS fivetran_synced_at
    FROM source
)

SELECT *
FROM deduplicated