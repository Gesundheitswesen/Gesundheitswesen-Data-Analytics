-- Faktentabelle für Krankheitskosten nach Alter und Geschlecht

SELECT
    JAHR ,
    GESCHLECHTSCODE ,
    ALTER_ID ,
    KRANKHEITSBEZEICHNUNG ,
    KRANKHEIT_Gruppe_ID ,
    KRANKHEIT_Untergruppe_ID ,
    KOSTEN_MIO_EUR

FROM {{ ref('Stg_Krankheitskosten') }}