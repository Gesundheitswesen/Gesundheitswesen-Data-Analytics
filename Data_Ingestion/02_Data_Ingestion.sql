-- ============================================================================
-- ABSCHLUSSPROJEKT | Gesundheitswesen in Deutschland
-- 02 | Data Ingestion – RAW-Datenimport aus AWS S3
-- ============================================================================
-- Voraussetzung: 01_Snowflake_Setup.sql erfolgreich ausgeführt; IAM-Zugriff,
-- Stage, Dateiformate und CSV-Dateien geprüft.
-- Ladeverfahren: Erstimport / optionaler Full Refresh.
-- CREATE TABLE IF NOT EXISTS verändert keine vorhandene Tabellenstruktur.
-- TRUNCATE-Anweisungen bleiben bewusst auskommentiert. Sie löschen alle Daten
-- und Lade-Metadaten. Bei einem Ladefehler kann die Tabelle leer bleiben.
-- Nur nach Freigabe und Prüfung der Quelldateien gezielt aktivieren.
-- Ohne TRUNCATE ist COPY INTO kein Full Refresh. Neue/geänderte Dateien können
-- Duplikate verursachen; Ladehistorie und Zieltabellen vor Wiederholung prüfen.
-- Importblöcke einzeln ausführen und Zeilenzahlen mit Quelldaten abgleichen.
-- Fachliche Transformation und Modellierung erfolgen anschließend in dbt.
-- Kein separates LAB-/ORDERS-Übungsbeispiel enthalten.
-- ============================================================================

-- Ausführungskontext auch bei einer neuen SQL-Sitzung setzen.
USE WAREHOUSE GESUNDHEIT_WH;
USE DATABASE GESUNDHEIT_DB;
USE SCHEMA RAW;
SELECT CURRENT_ROLE(), CURRENT_WAREHOUSE(), CURRENT_DATABASE(), CURRENT_SCHEMA();

------------------------------------------------------------------------------
-- 05 | Dimensions- und Referenzdaten (7 Tabellen)
-- ============================================================================

-- 05.01 | DIM_KRANKHEIT

CREATE TABLE IF NOT EXISTS RAW.DIM_KRANKHEIT (
    KRANKHEITSBEZEICHNUNG VARCHAR,
    KRANKHEIT_GRUPPE_ID VARCHAR,
    KRANKHEIT_UNTERGRUPPE_ID VARCHAR
);

-- TRUNCATE TABLE RAW.DIM_KRANKHEIT;  -- Nur bei bewusstem Full Refresh aktivieren.

COPY INTO RAW.DIM_KRANKHEIT
FROM @RAW.S3_GESUNDHEIT_STAGE_NEU
FILES = ('DIM_Krankheit.csv')
FILE_FORMAT = (FORMAT_NAME = 'RAW.CSV_FORMAT_2');

------------------------------------------------------------------------------
-- 05.02 | DIM_ALTER

CREATE TABLE IF NOT EXISTS RAW.DIM_ALTER (
    ALTER_ID VARCHAR,
    ALTERSGRUPPE VARCHAR,
    ALTER_VON INTEGER,
    ALTER_BIS_UNTER INTEGER,
    SORTIERUNG INTEGER
);


-- TRUNCATE TABLE RAW.DIM_ALTER;  -- Nur bei bewusstem Full Refresh aktivieren.

COPY INTO RAW.DIM_ALTER
FROM @RAW.S3_GESUNDHEIT_STAGE_NEU
FILES = ('Dim_Alter.csv')
FILE_FORMAT = (
    FORMAT_NAME = 'RAW.CSV_FORMAT_2'
);

------------------------------------------------------------------------------
-- 05.03 | DIM_GESCHLECHT

CREATE TABLE  IF NOT EXISTS RAW.DIM_GESCHLECHT (
    GESCHLECHTSCODE VARCHAR,
    GESCHLECHT VARCHAR
);

-- TRUNCATE TABLE RAW.DIM_GESCHLECHT;  -- Nur bei bewusstem Full Refresh aktivieren.

