-- Dimension für die Analyse gesundheitlicher und sozioökonomischer Indikatoren

SELECT
    INDIKATOR_ID, 
    INDIKATORNAME, 
    EINHEIT

FROM {{ ref('Stg_Indikatoren') }}