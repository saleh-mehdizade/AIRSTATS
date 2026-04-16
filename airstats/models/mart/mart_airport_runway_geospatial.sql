WITH base AS (
    SELECT
        da.airport_id,
        da.airport_code,
        da.airport_name,
        da.iso_country AS country_code,
        da.municipality,
        da.airport_type,
        da.latitude_deg AS airport_lat,
        da.longitude_deg AS airport_lon,
        da.elevation_ft AS airport_elev,

        dr.runway_id,
        dr.runway_length_ft AS runway_length,
        dr.runway_width_ft AS runway_width,
        dr.surface_type,
        CASE WHEN dr.is_lighted = 1 THEN TRUE ELSE FALSE END AS is_lighted ,
        CASE WHEN dr.is_closed = 1 THEN TRUE ELSE FALSE END AS is_closed,
        dr.runway_mid_lat,
        dr.runway_mid_lon,
        dr.has_complete_geometry,

        dr.runway_length_ft * dr.runway_width_ft AS runway_area,

        CASE
            WHEN dr.runway_length_ft < 5000 THEN 'short'
            WHEN dr.runway_length_ft BETWEEN 5000 AND 10000 THEN 'medium'
            ELSE 'long'
        END AS length_category,

        ST_DISTANCE(
            ST_POINT(da.longitude_deg, da.latitude_deg),
            ST_POINT(dr.runway_mid_lon, dr.runway_mid_lat)
        ) / 1000 AS distance_from_airport_center_km

    FROM  {{ ref('dim_airport') }} da
    JOIN {{ ref('dim_runways') }} dr
        ON dr.airport_id = da.airport_id
)

SELECT
    *,
    CASE 
        WHEN distance_from_airport_center_km > 5 THEN 'far'
        WHEN distance_from_airport_center_km > 1 THEN 'medium'
        ELSE 'centered'
    END AS airport_runway_offset_category
FROM base