COPY INTO RAW.DIM_GESCHLECHT
FROM @RAW.S3_GESUNDHEIT_STAGE_NEU
FILES = ('Dim_Geschlecht.csv')
FILE_FORMAT = (
    FORMAT_NAME = 'RAW.CSV_FORMAT_2'
);

------------------------------------------------------------------------------
-- 05.04 | DIM_EINRICHTUNG

CREATE TABLE IF NOT EXISTS RAW.DIM_EINRICHTUNG (
    EINRICHTUNG_Untergruppe_ID VARCHAR,
    EINRICHTUNG VARCHAR,
    EINRICHTUNG_GRUPPE_ID VARCHAR,
    GRUPPE VARCHAR
);

-- TRUNCATE TABLE RAW.DIM_EINRICHTUNG;  -- Nur bei bewusstem Full Refresh aktivieren.

COPY INTO RAW.DIM_EINRICHTUNG
FROM @RAW.S3_GESUNDHEIT_STAGE_NEU
FILES = ('Dim_Einrichtung.csv')
FILE_FORMAT = (
    FORMAT_NAME = 'RAW.CSV_FORMAT_2'
);

------------------------------------------------------------------------------
-- 05.05 | DIM_REGION

CREATE TABLE IF NOT EXISTS RAW.DIM_REGION (
    REGION_ID INTEGER,
    REGIONNAME VARCHAR,
    REGIONSEBENE VARCHAR
);

-- TRUNCATE TABLE RAW.DIM_REGION;  -- Nur bei bewusstem Full Refresh aktivieren.

COPY INTO RAW.DIM_REGION
FROM @RAW.S3_GESUNDHEIT_STAGE_NEU
FILES = ('Dim_Region.csv')
FILE_FORMAT = (
    FORMAT_NAME = 'RAW.CSV_FORMAT_2'
);

------------------------------------------------------------------------------
-- 05.06 | MAPPING_TODESFALL

CREATE TABLE IF NOT EXISTS RAW.MAPPING_TODESFALL (
    Krankheit_Gruppe_ID VARCHAR,
    Custom VARCHAR,
    Todesursache VARCHAR
);

-- TRUNCATE TABLE RAW.MAPPING_TODESFALL;  -- Nur bei bewusstem Full Refresh aktivieren.

COPY INTO RAW.MAPPING_TODESFALL
FROM @RAW.S3_GESUNDHEIT_STAGE_NEU
FILES = ('DIM_Mapping_Todesfaelle.csv')
FILE_FORMAT = (FORMAT_NAME = 'RAW.CSV_FORMAT_2');


------------------------------------------------------------------------------
-- 05.07 | INDIKATOREN

CREATE TABLE IF NOT EXISTS RAW.INDIKATOREN (
    INDIKATOR_ID INTEGER,
    INDIKATORNAME VARCHAR,
    EINHEIT VARCHAR,
    DATENQUELLE VARCHAR,
    BEVOELKERUNGSBEZUG VARCHAR
);

-- TRUNCATE TABLE RAW.INDIKATOREN;  -- Nur bei bewusstem Full Refresh aktivieren.

COPY INTO RAW.INDIKATOREN
FROM @RAW.S3_GESUNDHEIT_STAGE_NEU
FILES = ('Indikatoren.csv')
FILE_FORMAT = (FORMAT_NAME = 'RAW.CSV_FORMAT_2');

-- 06 | Beobachtungs-, Kosten- und Versorgungsdaten (8 Tabellen)
-- ============================================================================

-- 06.01 | KRANKHEITSKOSTEN

CREATE TABLE IF NOT EXISTS RAW.KRANKHEITSKOSTEN (
    JAHR INTEGER,
    GESCHLECHTSCODE VARCHAR,
    ALTER_ID VARCHAR(20),
    KRANKHEITSBEZEICHNUNG VARCHAR,
    KRANKHEIT_Gruppe_ID VARCHAR,
    KRANKHEIT_Untergruppe_ID VARCHAR,
    KOSTEN_MIO_EUR NUMBER(18,2)
);

