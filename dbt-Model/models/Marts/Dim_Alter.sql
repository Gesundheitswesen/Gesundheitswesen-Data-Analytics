-- Dimension für die Analyse nach Altersgruppen

SELECT
    Alter_ID,
    Altersgruppe,
    Alter_Von,
    Alter_Bis_Unter

FROM {{ ref('Stg_Alter') }}