-- Dimension für die geografische Analyse

SELECT
    Region_ID,
    Regionname,
    Regionsebene

FROM {{ ref('Stg_Regionen') }}