-- TRUNCATE TABLE RAW.KRANKHEITSKOSTEN;  -- Nur bei bewusstem Full Refresh aktivieren.

COPY INTO RAW.KRANKHEITSKOSTEN
FROM @RAW.S3_GESUNDHEIT_STAGE_NEU
FILES = ('Krankheitskosten.csv')
FILE_FORMAT = (FORMAT_NAME = 'RAW.CSV_FORMAT_2');


------------------------------------------------------------------------------
-- 06.02 | KOSTEN_EINRICHTUNGEN

CREATE TABLE IF NOT EXISTS RAW.KOSTEN_EINRICHTUNGEN (
    REGION_ID INTEGER,
    JAHR INTEGER,
    GESCHLECHTSCODE VARCHAR,
    EINRICHTUNG_GRUPPE_ID VARCHAR,
    EINRICHTUNGS_UNTERGRUPPE_ID VARCHAR,
    KRANKHEIT_GRUPPE_ID VARCHAR,
    KRANKHEIT_UNTERGRUPPE_ID VARCHAR,
    KOSTEN_MIO_EUR INTEGER
);

-- TRUNCATE TABLE RAW.KOSTEN_EINRICHTUNGEN;  -- Nur bei bewusstem Full Refresh aktivieren.

COPY INTO RAW.KOSTEN_EINRICHTUNGEN
FROM @RAW.S3_GESUNDHEIT_STAGE_NEU
FILES = ('Kosten_Einrichtungen.csv')
FILE_FORMAT = (
    FORMAT_NAME = 'RAW.CSV_FORMAT_2'
);
------------------------------------------------------------------------------
-- 06.03 | TODESFALL

CREATE TABLE IF NOT EXISTS RAW.TODESFALL (
    REGION_ID INTEGER,
    JAHR INTEGER,
    GESCHLECHTSCODE VARCHAR,
    Gruppe_ID VARCHAR,
    Todesursache_ID VARCHAR,
    Todesursache_name VARCHAR,
    ANZAHL INTEGER,
    ALTER_ID VARCHAR
);

-- TRUNCATE TABLE RAW.TODESFALL;  -- Nur bei bewusstem Full Refresh aktivieren.

COPY INTO RAW.TODESFALL
FROM @RAW.S3_GESUNDHEIT_STAGE_NEU
FILES = ('Todesfaelle.csv')
FILE_FORMAT = (FORMAT_NAME = 'RAW.CSV_FORMAT_2');


------------------------------------------------------------------------------
-- 06.04 | KRANKENHAUS

CREATE TABLE IF NOT EXISTS RAW.KRANKENHAUS (
    JAHR INTEGER,
    KRANKENHAEUSER INTEGER,
    BETTEN INTEGER,
    BETTEN_JE_100000_EINWOHNER INTEGER,
    PATIENTEN INTEGER,
    PATIENTEN_JE_100000_EINWOHNER INTEGER,
    BERECHNUNGS_BELEGUNGSTAGE INTEGER,
    DURCHSCHNITTLICHE_VERWEILDAUER NUMBER(5,2),
    BETTENAUSLASTUNG_PROZENT NUMBER(5,2)
);

-- TRUNCATE TABLE RAW.KRANKENHAUS;  -- Nur bei bewusstem Full Refresh aktivieren.

COPY INTO RAW.KRANKENHAUS
FROM (
    SELECT
        $1,
        $2,
        $3,
        $4,
        $5,
        $6,
        $7,
        TO_DECIMAL(REPLACE($8, ',', '.'), 5, 2),
        TO_DECIMAL(REPLACE($9, ',', '.'), 5, 2)
    FROM @RAW.S3_GESUNDHEIT_STAGE_NEU
)
FILES = ('Krankenhaus.csv')
FILE_FORMAT = (FORMAT_NAME = 'RAW.CSV_FORMAT_2');


