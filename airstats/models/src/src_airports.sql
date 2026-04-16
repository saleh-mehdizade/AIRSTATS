WITH raw_airports AS (
    SELECT *
    FROM 
    {{ source('airstats', 'airports')}}
    )
    SELECT
        id AS airport_id,
        ident as airport_code,
        type as airport_type,
        name as airport_name,
        latitude_deg,
        longitude_deg,
        elevation_ft,
        continent,
        iso_country,
        iso_region,
        municipality,
        scheduled_service,
        gps_code,
        local_code,
        keywords
    FROM 
    raw_airports