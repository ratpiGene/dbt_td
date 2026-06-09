WITH source AS (
    SELECT
        ctid_fivetran_id,
        order_status,
        order_date,
        pickup_date,
        user_name,
        order_approved_date,
        estimated_time_delivery,
        order_id,
        delivered_date,
        _fivetran_deleted,
        _fivetran_synced
    FROM {{ source('sales_database', 'order') }}
),

deduplicated AS (
    SELECT DISTINCT
        CAST(ctid_fivetran_id AS STRING) AS ctid_fivetran_id,
        CAST(order_status AS STRING) AS order_status,
        CAST(order_date AS TIMESTAMP) AS ordered_at,
        CAST(pickup_date AS TIMESTAMP) AS picked_up_at,
        CAST(user_name AS STRING) AS user_name,
        CAST(order_approved_date AS TIMESTAMP) AS order_approved_at,
        CAST(estimated_time_delivery AS TIMESTAMP) AS estimated_delivery_at,
        CAST(order_id AS STRING) AS order_id,
        CAST(delivered_date AS TIMESTAMP) AS delivered_at,
        CAST(_fivetran_deleted AS BOOL) AS is_deleted,
        CAST(_fivetran_synced AS TIMESTAMP) AS fivetran_synced_at
    FROM source
)

SELECT *
FROM deduplicated