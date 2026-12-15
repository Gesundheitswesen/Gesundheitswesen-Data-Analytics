-- ============================================================================
-- ABSCHLUSSPROJEKT | Gesundheitswesen in Deutschland
-- 01 | Snowflake Setup – Infrastruktur und S3-Anbindung
-- ============================================================================
-- GitHub-Version: AWS-Konto, IAM-Rollenname, Bucket und Prefix anonymisiert.
-- Platzhalter ausschließlich lokal durch autorisierte Werte ersetzen.
-- Keine Zugangsdaten, privaten Schlüssel oder echten Verbindungsdaten committen.
-- Voraussetzungen: berechtigte Snowflake-Rolle, AWS-IAM-Rolle und S3-Bucket.
-- Nur in einer freigegebenen Entwicklungsumgebung ausführen.
-- Bei vorhandenen Objekten deren Konfiguration vor Nutzung prüfen.
-- Nach DESC INTEGRATION die AWS-Trust-Policy konfigurieren und erst dann
-- mit Stage/LIST fortfahren. Ergebnisse von DESC nicht veröffentlichen.
-- SQL-Ausführung kann Cloud-Kosten verursachen.
-- Anschließend: 02_Data_Ingestion.sql.
-- ============================================================================

------------------------------------------------------------------------------
-- 01 | Warehouse: Rechenleistung für SQL und Datenimporte
CREATE WAREHOUSE IF NOT EXISTS GESUNDHEIT_WH
    WAREHOUSE_SIZE = 'X-SMALL'
    AUTO_SUSPEND = 60
    AUTO_RESUME = TRUE
    INITIALLY_SUSPENDED = TRUE;
USE WAREHOUSE GESUNDHEIT_WH;

------------------------------------------------------------------------------
-- 02 | Datenbank und Schemas: logische Organisation
CREATE DATABASE IF NOT EXISTS GESUNDHEIT_DB;
USE DATABASE GESUNDHEIT_DB;
CREATE SCHEMA IF NOT EXISTS RAW;
CREATE SCHEMA IF NOT EXISTS STAGING;
CREATE SCHEMA IF NOT EXISTS ANALYTICS;
-- RAW: bereitgestellte Quelldaten, technische Typisierung.
-- STAGING: standardisierte und harmonisierte Daten.
-- ANALYTICS: fachliche Fact-/Dimensionstabellen und Data Marts.
-- STAGING und ANALYTICS werden hier angelegt.

USE SCHEMA RAW;
SELECT CURRENT_ROLE(), CURRENT_WAREHOUSE(), CURRENT_DATABASE(), CURRENT_SCHEMA();

------------------------------------------------------------------------------
-- 03 | Storage Integration und External Stage
-- Zugriff über IAM-Rolle, keine Access Keys im Skript.
CREATE STORAGE INTEGRATION IF NOT EXISTS S3_GESUNDHEIT_NEU
    TYPE = EXTERNAL_STAGE
    STORAGE_PROVIDER = 'S3'
    ENABLED = TRUE
    STORAGE_AWS_ROLE_ARN = 'arn:aws:iam::<AWS_ACCOUNT_ID>:role/<AWS_IAM_ROLE_NAME>'
    STORAGE_ALLOWED_LOCATIONS = (
        's3://<S3_BUCKET_NAME>/<S3_PREFIX>/'
    );
-- STORAGE_AWS_IAM_USER_ARN und STORAGE_AWS_EXTERNAL_ID für AWS-Trust-Policy.
-- Ergebnisse nur intern verwenden; nach Einrichtung der Trust-Policy fortfahren.
DESC INTEGRATION S3_GESUNDHEIT_NEU;

-- Stage verweist auf den S3-Pfad, kopiert noch keine Daten.
CREATE STAGE IF NOT EXISTS RAW.S3_GESUNDHEIT_STAGE_NEU
    URL = 's3://<S3_BUCKET_NAME>/<S3_PREFIX>/'
    STORAGE_INTEGRATION = S3_GESUNDHEIT_NEU;
DESC STAGE RAW.S3_GESUNDHEIT_STAGE_NEU;
LIST @RAW.S3_GESUNDHEIT_STAGE_NEU;

------------------------------------------------------------------------------
-- 04 | CSV-Dateiformate
-- Komma als Feldtrennzeichen.
CREATE FILE FORMAT IF NOT EXISTS RAW.CSV_FORMAT_GESUNDHEIT
    TYPE = CSV
    FIELD_DELIMITER = ','
    SKIP_HEADER = 1
    FIELD_OPTIONALLY_ENCLOSED_BY = '"'
    EMPTY_FIELD_AS_NULL = TRUE
    ERROR_ON_COLUMN_COUNT_MISMATCH = TRUE
    ENCODING = 'UTF8';

-- Semikolon als Feldtrennzeichen (deutsche CSV-Exporte).
CREATE FILE FORMAT IF NOT EXISTS RAW.CSV_FORMAT_2
    TYPE = CSV
    FIELD_DELIMITER = ';'
    SKIP_HEADER = 1
    FIELD_OPTIONALLY_ENCLOSED_BY = '"'
    EMPTY_FIELD_AS_NULL = TRUE
    ERROR_ON_COLUMN_COUNT_MISMATCH = TRUE
    ENCODING = 'UTF8';

DESC FILE FORMAT RAW.CSV_FORMAT_GESUNDHEIT;
DESC FILE FORMAT RAW.CSV_FORMAT_2;
