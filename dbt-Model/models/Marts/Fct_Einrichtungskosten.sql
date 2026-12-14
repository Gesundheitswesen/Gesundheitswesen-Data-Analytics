-- Faktentabelle für Krankheitskosten nach Versorgungseinrichtungen

SELECT
    Region_ID,
    Jahr,
    Geschlechtscode,
    Einrichtung_Gruppe_ID,
    Einrichtungs_Untergruppe_ID,
    Krankheit_Gruppe_ID,
    Krankheit_Untergruppe_ID,
    Kosten_Mio_EUR

FROM {{ ref('Stg_Einrichtungskosten') }}