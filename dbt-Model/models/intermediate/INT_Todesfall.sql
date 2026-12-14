SELECT
    t.*,
    b.ANZAHL_BEVOELKERUNG
FROM {{ ref("Stg_Todesfall") }} AS t

LEFT JOIN (
    SELECT 
        JAHR,
        GESCHLECHTSCODE,
        ALTER_ID,
        SUM(ANZAHL) AS ANZAHL_BEVOELKERUNG
    FROM {{ ref("Stg_Bevoelkerung") }}
    GROUP BY 
        JAHR,
        GESCHLECHTSCODE,
        ALTER_ID
) AS b

    ON t.JAHR = b.JAHR
    AND t.GESCHLECHTSCODE = b.GESCHLECHTSCODE
    AND t.ALTER_ID = b.ALTER_ID