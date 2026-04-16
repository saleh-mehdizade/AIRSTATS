WITH runways AS (
    SELECT
        id as runway_id,
        airport_ref AS airport_id,
        airport_ident AS airport_code,

        length_ft AS runway_length_ft,
        width_ft AS runway_width_ft,
        surface AS surface_type,
        lighted AS is_lighted,
        closed AS is_closed,

        le_ident,
        le_latitude_deg AS le_latitude,
        le_longitude_deg AS le_longitude,
        le_elevation_ft AS le_elevation_ft,
        le_heading_degt AS le_heading_deg,
        le_displaced_threshold_ft AS le_displaced_threshold_ft,

        he_ident ,
        he_latitude_deg AS he_latitude,
        he_longitude_deg AS he_longitude,
        he_elevation_ft AS he_elevation_ft,
        he_heading_degt AS he_heading_deg,
        he_displaced_threshold_ft AS he_displaced_threshold_ft

    FROM {{ source('airstats', 'runways')}}
)

SELECT *
FROM runways