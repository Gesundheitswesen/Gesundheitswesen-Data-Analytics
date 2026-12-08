SELECT
    Region_ID,
    Jahr,
    Geschlechtscode,
    Gruppe_ID AS Krankheit_Gruppe_ID,
    Todesursache_ID,
    Todesursache_Name,
    Anzahl AS Anzahl_der_Gestorbenen,
    Alter_ID

FROM {{ source('AWS', 'TODESFALL') }}
