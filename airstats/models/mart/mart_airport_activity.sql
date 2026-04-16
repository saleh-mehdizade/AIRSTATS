WITH mart AS (
    SELECT
        CAST(fac.loaded_at AS DATE) AS date_key,
        da.airport_id,
        fac.comment_id,
        da.airport_name,
        da.iso_country AS country,
        da.municipality AS city,
        CAST(fac.comment_date AS DATE) AS comment_date,
        CAST(fac.comment_date AS TIME) AS comment_time,
        CASE 
            WHEN fac.member_nickname IS NULL OR fac.member_nickname = '' THEN 'Anonymous'
            ELSE fac.member_nickname
        END AS commenter_nickname,
        fac.comment_subject,
        fac.comment_body
    FROM {{ ref('fact_airport_comments') }} AS fac
    JOIN {{ ref('dim_airport') }} AS da
      ON fac.airport_id = da.airport_id
),
aggregated AS (
    SELECT
        date_key,
        airport_id,
        airport_name,
        country,
        city,
        COUNT(comment_id) AS total_comments,
        COUNT(DISTINCT commenter_nickname) AS unique_commenters
    FROM mart
    GROUP BY date_key, airport_id, airport_name, country, city
),
final AS (
    SELECT
        agg.date_key,
        agg.airport_id,
        m.comment_id,
        agg.airport_name,
        agg.country,
        agg.city,
        m.comment_date,
        m.comment_time,
        m.commenter_nickname,
        m.comment_subject,
        m.comment_body,
        agg.total_comments,
        agg.unique_commenters,
        CASE 
            WHEN agg.total_comments > 0 THEN ROUND(agg.unique_commenters::DECIMAL / agg.total_comments, 4)
            ELSE 0
        END AS commenter_diversity_ratio
    FROM aggregated as agg
    JOIN mart as m
      ON agg.date_key = m.date_key AND agg.airport_id = m.airport_id
)
SELECT *
FROM final


