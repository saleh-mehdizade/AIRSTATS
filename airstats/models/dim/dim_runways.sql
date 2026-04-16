WITH runways AS (
    SELECT *
    FROM {{ ref('src_runways') }}
)

SELECT
    runway_id,
    airport_id,
    airport_code,
    runway_length_ft,
    runway_width_ft,
    surface_type,
    is_lighted,
    is_closed,

    le_ident,
    le_latitude,
    le_longitude,
    le_elevation_ft,
    le_heading_deg,
    le_displaced_threshold_ft,

    he_ident,
    he_latitude,
    he_longitude,
    he_elevation_ft,
    he_heading_deg,
    he_displaced_threshold_ft,

    CASE
        WHEN le_latitude IS NOT NULL
         AND he_latitude IS NOT NULL
         AND le_longitude IS NOT NULL
         AND he_longitude IS NOT NULL
        THEN TRUE
        ELSE FALSE
    END AS has_complete_geometry,

    CASE
        WHEN le_latitude IS NOT NULL AND he_latitude IS NOT NULL
         AND le_longitude IS NOT NULL AND he_longitude IS NOT NULL
        THEN (le_latitude + he_latitude) / 2
        ELSE NULL
    END AS runway_mid_lat,

    CASE
        WHEN le_latitude IS NOT NULL AND he_latitude IS NOT NULL
         AND le_longitude IS NOT NULL AND he_longitude IS NOT NULL
        THEN (le_longitude + he_longitude) / 2
        ELSE NULL
    END AS runway_mid_lon

FROM runways