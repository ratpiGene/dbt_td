with
    source as (
        select
            ctid_fivetran_id,
            feedback_form_sent_date,
            feedback_answer_date,
            feedback_id,
            order_id,
            feedback_score,
            _fivetran_deleted,
            _fivetran_synced
        from {{ source("sales_database", "feedback") }}
    ),

    deduplicated as (
        select distinct
            concat(cast(order_id as string), '-', cast(feedback_id as string)) as feedback_pk,
            cast(ctid_fivetran_id as string) as ctid_fivetran_id,
            cast(feedback_form_sent_date as timestamp) as feedback_form_sent_at,
            cast(feedback_answer_date as timestamp) as feedback_answered_at,
            cast(feedback_id as string) as feedback_id,
            cast(order_id as string) as order_id,
            cast(feedback_score as int64) as feedback_score,
            cast(_fivetran_deleted as bool) as is_deleted,
            cast(_fivetran_synced as timestamp) as fivetran_synced_at
        from source
    )

select *
from deduplicated
