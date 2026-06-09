WITH source AS (
    SELECT
        ctid_fivetran_id,
        seller_zip_code,
        seller_city,
        seller_id,
        seller_state,
        _fivetran_deleted,
        _fivetran_synced
    FROM {{ source('sales_database', 'seller') }}
),

deduplicated AS (
    SELECT DISTINCT
        CAST(ctid_fivetran_id AS STRING) AS ctid_fivetran_id,
        CAST(seller_zip_code AS STRING) AS seller_zip_code,
        CAST(seller_city AS STRING) AS seller_city,
        CAST(seller_id AS STRING) AS seller_id,
        CAST(seller_state AS STRING) AS seller_state,
        CAST(_fivetran_deleted AS BOOL) AS is_deleted,
        CAST(_fivetran_synced AS TIMESTAMP) AS fivetran_synced_at
    FROM source
)

SELECT *
FROM deduplicated