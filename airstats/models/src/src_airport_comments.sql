WITH airport_comments as (
    select
        id as comment_id,
        thread_ref as thread_id,
        airport_ref as airport_id,
        airport_ident as airport_code,
        date as comment_date,
        member_nickname,
        subject as comment_subject,
        body as comment_body,
        loaded_at
    from 
    {{ source('airstats', 'airport_comments')}}
)
select * from airport_comments