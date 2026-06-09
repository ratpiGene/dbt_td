WITH source AS (
    SELECT
        ctid_fivetran_id,
        payment_type,
        payment_installments,
        payment_value,
        payment_sequential,
        order_id,
        _fivetran_deleted,
        _fivetran_synced
    FROM {{ source('sales_database', 'payment') }}
),

deduplicated AS (
    SELECT DISTINCT
        CONCAT(CAST(order_id AS STRING), '-', CAST(payment_sequential AS STRING)) AS payment_id,
        CAST(ctid_fivetran_id AS STRING) AS ctid_fivetran_id,
        CAST(payment_type AS STRING) AS payment_type,
        CAST(payment_installments AS INT64) AS payment_installments,
        CAST(payment_value AS FLOAT64) AS payment_value,
        CAST(payment_sequential AS INT64) AS payment_sequential,
        CAST(order_id AS STRING) AS order_id,
        CAST(_fivetran_deleted AS BOOL) AS is_deleted,
        CAST(_fivetran_synced AS TIMESTAMP) AS fivetran_synced_at
    FROM source
)

SELECT *
FROM deduplicated