WITH source AS (
    SELECT
        event_date,
        event_name,
        event_timestamp,
        event_params,
        user_pseudo_id,
        user_first_touch_timestamp,
        device,
        traffic_source
    FROM {{ source('google_analytics_4', 'events_20210131') }}
),

flattened AS (
    SELECT DISTINCT
        PARSE_DATE('%Y%m%d', event_date) AS event_date,

        CAST(event_name AS STRING) AS event_name,

        TIMESTAMP_MICROS(event_timestamp) AS event_timestamp,

        (
            SELECT value.int_value
            FROM UNNEST(event_params)
            WHERE key = 'ga_session_id'
        ) AS ga_session_id,

        (
            SELECT value.string_value
            FROM UNNEST(event_params)
            WHERE key = 'page_title'
        ) AS page_title,

        (
            SELECT value.string_value
            FROM UNNEST(event_params)
            WHERE key = 'page_location'
        ) AS page_location,

        CAST(user_pseudo_id AS STRING) AS user_pseudo_id,

        TIMESTAMP_MICROS(user_first_touch_timestamp) AS user_first_touch_timestamp,

        CAST(device.web_info.browser AS STRING) AS browser,

        CAST(traffic_source.medium AS STRING) AS traffic_medium,
        CAST(traffic_source.source AS STRING) AS traffic_source,
        CAST(traffic_source.name AS STRING) AS traffic_name

    FROM source
)

SELECT *
FROM flattened