SELECT
    EINRICHTUNG_Untergruppe_ID,
    Einrichtung AS EINRICHTUNG_NAME,
    Einrichtung_Gruppe_ID,
    Gruppe AS EINRICHTUNG_GRUPPE_NAME

FROM {{ source('AWS', 'DIM_EINRICHTUNG') }}