-- Dimension für die Analyse nach Krankheitsgruppen und Untergruppen

SELECT
    Krankheit_Untergruppe_ID,
    Krankheit_Untergruppe_Name,
    Krankheit_Gruppe_ID

FROM {{ ref('Stg_Krankheiten') }}