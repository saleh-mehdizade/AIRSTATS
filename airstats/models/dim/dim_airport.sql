WITH dim_airports AS (
    SELECT 
        airport_id,
        airport_code,
        airport_type,
        airport_name,
        iso_country,
        municipality,
        LATITUDE_DEG,
        LONGITUDE_DEG,
        ELEVATION_FT
    FROM 
    {{ ref('src_airports')}}
)
SELECT *
FROM
    dim_airports