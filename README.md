# Gesundheitswesen – Data Analytics

**End-to-End-Datenanalyse des deutschen Gesundheitswesens | Abschlussprojekt 2026**

![Excel](https://img.shields.io/badge/Excel-217346?logo=microsoftexcel&logoColor=white)
![Python](https://img.shields.io/badge/Python-3776AB?logo=python&logoColor=white)
![AWS S3](https://img.shields.io/badge/AWS%20S3-232F3E?logo=amazonwebservices&logoColor=white)
![Snowflake](https://img.shields.io/badge/Snowflake-29B5E8?logo=snowflake&logoColor=white)
![dbt](https://img.shields.io/badge/dbt-FF694B?logo=dbt&logoColor=white)
![Power BI](https://img.shields.io/badge/Power%20BI-F2C811?logo=powerbi&logoColor=black)
![Machine Learning](https://img.shields.io/badge/Machine%20Learning-scikit--learn-F7931E?logo=scikitlearn&logoColor=white)

## Projektübersicht

Das Projekt untersucht die Entwicklung der Gesundheitsausgaben, Krankheitskosten, Sterblichkeit und Krankenhausversorgung in Deutschland sowie demografische, regionale und sozioökonomische Zusammenhänge. Dazu wurde eine Datenpipeline von der Aufbereitung amtlicher Statistiken bis zur interaktiven Visualisierung entwickelt. Ein separater Machine-Learning-Workflow untersucht die vorzeitige Sterblichkeit auf Kreisebene.

**Zentrale Forschungsfrage:** Wie entwickeln sich Gesundheitsausgaben, Krankheitskosten, Sterblichkeit und medizinische Versorgung in Deutschland, und welche regionalen, demografischen und sozioökonomischen Zusammenhänge lassen sich erkennen?

## Datenquellen und Architektur

```mermaid
flowchart TD
    A[Destatis / GBE / INKAR] --> B[Excel / Power Query]
    B --> C[AWS S3 – CSV]
    C --> D[Snowflake – RAW]
    D --> E[dbt – Staging]
    E --> E2[dbt – Intermediate]
    E --> E3[dbt – Marts]
    E2 --> E3
    E3 --> F[Power BI Desktop – Datenmodell und DAX]
    F --> G[Power BI Service – Teamarbeit]
    G --> H[Lokale PBIX – Offline-Nutzung]
    A --> I[INKAR – ML-Datensatz]
    I --> J[Python – EDA und Preprocessing]
    J --> K[scikit-learn – Regression und Evaluation]
```

**Datenquellen:** [Destatis](https://www.destatis.de/) · [GBE](https://www.gbe-bund.de/) · [INKAR](https://www.inkar.de/)

## Datenmodellierung und Datenqualität

- Harmonisierung von ICD-10- und TDU-Codes, Altersgruppen und Granularitäten; Vermeidung von Mehrfachzählungen.
- 31 dbt-Modelle: 15 Staging- und 2 Intermediate-Modelle (Views) sowie 14 Mart-Modelle (Tabellen).
- Dimensionales Datenmodell (Fact Constellation Schema) mit gemeinsam genutzten Dimensionen: 7 Faktentabellen und 8 Dimensionstabellen in Power BI.
- 14 von 16 dbt-Tests bestanden; zwei Relationship-Tests (`Jahr`, `Alter_ID`) in `INT_Todesfall` schlugen fehl. Regionale Sterberaten werden separat mit DAX auf Basis von `FCT_BEVOELKERUNG` berechnet.

### Fakten- und Dimensionstabellen

| Faktentabellen (7) | Dimensionstabellen (8) |
| --- | --- |
| `FCT_KRANKHEITSKOSTEN` | `DIM_KRANKHEIT` |
| `FCT_EINRICHTUNGSKOSTEN` | `DIM_EINRICHTUNG` |
| `FCT_TODESFAELLE` | `DIM_MAPPING_TODESFALL` |
| `FCT_PERSONAL_KRANKENHAEUSER` | `DIM_GESCHLECHT` |
| `FCT_GESUNDHEITSAUSGABEN` | `DIM_ALTER` |
| `FCT_BEVOELKERUNG` | `DIM_REGION` |
| `FCT_INDIKATORWERTE` | `DIM_INDIKATOR` |
| | `DIM_DATUM` (Power BI) |

Die sieben Dimensionen aus dbt wurden in Power BI um eine Datumsdimension ergänzt. Gemeinsame Dimensionen ermöglichen konsistente Filterungen über mehrere Faktentabellen hinweg. Die Spalten der Übersicht stellen keine direkten Tabellenbeziehungen dar.

## Business Intelligence mit Power BI

| Analysebereich | Schwerpunkt |
| --- | --- |
| Gesundheitsausgaben | Ausgabenentwicklung, BIP-Anteil und regionale Unterschiede |
| Krankheitskosten | Kosten nach Krankheit, Alter, Geschlecht und Einrichtung |
| Mortalität | Todesursachen und Sterberaten |
| Krankenhausversorgung | Kapazitäten, Personal, Behandlungsfälle und Auslastung |
| Demografischer Wandel | Altersstruktur, Pro-Kopf-Kosten und Sterblichkeit ab 65 Jahren |
| Einflussfaktoren | Lebenserwartung, vorzeitige Sterblichkeit und regionale Zusammenhänge |

**[Power-BI-Bericht, Dashboard-Vorschauen und PBIX-Download](PowerBI/README.md)**

Der Bericht enthält ein lokales Importmodell und kann in Power BI Desktop unter Windows offline genutzt werden. Für eine Datenaktualisierung ist weiterhin autorisierter Snowflake-Zugriff erforderlich.

## Machine Learning

Ein lineares Regressionsmodell schätzt die vorzeitige Sterblichkeit auf Kreisebene anhand von acht demografischen, sozioökonomischen und versorgungsbezogenen Merkmalen. Datengrundlage: 2.800 Beobachtungen aus 400 Kreisen (2016–2022, INKAR). Die Aufteilung in Trainings- und Testdaten erfolgte nach Kreisen, um Data Leakage zu vermeiden.

| Modell | R² | MAE |
| --- | ---: | ---: |
| Baseline (DummyRegressor) | −0,01 | 0,59 |
| Lineare Regression (Testdaten) | 0,79 | 0,26 |
| Lineare Regression (5-fache Cross-Validation) | 0,79 ± 0,04 | 0,26 ± 0,02 |
| Lineare Regression (3-fache Cross-Validation) | 0,79 ± 0,006 | 0,26 ± 0,001 |

Der MAE sinkt gegenüber der Baseline um rund 56 %. Das Modell schätzt Werte für nicht im Training enthaltene Kreise; es erstellt keine Zukunftsprognose.

## Zentrale Ergebnisse

- **Gesundheitsausgaben:** 538,2 Mrd. € im letzten dargestellten Datenjahr; nominaler Anstieg seit 2014 um 64,23 %.
- **Krankheitskosten und Mortalität:** Herz-Kreislauf-Erkrankungen zählen sowohl zu den kostenintensivsten Krankheitsgruppen als auch zu den häufigsten Todesursachen.
- **Krankenhausversorgung:** Die Bettenauslastung sank 2020 auf 67,3 % und stieg bis 2024 auf 72,0 %.
- **Demografie:** Die höchsten Krankheitskosten pro Kopf entfallen auf die Altersgruppe ab 65 Jahren.
- **Einflussfaktoren:** Die vorzeitige Sterblichkeit liegt in allen dargestellten Bundesländern bei Männern höher als bei Frauen.
- **Machine Learning:** Die vorzeitige Sterblichkeit eines Kreises hängt vor allem mit dem Anteil der Einwohner ab 65 Jahren und der Arbeitslosenquote zusammen (positiv) sowie mit dem Anteil Hochqualifizierter (negativ). Indikatoren der Gesundheitsversorgung tragen kaum zur Erklärung bei.


## Repository und Dokumentation

- [Data Preparation](Data_Preparation/) – Datenaufbereitung und bereinigte Daten
- [dbt-Model](dbt-Model/) – SQL-Modelle und Transformationen
- [PowerBI](PowerBI/) – Bericht und Dashboard-Vorschauen
- [Machine Learning](Machine_Learning/) – Methodik und Ergebnisse · [Notebook](Machine_Learning/ML_Sterblichkeit_Regression.ipynb)
- [Projektdokumentation](Dokumentation/) – vollständige Dokumentation des Gesamtprojekts (PDF)


## Methodische Hinweise

Die Daten unterscheiden sich in Zeitraum, Region und Granularität. Kostenentwicklungen sind nominal. Statistische Zusammenhänge belegen keine Kausalität. Das ML-Target (vorzeitige Sterblichkeit, INKAR) umfasst Todesfälle im Alter unter 70 Jahren je 1.000 Einwohner unter 70 Jahren und ist nicht altersstandardisiert. In mehreren ostdeutschen Kreisen wird die vorzeitige Sterblichkeit vom Modell unterschätzt. Für die Veröffentlichung von Daten und Dateien gelten die Nutzungsbedingungen der Datenquellen und die Freigabe durch das Projektteam. Zugangsdaten und private Schlüssel gehören nicht ins Repository.
