WITH source AS (
    SELECT
        date,
        platform_id,
        sales
    FROM {{ source('google_sheets', 'sales_data') }}
),

deduplicated AS (
    SELECT DISTINCT
        PARSE_DATE('%Y-%m-%d', date) AS date,
        CAST(platform_id AS STRING) AS platform_id,
        CAST(sales AS INT64) AS sales
    FROM source
)

SELECT *
FROM deduplicated