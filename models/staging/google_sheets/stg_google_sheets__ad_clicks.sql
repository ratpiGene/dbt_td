WITH source AS (
    SELECT
        date,
        platform_id,
        platform_name,
        clicks
    FROM {{ source('google_sheets', 'ad_clicks') }}
),

deduplicated AS (
    SELECT DISTINCT
        PARSE_DATE('%Y-%m-%d', date) AS date,
        CAST(platform_id AS STRING) AS platform_id,
        CAST(platform_name AS STRING) AS platform_name,
        CAST(clicks AS INT64) AS clicks
    FROM source
)

SELECT *
FROM deduplicated