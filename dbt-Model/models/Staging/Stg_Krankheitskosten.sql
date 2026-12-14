-- Aufbereitung der Krankheitskosten nach Alter und Geschlecht

SELECT
    JAHR ,
    GESCHLECHTSCODE ,
    ALTER_ID ,
    KRANKHEITSBEZEICHNUNG ,
    KRANKHEIT_Gruppe_ID ,
    KRANKHEIT_Untergruppe_ID ,
    KOSTEN_MIO_EUR 

FROM {{ source('AWS', 'KRANKHEITSKOSTEN') }}