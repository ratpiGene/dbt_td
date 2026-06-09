WITH source AS (
    SELECT
        ctid_fivetran_id,
        product_height_cm,
        product_id,
        product_weight_g,
        product_photos_qty,
        product_width_cm,
        product_category,
        product_name_lenght,
        product_description_lenght,
        product_length_cm,
        _fivetran_deleted,
        _fivetran_synced
    FROM {{ source('sales_database', 'product') }}
),

deduplicated AS (
    SELECT DISTINCT
        CAST(ctid_fivetran_id AS STRING) AS ctid_fivetran_id,
        CAST(product_height_cm AS FLOAT64) AS product_height_cm,
        CAST(product_id AS STRING) AS product_id,
        CAST(product_weight_g AS FLOAT64) AS product_weight_g,
        CAST(product_photos_qty AS INT64) AS product_photos_qty,
        CAST(product_width_cm AS FLOAT64) AS product_width_cm,
        CAST(product_category AS STRING) AS product_category,
        CAST(product_name_lenght AS INT64) AS product_name_length,
        CAST(product_description_lenght AS INT64) AS product_description_length,
        CAST(product_length_cm AS FLOAT64) AS product_length_cm,
        CAST(_fivetran_deleted AS BOOL) AS is_deleted,
        CAST(_fivetran_synced AS TIMESTAMP) AS fivetran_synced_at
    FROM source
)

SELECT *
FROM deduplicated