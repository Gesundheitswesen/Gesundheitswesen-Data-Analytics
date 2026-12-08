-- Dimension für die Analyse nach Einrichtungsgruppen und Einrichtungen

SELECT
    EINRICHTUNG_Untergruppe_ID,
    EINRICHTUNG_NAME,
    Einrichtung_Gruppe_ID,
    EINRICHTUNG_GRUPPE_NAME

FROM {{ ref('Stg_Einrichtungen') }}