------------------------------------------------------------------------------
-- 06.05 | FACT_KH_PERSONAL

CREATE TABLE IF NOT EXISTS RAW.FACT_KH_PERSONAL (
    JAHR NUMBER(4,0),
    STICHTAG DATE,
    PERSONAL_GESAMT NUMBER(38,0),
    HAUPTAMTLICHE_AERZTE NUMBER(38,0),
    NICHTAERZTLICHES_PERSONAL NUMBER(38,0),
    PFLEGEDIENST NUMBER(38,0),
    PERSONAL_AUSBILDUNG_SCHUELER_REST NUMBER(38,0)
);

-- TRUNCATE TABLE RAW.FACT_KH_PERSONAL;  -- Nur bei bewusstem Full Refresh aktivieren.

COPY INTO RAW.FACT_KH_PERSONAL
FROM (
    SELECT
        $1::NUMBER(4,0),
        TO_TIMESTAMP_NTZ($3::VARCHAR, 'DD.MM.YYYY HH24:MI')::DATE,
        $4::NUMBER(38,0),
        $5::NUMBER(38,0),
        $6::NUMBER(38,0),
        $7::NUMBER(38,0),
        $8::NUMBER(38,0)
    FROM @RAW.S3_GESUNDHEIT_STAGE_NEU
)
FILES = ('Fact_KH_Personal.csv')
FILE_FORMAT = (FORMAT_NAME = 'RAW.CSV_FORMAT_2');


------------------------------------------------------------------------------
-- 06.06 | FACT_GESUNDHEITSAUSGABEN

CREATE TABLE IF NOT EXISTS RAW.FACT_GESUNDHEITSAUSGABEN (
    REGION_ID NUMBER(38,0),
    JAHR NUMBER(4,0),
    GESUNDHEITSAUSGABEN_TSD_EUR NUMBER(38,0),
    AUSGABEN_JE_EINWOHNER_EUR NUMBER(18,2),
    ANTEIL_DEUTSCHLAND_PROZENT NUMBER(18,2),
    ANTEIL_BIP_PROZENT NUMBER(18,2),
    EINKOMMENSLEISTUNGEN_TSD_EUR NUMBER(38,0)
);

-- TRUNCATE TABLE RAW.FACT_GESUNDHEITSAUSGABEN;  -- Nur bei bewusstem Full Refresh aktivieren.

COPY INTO RAW.FACT_GESUNDHEITSAUSGABEN
FROM (
    SELECT
        $1::NUMBER(38,0),
        $2::NUMBER(4,0),
        $3::NUMBER(38,0),
        REPLACE($4::VARCHAR, ',', '.')::NUMBER(18,2),
        REPLACE($5::VARCHAR, ',', '.')::NUMBER(18,2),
        REPLACE($6::VARCHAR, ',', '.')::NUMBER(18,2),
        $7::NUMBER(38,0)
    FROM @RAW.S3_GESUNDHEIT_STAGE_NEU
)
FILES = ('Fact_Gesundheitsausgaben.csv')
FILE_FORMAT = (FORMAT_NAME = 'RAW.CSV_FORMAT_2');

------------------------------------------------------------------------------
-- 06.07 | BEVOELKERUNG_KREIS_ALTER

CREATE TABLE IF NOT EXISTS RAW.BEVOELKERUNG_KREIS_ALTER (
    BEVOELKERUNG_ID NUMBER(38,0),
    REGION_ID VARCHAR,
    QUELL_REGIONSCODE VARCHAR,
    REGIONSEBENE VARCHAR,
    JAHR NUMBER(4,0),
    GESCHLECHTSCODE VARCHAR,
    ANZAHL NUMBER(38,0),
    ALTER_ID VARCHAR
);

-- TRUNCATE TABLE RAW.BEVOELKERUNG_KREIS_ALTER;  -- Nur bei bewusstem Full Refresh aktivieren.

