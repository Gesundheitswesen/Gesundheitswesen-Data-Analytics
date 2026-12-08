SELECT
    Krankheit_Gruppe_ID,
    Custom AS Gruppe_Name,
    Todesursache AS Todesursache_ID

FROM {{ source('AWS', 'MAPPING_TODESFALL') }}