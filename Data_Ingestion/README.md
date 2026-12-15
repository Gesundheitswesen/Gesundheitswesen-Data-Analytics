Data Ingestion – Snowflake
Dieser Bereich dokumentiert die Einrichtung der Snowflake-Infrastruktur und den Import der aufbereiteten Gesundheitsdaten aus AWS S3 in die RAW-Schicht.
Dateien und Ausführungsreihenfolge
Datei	Inhalt
[01_Snowflake_Setup.sql](./01_Snowflake_Setup.sql)	Warehouse, Datenbank, Schemas, Storage Integration, External Stage und CSV-Dateiformate
[02_Data_Ingestion.sql](./02_Data_Ingestion.sql)	Erstellung von 15 RAW-Tabellen, Datenimport mit COPY INTO, technische Typkonvertierung und Kontrolle der Zeilenanzahl
Voraussetzungen
- Autorisierter Zugriff auf Snowflake und AWS S3.
- Bereitstellung der bereinigten CSV-Dateien in S3.
- Konfiguration der AWS-IAM-Rolle und Trust Policy.
Zuerst das Setup ausführen und den Stage-Zugriff mit LIST prüfen. Anschließend die Importblöcke einzeln ausführen und die Zeilenzahlen kontrollieren. Die fachliche Transformation und dimensionale Modellierung erfolgen danach mit dbt.
Sicherheit und Ladeverfahren
Die AWS-spezifischen Infrastrukturangaben sind anonymisiert. Platzhalter müssen ausschließlich lokal ersetzt werden. Zugangsdaten und private Schlüssel gehören nicht ins Repository.

Die TRUNCATE TABLE-Anweisungen sind auskommentiert, um unbeabsichtigtes Löschen zu vermeiden. Ein Full Refresh erfordert eine bewusste Freigabe; bei wiederholtem Import ohne Full Refresh können Duplikate entstehen. Ladehistorie und Quelldateien vor jeder Wiederholung prüfen. Nur in einer autorisierten Umgebung ausführen.