COPY INTO RAW.BEVOELKERUNG_KREIS_ALTER
FROM (
    SELECT
        $1::NUMBER(38,0),
        $2::VARCHAR,
        $3::VARCHAR,
        $4::VARCHAR,
        $5::NUMBER(4,0),
        $6::VARCHAR,
        $7::NUMBER(38,0),
        $8::VARCHAR
    FROM @RAW.S3_GESUNDHEIT_STAGE_NEU
)
FILES = ('Bevölkerung_Kreis_Alter.csv')
FILE_FORMAT = (FORMAT_NAME = 'RAW.CSV_FORMAT_2');


------------------------------------------------------------------------------
-- 06.08 | INDIKATORWERTE

CREATE TABLE IF NOT EXISTS RAW.INDIKATORWERTE (
    WERT_ID INTEGER,
    INDIKATOR_ID INTEGER,
    REGION_ID INTEGER,
    JAHR INTEGER,
    GESCHLECHTSCODE VARCHAR,
    WERT NUMBER(18,6),
    STATUS VARCHAR
);

-- TRUNCATE TABLE RAW.INDIKATORWERTE;  -- Nur bei bewusstem Full Refresh aktivieren.

COPY INTO RAW.INDIKATORWERTE
FROM (
    SELECT
        $1,
        $2,
        $3,
        $4,
        $5,
        REPLACE($6, ',', '.')::NUMBER(18,6),
        $7
    FROM @RAW.S3_GESUNDHEIT_STAGE_NEU
)
FILES = ('Indikatorwerte.csv')
FILE_FORMAT = (FORMAT_NAME = 'RAW.CSV_FORMAT_2');


-- ============================================================================
-- 07 | Datenvalidierung nach dem RAW-Import
-- ============================================================================

-- Übersicht aller importierten Tabellen
SHOW TABLES IN SCHEMA GESUNDHEIT_DB.RAW;

-- Kontrolle der Zeilenanzahl
SELECT 'DIM_KRANKHEIT' AS TABELLE, COUNT(*) AS ANZAHL
FROM RAW.DIM_KRANKHEIT
UNION ALL
SELECT 'DIM_ALTER', COUNT(*) FROM RAW.DIM_ALTER
UNION ALL
SELECT 'DIM_GESCHLECHT', COUNT(*) FROM RAW.DIM_GESCHLECHT
UNION ALL
SELECT 'DIM_EINRICHTUNG', COUNT(*) FROM RAW.DIM_EINRICHTUNG
UNION ALL
SELECT 'DIM_REGION', COUNT(*) FROM RAW.DIM_REGION
UNION ALL
SELECT 'MAPPING_TODESFALL', COUNT(*) FROM RAW.MAPPING_TODESFALL
UNION ALL
SELECT 'INDIKATOREN', COUNT(*) FROM RAW.INDIKATOREN
UNION ALL
SELECT 'KRANKHEITSKOSTEN', COUNT(*) FROM RAW.KRANKHEITSKOSTEN
UNION ALL
SELECT 'KOSTEN_EINRICHTUNGEN', COUNT(*) FROM RAW.KOSTEN_EINRICHTUNGEN
UNION ALL
SELECT 'TODESFALL', COUNT(*) FROM RAW.TODESFALL
UNION ALL
SELECT 'KRANKENHAUS', COUNT(*) FROM RAW.KRANKENHAUS
UNION ALL
SELECT 'FACT_KH_PERSONAL', COUNT(*) FROM RAW.FACT_KH_PERSONAL
UNION ALL
SELECT 'FACT_GESUNDHEITSAUSGABEN', COUNT(*) FROM RAW.FACT_GESUNDHEITSAUSGABEN
UNION ALL
SELECT 'BEVOELKERUNG_KREIS_ALTER', COUNT(*) FROM RAW.BEVOELKERUNG_KREIS_ALTER
UNION ALL
SELECT 'INDIKATORWERTE', COUNT(*) FROM RAW.INDIKATORWERTE
ORDER BY TABELLE;
