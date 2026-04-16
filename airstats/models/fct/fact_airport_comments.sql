{{
  config(
    materialized = 'incremental',
    on_schema_change = 'fail',         
    )
}}
WITH airport_comments AS (
    SELECT DISTINCT
        comment_id,
        airport_id,
        thread_id,
        comment_date,
        member_nickname,
        comment_subject,
        comment_body,
        LENGTH(comment_body) AS comment_length,
        loaded_at
    FROM
        {{ ref('src_airport_comments')}}
)
SELECT *
FROM
    airport_comments
{% if is_incremental() %}
WHERE
    loaded_at > (SELECT MAX(loaded_at) FROM {{ this }})
{% endif %}
