WITH source AS (
    SELECT
        date,
        platform_id,
        platform_name,
        clicks,
        sales,
        conversion_rate
    FROM {{ source('google_sheets', 'ad_performance') }}
),

deduplicated AS (
    SELECT DISTINCT
        CAST(date AS DATE) AS date,
        CAST(platform_id AS STRING) AS platform_id,
        CAST(platform_name AS STRING) AS platform_name,
        CAST(clicks AS INT64) AS clicks,
        CAST(sales AS INT64) AS sales,
        CAST(conversion_rate AS FLOAT64) AS conversion_rate
    FROM source
)

SELECT *
FROM deduplicated