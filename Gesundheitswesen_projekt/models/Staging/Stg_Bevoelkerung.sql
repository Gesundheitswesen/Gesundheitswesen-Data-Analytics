SELECT
    Bevoelkerung_ID,
    Region_ID,
    Quell_Regionscode,
    Regionsebene,
    Jahr,
    Geschlechtscode,
    Anzahl,
    Alter_ID

FROM {{ source('AWS', 'BEVOELKERUNG_KREIS_ALTER') }}