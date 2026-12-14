# Gesundheitswesen – Data Analytics

Analyse von Krankheitskosten, Sterblichkeit und Gesundheitsversorgung in Deutschland


![Python](https://img.shields.io/badge/Python-3776AB?logo=python&logoColor=white)
![AWS S3](https://img.shields.io/badge/AWS%20S3-232F3E?logo=amazonwebservices&logoColor=white)
![Snowflake](https://img.shields.io/badge/Snowflake-29B5E8?logo=snowflake&logoColor=white)
![dbt](https://img.shields.io/badge/dbt-FF694B?logo=dbt&logoColor=white)
![Power BI](https://img.shields.io/badge/Power%20BI-F2C811?logo=powerbi&logoColor=black)
![Machine Learning](https://img.shields.io/badge/Machine%20Learning-scikit--learn-F7931E?logo=scikitlearn&logoColor=white)


**Projekttyp:** End-to-End Data Analytics · **Untersuchungsgebiet:** Deutschland

## Inhaltsverzeichnis

- [Projektübersicht](#projektübersicht)
- [Forschungsfragen](#forschungsfragen)
- [Datenquellen](#datenquellen)
- [Datenarchitektur](#datenarchitektur)
- [Datenmodellierung und Datenqualität](#datenmodellierung-und-datenqualität)
- [Analyse und Machine Learning](#analyse-und-machine-learning)
- [Repository-Struktur](#repository-struktur)
- [Reproduzierbarkeit und Zusammenarbeit](#reproduzierbarkeit-und-zusammenarbeit)
- [Methodische Einschränkungen](#methodische-einschränkungen)
- [Projektstatus und Ergebnisse](#projektstatus-und-ergebnisse)

## Projektübersicht

Das Projekt untersucht die wirtschaftliche und gesundheitliche Situation des Gesundheitswesens in Deutschland. Im Mittelpunkt stehen die Analyse der Gesundheitsausgaben, der Krankheitskosten, der Sterblichkeit und der Krankenhausversorgung. Ergänzend werden demografische Entwicklungen sowie regionale und sozioökonomische Zusammenhänge betrachtet.

Ziel des Projekts ist der Aufbau einer nachvollziehbaren End-to-End-Datenpipeline, die heterogene statistische Datenquellen integriert, bereinigt, harmonisiert und modelliert.

Das Projekt gliedert sich in zwei zentrale Analysebereiche:

- **Datenanalyse und Visualisierung:** Untersuchung gesundheitlicher und wirtschaftlicher Entwicklungen sowie regionaler, demografischer und sozioökonomischer Zusammenhänge mithilfe interaktiver Power-BI-Berichte.
- **Machine Learning:** Entwicklung eines Regressionsmodells zur Vorhersage und Erklärung der vorzeitigen Sterblichkeit auf Kreisebene anhand demografischer, sozioökonomischer und versorgungsbezogener Merkmale.

## Forschungsfragen

### Zentrale Forschungsfrage

Wie entwickeln sich die Gesundheitsausgaben, die Krankheitskosten, die Sterblichkeit und die medizinische Versorgung in Deutschland, und welche regionalen, demografischen und sozioökonomischen Zusammenhänge lassen sich erkennen?

### Ergänzende Fragestellungen – Datenanalyse und Visualisierung

- **Gesundheitsausgaben:** Wie entwickeln sich die Gesundheitsausgaben, ihr Anteil am BIP und die regionalen Unterschiede?
- **Krankheitskosten:** Welche Krankheitsgruppen verursachen die höchsten Kosten, wie entwickeln sich diese und wie verteilen sie sich nach Alter, Geschlecht und Versorgungseinrichtung?
- **Mortalität:** Welche Krankheitsgruppen zählen zu den häufigsten Todesursachen und wie entwickelt sich die Sterberate nach Todesursache, Alter und Geschlecht?
- **Krankenhausversorgung:** Wie entwickeln sich die stationären Behandlungsfälle, die Verweildauer, die Personalausstattung und die Personalbelastung?
- **Demografischer Wandel:** Wie entwickeln sich die Altersstruktur der Bevölkerung, die Sterberate der Menschen ab 65 Jahren und die altersbezogenen Krankheitskosten pro Kopf?
- **Gesundheitliche Einflussfaktoren:** Welche regionalen, geschlechtsspezifischen und sozioökonomischen Zusammenhänge bestehen hinsichtlich der Lebenserwartung und der vorzeitigen Sterblichkeit?

### Ergänzende Fragestellung – Machine Learning

Inwieweit lässt sich die vorzeitige Sterblichkeit auf Kreisebene mithilfe eines Machine-Learning-Modells anhand demografischer, sozioökonomischer und versorgungsbezogener Merkmale vorhersagen und statistisch erklären?

## Datenquellen

| Quelle | Inhalt |
| --- | --- |
| [Statistisches Bundesamt (Destatis)](https://www.destatis.de/) / [Gesundheitsberichterstattung des Bundes (GBE)](https://www.gbe-bund.de/) | Gesundheitsausgaben, Krankheitskosten, Todesursachen, Krankenhausstatistik und Bevölkerungsdaten |
| [INKAR – Indikatoren und Karten zur Raum- und Stadtentwicklung (BBSR)](https://www.inkar.de/) | Regionale, demografische, sozioökonomische und gesundheitsbezogene Indikatoren |

Die zeitliche und räumliche Abdeckung variiert je nach Datensatz. Detaillierte Informationen zu den Datenquellen, den verwendeten Datensätzen und den Aufbereitungsschritten sind in der Projektdokumentation enthalten. Die bereinigten und harmonisierten Datensätze werden im CSV-Format bereitgestellt.

## Datenarchitektur

Die folgende Abbildung beschreibt die vorgesehene End-to-End-Architektur.

```mermaid
flowchart TD
    A["Amtliche Datenquellen<br/>GBE · INKAR"] --> B["Data Preparation<br/>Python · pandas · Power Query"]
    B --> C["Data Storage<br/>AWS S3"]
    C --> D["Data Ingestion<br/>Snowflake External Stage"]
    D --> E["Snowflake Data Warehouse"]
    subgraph T["dbt Transformation"]
        F[Staging] --> G[Intermediate] --> H[Marts]
    end
    E --> F
    H --> I["Business Intelligence<br/>Power BI"]
    H --> J["Machine Learning<br/>Python · scikit-learn"]
```
## Datenarchitektur

Die folgende Abbildung veranschaulicht die implementierte
End-to-End-Datenarchitektur sowie den separaten
Machine-Learning-Workflow.

```mermaid
flowchart TD
    A["Amtliche Datenquellen<br/>Destatis · GBE · INKAR"]
    A --> B["Data Preparation<br/>Excel · Power Query"]
    B --> C["Data Storage<br/>AWS S3 · CSV"]
    C --> D["Data Ingestion<br/>Snowflake External Stage"]
    D --> E["Snowflake<br/>RAW"]

    subgraph T["dbt Transformation · ANALYTICS"]
        F[Staging] --> G[Intermediate]
        G --> H[Marts]
        F --> H
    end

    E --> F
    H --> I["Power BI Desktop<br/>Semantisches Datenmodell"]
    I --> K["Power BI Service<br/>Interaktive Berichte"]

    A --> L["ML-Datengrundlage<br/>Indikator_ML.csv (INKAR)"]
    L --> M["Data Preparation · EDA<br/>Python · pandas"]
    M --> N["Machine Learning<br/>scikit-learn"]
    N --> O["Modellevaluation<br/>R² · MAE · Cross-Validation"]
```


## Technologien und Tools

| Komponente | Aufgabe |
| --- | --- |
| Microsoft Excel / Power Query | Datenbereinigung, Strukturierung, Harmonisierung und Erstellung von Mapping- und Dimensionstabellen |
| AWS S3 | Speicherung und Bereitstellung der aufbereiteten CSV-Dateien |
| Snowflake | Datenimport, zentrale Datenhaltung und Bereitstellung der Datenmodelle |
| SQL / dbt | Datentransformation, dimensionale Datenmodellierung und Datenqualitätstests |
| Power BI Desktop | Semantische Datenmodellierung, Beziehungen, DAX-Measures und Visualisierung |
| Power BI Service | Veröffentlichung, gemeinsame Berichtserstellung und Bereitstellung interaktiver Berichte |
| Python / pandas | Explorative Datenanalyse und Datenvorverarbeitung für Machine Learning |
| scikit-learn | Modelltraining, lineare Regression, Cross-Validation und Modellevaluation |
| Matplotlib / Seaborn | Visualisierung und statistische Analyse im Machine-Learning-Workflow |
| GitHub | Versionsverwaltung, Zusammenarbeit und Projektdokumentation |


## Datenmodellierung und Datenqualität

Das analytische Datenmodell basiert auf einem dimensionalen
Datenmodell (Fact Constellation Schema) mit mehreren
Faktentabellen und gemeinsam genutzten Dimensionstabellen.

Die Datenmodellierung erfolgt mit dbt in drei Schichten:

- **Staging:** Standardisierung und Vorbereitung der Quelldaten
- **Intermediate:** Zusammenführung von Daten und Berechnung fachlicher Kennzahlen
- **Marts:** Bereitstellung der Fakten- und Dimensionstabellen

### Fakten- und Dimensionstabellen

| Faktentabellen | Dimensionstabellen |
| --- | --- |
| FCT_KRANKHEITSKOSTEN | DIM_KRANKHEIT |
| FCT_EINRICHTUNGSKOSTEN | DIM_EINRICHTUNG |
| FCT_TODESFAELLE | DIM_MAPPING_TODESFALL |
| FCT_PERSONAL_KRANKENHAEUSER | DIM_GESCHLECHT |
| FCT_GESUNDHEITSAUSGABEN | DIM_ALTER |
| FCT_BEVOELKERUNG | DIM_REGION |
| FCT_INDIKATORWERTE | DIM_INDIKATOR |
| | DIM_DATUM (Power BI) |

Das dbt-Datenmodell umfasst sieben Faktentabellen und sieben
Dimensionstabellen. In Power BI wurde das semantische Datenmodell
um eine zusätzliche Datumsdimension erweitert.

### Datenqualität

Zur Sicherstellung der Datenqualität wurden folgende Maßnahmen
umgesetzt:

- Harmonisierung unterschiedlicher Krankheitsklassifikationen
  (ICD-10 und TDU)
- Vereinheitlichung von Kodierungen und Altersgruppen
- Berücksichtigung unterschiedlicher Granularitäten
- Aufbau hierarchischer Strukturen zur Vermeidung von Mehrfachzählungen
- Definition gemeinsamer Schlüssel
- Kennzeichnung nicht eindeutig vergleichbarer Zuordnungen
- Implementierung von dbt-Tests: `unique`, `not_null`,
  `relationships` und `accepted_values`

Von insgesamt 16 ausgeführten dbt-Tests waren 14 erfolgreich.
Zwei Relationship-Tests zeigten Abweichungen bei der Zuordnung
zu den Bevölkerungsdaten.

Weitere Informationen zum Datenmodell, zu den durchgeführten
Tests und zu den Einschränkungen der Datengrundlage sind in der
Projektdokumentation enthalten.


## Analyse und Machine Learning

### Business Intelligence

Das interaktive Power-BI-Reporting umfasst sechs Analysebereiche: Gesundheitsausgaben, Krankheitskosten, Mortalität, Krankenhausversorgung, demografischer Wandel und gesundheitliche Einflussfaktoren.

Mithilfe von KPIs, DAX-Measures, Zeitreihenanalysen, regionalen Vergleichen und dynamischen Filtern werden gesundheitliche und wirtschaftliche Entwicklungen sowie demografische und sozioökonomische Zusammenhänge untersucht.

Ein direkter Vergleich der Daten erfolgt ausschließlich auf abgestimmter zeitlicher, räumlicher und fachlicher Ebene.

### Machine Learning

Auf Basis regionaler INKAR-Indikatoren wurde ein lineares Regressionsmodell zur Vorhersage und statistischen Erklärung der vorzeitigen Sterblichkeit entwickelt. Die Datengrundlage umfasst 2.800 Beobachtungen aus 400 Kreisen in Deutschland für den Zeitraum 2016–2022.

Der Machine-Learning-Workflow umfasst explorative Datenanalyse, Merkmalsauswahl, Datenvorverarbeitung, Modelltraining und Modellevaluation. Zur Vermeidung von Data Leakage wurden die Trainings- und Testdaten nach Kreisen aufgeteilt und eine 5-fache gruppenbasierte Cross-Validation durchgeführt.

Das Modell erreicht auf den Testdaten ein R² von 0,79 und einen MAE von 0,26. Die stärksten statistischen Zusammenhänge zeigen sich bei der Altersstruktur, der Arbeitslosenquote und dem Anteil Hochqualifizierter.

Die Ergebnisse zeigen statistische Zusammenhänge, erlauben jedoch keine kausalen Schlussfolgerungen.

Weitere Informationen zur Methodik, Modellevaluation und zu den Einschränkungen sind in der Projektdokumentation und im Machine-Learning-Notebook enthalten.

## Repository-Struktur

Vorgesehene Zielstruktur; Verzeichnisse werden entsprechend dem Projektfortschritt ergänzt.

```text
Gesundheitswesen-Data-Analytics/
├── Data_Preparation/
│   ├── Power_Query/             # M-Skripte zur Datenaufbereitung
│   └── Cleaned_Data/            # Bereinigte CSV-Datensätze
├── dbt_Model/                   # dbt-Projekt
│   ├── models/
│   │   ├── Staging/
│   │   ├── Intermediate/
│   │   └── Marts/
│   └── dbt_project.yml
├── Machine_Learning/            # ML-Notebook, Datensatz und Evaluation
├── Power_BI/                    # Semantisches Datenmodell und Berichte
├── Documentation/               # Vollständige Projektdokumentation
├── Setup_Row.sql                # Snowflake-Konfiguration und Datenimport
├── .gitignore
└── README.md
```


## Reproduzierbarkeit und Zusammenarbeit

Die einzelnen Schritte der Datenpipeline sind in der Projektdokumentation beschrieben. Der implementierte Ablauf umfasst die Datenaufbereitung mit Excel und Power Query, die Speicherung der bereinigten CSV-Dateien in AWS S3, den Datenimport nach Snowflake, die Transformation und Modellierung mit dbt sowie die anschließende Analyse und Visualisierung mit Power BI.

Der Machine-Learning-Workflow wird separat in einem Jupyter Notebook dokumentiert. Die erforderlichen Python-Bibliotheken sind in der Datei `requirements.txt` aufgeführt.

GitHub dient der zentralen Versionsverwaltung, der Zusammenarbeit im Projektteam und der Bereitstellung der Projektdokumentation. Für die gemeinsame Berichtserstellung wurde ein zentrales semantisches Datenmodell in Power BI Service bereitgestellt.

Sensible Informationen wie Zugangsdaten, AWS-Schlüssel und Snowflake-Passwörter dürfen nicht im Repository gespeichert werden. Die Nutzung der statistischen Daten richtet sich nach den Nutzungsbedingungen der jeweiligen Datenquellen.

## Methodische Einschränkungen

- Absolute Todesfallzahlen sind keine Sterbe- oder Letalitätsraten und erlauben keine unmittelbare Aussage über das individuelle Sterberisiko.
- Unterschiedliche Krankheitsklassifikationen (ICD-10 und TDU) schränken die Vergleichbarkeit von Krankheitskosten und Todesursachen ein.
- Die zeitliche und räumliche Abdeckung sowie die Granularität variieren je nach Datensatz und müssen bei vergleichenden Analysen berücksichtigt werden.
- Fehlende oder nicht berechenbare Werte sind nicht mit Nullwerten gleichzusetzen.
- Nominale Gesundheitsausgaben und Krankheitskosten berücksichtigen keine Inflationsbereinigung.
- Regionale statistische Zusammenhänge erlauben keine unmittelbaren Rückschlüsse auf einzelne Personen.
- Das Machine-Learning-Modell basiert auf ausgewählten regionalen Indikatoren. Nicht berücksichtigte Einflussfaktoren können die Modellgüte und die Interpretation der Ergebnisse einschränken.
- Die Ergebnisse der Datenanalyse und des Machine-Learning-Modells zeigen statistische Zusammenhänge, erlauben jedoch keine kausalen Schlussfolgerungen.
