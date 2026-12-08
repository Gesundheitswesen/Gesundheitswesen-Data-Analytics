
SELECT
    0 AS REGION_ID,
    p.*,
    k.Anzahl_Krankenhaeuser,
    k.Betten,
    k.Betten_je_100000_Einwohner,
    k.Patienten,
    k.Patienten_je_100000_Einwohner,
    k.Berechnungs_Belegungstage,
    k.Durchschnittliche_Verweildauer,
    k.Bettenauslastung_Prozent,

    -- Patienten je Arzt
    ROUND(
        k.Patienten / NULLIF(p.Hauptamtliche_Aerzte, 0), 2
    ) AS Anzahl_Patienten_je_Arzt,

    -- Patienten je Pflegekraft
    ROUND(
        k.Patienten / NULLIF(p.Pflegedienst, 0), 2
    ) AS Anzahl_Patienten_je_Pflegekraft,

    -- Ärzte je 100 Betten
    ROUND(
        p.Hauptamtliche_Aerzte * 100.0 / NULLIF(k.Betten, 0), 2
    ) AS Anzahl_Aerzte_je_100_Betten,

    -- Pflegekräfte je 100 Betten
    ROUND(
        p.Pflegedienst * 100.0 / NULLIF(k.Betten, 0), 2
    ) AS Anzahl_Pflegekraefte_je_100_Betten,

    -- Durchschnittliche Bettenzahl je Krankenhaus
    ROUND(
        k.Betten / NULLIF(k.Anzahl_Krankenhaeuser, 0), 2
    ) AS Durchschnittlich_Betten_je_Krankenhaus

FROM {{ ref('Stg_KH_Personal') }} AS p

JOIN {{ ref('Stg_Krankenhaeuser') }} AS k
    ON p.Jahr = k.Jahr    