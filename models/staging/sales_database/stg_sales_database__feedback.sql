WITH source AS (
    SELECT
        ctid_fivetran_id,
        feedback_form_sent_date,
        feedback_answer_date,
        feedback_id,
        order_id,
        feedback_score,
        _fivetran_deleted,
        _fivetran_synced
    FROM {{ source('sales_database', 'feedback') }}
),

deduplicated AS (
    SELECT DISTINCT
        CAST(ctid_fivetran_id AS STRING) AS ctid_fivetran_id,
        CAST(feedback_form_sent_date AS TIMESTAMP) AS feedback_form_sent_at,
        CAST(feedback_answer_date AS TIMESTAMP) AS feedback_answered_at,
        CAST(feedback_id AS STRING) AS feedback_id,
        CAST(order_id AS STRING) AS order_id,
        CAST(feedback_score AS INT64) AS feedback_score,
        CAST(_fivetran_deleted AS BOOL) AS is_deleted,
        CAST(_fivetran_synced AS TIMESTAMP) AS fivetran_synced_at
    FROM source
)

SELECT *
FROM deduplicated