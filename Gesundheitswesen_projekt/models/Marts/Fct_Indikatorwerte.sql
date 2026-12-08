-- Faktentabelle für gesundheitliche und sozioökonomische Indikatoren

SELECT
    Wert_ID,
    Indikator_ID,
    Region_ID,
    Jahr,
    Geschlechtscode,
    Wert

FROM {{ ref('Stg_Indikatorwerte') }}