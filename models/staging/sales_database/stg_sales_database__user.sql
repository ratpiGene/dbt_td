WITH source AS (
    SELECT
        ctid_fivetran_id,
        customer_zip_code,
        customer_state,
        user_name,
        row_num,
        customer_city,
        _fivetran_deleted,
        _fivetran_synced
    FROM {{ source('sales_database', 'user') }}
),

deduplicated AS (
    SELECT DISTINCT
        CAST(user_name AS STRING) AS user_id,
        CAST(ctid_fivetran_id AS STRING) AS ctid_fivetran_id,
        CAST(customer_zip_code AS STRING) AS customer_zip_code,
        CAST(customer_state AS STRING) AS customer_state,
        CAST(user_name AS STRING) AS user_name,
        CAST(row_num AS INT64) AS row_num,
        CAST(customer_city AS STRING) AS customer_city,
        CAST(_fivetran_deleted AS BOOL) AS is_deleted,
        CAST(_fivetran_synced AS TIMESTAMP) AS fivetran_synced_at
    FROM source
)

SELECT *
FROM deduplicated