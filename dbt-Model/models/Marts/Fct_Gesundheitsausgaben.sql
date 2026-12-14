-- Faktentabelle für die Analyse der Gesundheitsausgaben

SELECT
    Region_ID,
    Jahr,
    Gesundheitsausgaben_Tsd_EUR,
    Ausgaben_je_Einwohner_EUR,
    Anteil_Deutschland_Prozent,
    Anteil_BIP_Prozent,
    Einkommensleistungen_Tsd_EUR

FROM {{ ref('Stg_Gesundheitsausgaben') }}