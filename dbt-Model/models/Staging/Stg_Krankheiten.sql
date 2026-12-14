SELECT
    Krankheitsbezeichnung As Krankheit_Untergruppe_Name,
    Krankheit_Gruppe_ID,
    Krankheit_Untergruppe_ID

FROM {{ source('AWS', 'DIM_KRANKHEIT') }}