-- Faktentabelle für die Analyse der Todesfälle

SELECT
    Region_ID,
    Jahr,
    Geschlechtscode,
    Krankheit_Gruppe_ID,
    Todesursache_ID,
    Todesursache_Name,
    Anzahl_der_Gestorbenen,
    Alter_ID,
    ANZAHL_BEVOELKERUNG

FROM {{ ref('INT_Todesfall') }}