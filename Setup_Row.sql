-- ============================================================================
-- ABSCHLUSSPROJEKT | Gesundheitswesen in Deutschland
-- Snowflake: Infrastruktur und RAW-Datenimport aus AWS S3
-- GitHub-Version | Infrastrukturangaben anonymisiert
-- ============================================================================
--
-- ZIELSETZUNG
-- Einrichtung der Snowflake-Infrastruktur und vollständiger Import
-- der bereitgestellten Gesundheitsdaten aus AWS S3 in die RAW-Schicht.
--
-- ARCHITEKTUR
-- RAW: Speicherung der bereitgestellten Quelldaten.
-- STAGING: Standardisierung und Harmonisierung der Daten.
-- ANALYTICS: Bereitstellung analysebereiter Datenmodelle.
--
-- VORAUSSETZUNGEN
-- Eine Snowflake-Rolle mit den erforderlichen Berechtigungen.
-- Eine konfigurierte AWS-IAM-Rolle und ein zugänglicher S3-Bucket.
-- Bei erstmaliger Einrichtung muss die AWS-IAM-Trust-Policy
-- anhand der Informationen aus DESC INTEGRATION konfiguriert werden.
--
-- AUSFÜHRUNGSREIHENFOLGE
-- 01 | Virtual Warehouse
-- 02 | Datenbank und Schemas
-- 03 | Storage Integration und External Stage
-- 04 | CSV-Dateiformate
-- 05 | Dimensions- und Referenzdaten
-- 06 | Beobachtungs-, Kosten- und Versorgungsdaten
-- 07 | Datenvalidierung
-- 08 | Staging Pipeline: Procedure und Task (separates LAB-Beispiel)
--
-- LADESTRATEGIE: FULL REFRESH
-- CREATE TABLE IF NOT EXISTS erstellt fehlende Tabellen,
-- ohne bestehende Tabellenstrukturen zu verändern.
--
-- Wo TRUNCATE TABLE verwendet wird, entfernt es sämtliche Datensätze
-- sowie die Lade-Metadaten vor dem erneuten Datenimport.
--
-- COPY INTO lädt die angegebene CSV-Datei aus AWS S3.
-- Die COPY-Blöcke verwenden keine expliziten Optionen für ON_ERROR,
-- FORCE oder PURGE. Die wirksamen Ladeoptionen sind vorab zu prüfen.
-- KOSTEN_EINRICHTUNGEN enthält im vorliegenden Skript kein TRUNCATE.
--
-- DATENQUALITÄT
-- Prüfung der Dateinamen, CSV-Trennzeichen und Spaltenreihenfolge.
-- Technische Typkonvertierung während des Imports.
-- Kontrolle der importierten Zeilenanzahl nach dem Laden.
-- Fachliche Transformation und Datenmodellierung erfolgen in dbt.
--
-- WICHTIGE HINWEISE
-- Vor dem TRUNCATE müssen die aktuellen Quelldateien geprüft werden.
-- Bei einem fehlgeschlagenen Import kann die Zieltabelle leer bleiben.
-- Die Importblöcke sollten deshalb einzeln ausgeführt werden.
-- Die Ausführung erfolgt in Abstimmung mit allen Projektmitgliedern.
-- Die AWS-Konto-ID, der IAM-Rollenname und der S3-Bucket sind durch
-- Platzhalter ersetzt. Vor der Ausführung lokal konfigurieren.
-- Die ursprünglichen SQL-Anweisungen wurden ansonsten nicht geändert.
-- Dokumentationsstand: keine erneute Ausführung oder Syntaxvalidierung.
--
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
    STORAGE_AWS_ROLE_ARN = 'arn:aws:iam::<AWS_ACCOUNT_ID>:role/<IAM_ROLE_NAME>'
    STORAGE_ALLOWED_LOCATIONS = (
        's3://<S3_BUCKET_NAME>/02_bereinigte_daten/'
    );




    -------------------------------
    -- 04 API_Intagration
    USE ROLE ACCOUNTADMIN;
 
    CREATE API INTEGRATION GESUNDHEIT_GIT_INTEGRATION
    
        API_PROVIDER = git_https_api
    
        API_ALLOWED_PREFIXES = (
    
            'https://github.com/Gesundheitswesen/'
    
        )
    
        API_USER_AUTHENTICATION = (
    
            TYPE = SNOWFLAKE_GITHUB_APP
    
        )
    
        ENABLED = TRUE

 
    