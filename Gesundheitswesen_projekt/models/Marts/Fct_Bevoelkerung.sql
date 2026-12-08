-- Faktentabelle für die Analyse der Bevölkerungsentwicklung

SELECT
    Bevoelkerung_ID,
    Region_ID,
    Quell_Regionscode,
    Regionsebene,
    Jahr,
    Geschlechtscode,
    Alter_ID,
    Anzahl

FROM {{ ref('Stg_Bevoelkerung') }}