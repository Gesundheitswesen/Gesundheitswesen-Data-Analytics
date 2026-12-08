SELECT
    Alter_ID,
    Altersgruppe,
    Alter_Von,
    Alter_Bis_Unter

FROM {{ source('AWS', 'DIM_ALTER') }}