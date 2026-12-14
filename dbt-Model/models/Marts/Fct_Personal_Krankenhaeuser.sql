-- Faktentabelle für die Analyse des Krankenhauspersonals

SELECT
    REGION_ID,
    Jahr,
    Personal_Gesamt,
    Hauptamtliche_Aerzte,
    Nichtaerztliches_Personal,
    Pflegedienst,
    Personal_Ausbildung_Schueler_Rest,
    Anzahl_Krankenhaeuser,
    Betten,
    Betten_je_100000_Einwohner,
    Patienten,
    Patienten_je_100000_Einwohner,
    Berechnungs_Belegungstage,
    Durchschnittliche_Verweildauer,
    Bettenauslastung_Prozent,
    Anzahl_Patienten_je_Arzt,
    Anzahl_Patienten_je_Pflegekraft,
    Anzahl_Aerzte_je_100_Betten,
    Anzahl_Pflegekraefte_je_100_Betten,
    Durchschnittlich_Betten_je_Krankenhaus

FROM {{ ref('INT_Personal_Krankenhaus') }}