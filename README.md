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

Das Projekt untersucht die wirtschaftliche und gesundheitliche Bedeutung ausgewählter Krankheitsgruppen in Deutschland. Im Mittelpunkt steht die vergleichende Analyse von Krankheitskosten und Sterblichkeit. Ergänzend werden die Gesundheitsversorgung sowie regionale, demografische und sozioökonomische Faktoren betrachtet.

Ziel ist die Entwicklung einer nachvollziehbaren Datenpipeline, die heterogene statistische Datenquellen integriert, harmonisiert und für Business Intelligence sowie statistische und prädiktive Analysen bereitstellt.

## Forschungsfragen

**Zentrale Forschungsfrage:** Sind die Krankheitsgruppen mit den höchsten Krankheitskosten zugleich diejenigen mit den meisten Todesfällen?

Ergänzende Fragestellungen:

- Wie entwickeln sich Krankheitskosten und Sterblichkeit im Zeitverlauf?
- Welche Unterschiede bestehen zwischen Altersgruppen und Geschlechtern?
- Wie verteilen sich Krankheitskosten auf unterschiedliche Einrichtungen des Gesundheitswesens?
- Wie entwickeln sich Krankenhauskapazitäten und deren Auslastung?
- Welche statistischen Zusammenhänge bestehen zwischen regionalen, demografischen und sozioökonomischen Faktoren und der Sterblichkeit?

## Datenquellen

| Quelle | Inhalt |
| --- | --- |
| [Gesundheitsberichterstattung des Bundes (GBE)](https://www.gbe-bund.de/) | Krankheitskosten, Todesursachen, Krankenhausstatistik, Gesundheitsausgaben |
| [INKAR – BBSR](https://www.inkar.de/) | Regionale, demografische und sozioökonomische Indikatoren |

Die zeitliche und räumliche Abdeckung ist datensatzabhängig. Konkrete Tabellenquellen, Abrufdaten, Einheiten, Nutzungsbedingungen und Aufbereitungsschritte werden in der Datendokumentation festgehalten. Originaldaten werden getrennt von den aufbereiteten Daten gespeichert.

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

| Komponente | Aufgabe |
| --- | --- |
| Python / Power Query | Data Profiling, Bereinigung, Standardisierung und Validierung |
| AWS S3 | Speicherung von Rohdaten und aufbereiteten Dateien |
| Snowflake | Gesicherter Datenimport und zentrale Datenhaltung |
| dbt | SQL-basierte Transformation, Harmonisierung, Datenmodellierung und Tests |
| Power BI | Interaktive Berichte und Visualisierung |
| Machine Learning | Explorative Modellierung und Evaluation |
| GitHub | Versionsverwaltung, Zusammenarbeit und Dokumentation |

## Datenmodellierung und Datenqualität

Das analytische Datenmodell orientiert sich an einem dimensionalen Modell mit gemeinsamen Dimensionen und mehreren Faktentabellen.

Vorgesehene fachliche Modellbereiche:

| Faktentabellen | Dimensionen |
| --- | --- |
| Krankheitskosten nach Alter und Geschlecht | Jahr |
| Krankheitskosten nach Einrichtungen | Krankheit und Krankheitsgruppe |
| Todesfälle | Todesursachenzuordnung |
| Krankenhausstatistik | Geschlecht |
| Gesundheitsausgaben | Altersgruppe, Einrichtung und Region (soweit zutreffend) |

Die Granularität jeder Faktentabelle und die zulässigen Aggregationen werden dokumentiert. Unterschiedliche Krankheitsklassifikationen werden über eine gemeinsame Krankheitsgruppe harmonisiert. Nicht eindeutig vergleichbare Zuordnungen werden gekennzeichnet; die ursprünglichen Quellcodes bleiben nachvollziehbar.

**Data Quality:**

- Prüfung von Datentypen, fehlenden Werten und Duplikaten
- Validierung fachlicher Schlüssel und referenzieller Integrität
- Standardisierung von Einheiten, Codes und Kategorien
- Dokumentation nicht berechenbarer Werte und negativer Differenzwerte
- Abgleich von Datensatzanzahlen und Kontrollsummen vor und nach Transformationen
- dbt-Tests für Eindeutigkeit, Pflichtfelder, Beziehungen und fachliche Regeln

## Analyse und Machine Learning

### Business Intelligence

Das geplante Power-BI-Reporting umfasst Krankheitskosten, Todesfälle, zeitliche Entwicklungen, demografische Unterschiede und Kennzahlen der Gesundheitsversorgung. Ein direkter Vergleich erfolgt ausschließlich auf abgestimmter zeitlicher, räumlicher und fachlicher Ebene.

### Machine Learning

Regionale INKAR-Indikatoren dienen als Ausgangspunkt für die Untersuchung statistischer Zusammenhänge mit einer geeigneten Zielgröße der Sterblichkeit. Die konkrete Zielvariable, Feature-Auswahl und Modellauswahl werden nach der explorativen Datenanalyse festgelegt.

Vorgesehen sind Feature Engineering, ein Baseline-Modell, eine zur zeitlichen und räumlichen Datenstruktur passende Validierung sowie die Bewertung anhand geeigneter Metriken. Datenleckage wird bei der Erstellung und Evaluation der Modelle berücksichtigt.

## Repository-Struktur

Vorgesehene Zielstruktur; Verzeichnisse werden entsprechend dem Projektfortschritt ergänzt.

```text
gesundheitswesen-data-analytics/
├── data_preparation/          # Notebooks und Python-Skripte
├── infrastructure/
│   ├── aws/                   # S3- und IAM-Konfiguration
│   └── snowflake/             # SQL-Skripte für Infrastruktur und Datenimport
├── dbt-Model/
│   ├── models/
│   │   ├── staging/
│   │   ├── intermediate/
│   │   └── marts/
│   ├── tests/
│   └── dbt_project.yml
├── machine_learning/          # EDA, Training und Evaluation
├── power_bi/                  # Berichte und Reporting-Dokumentation
├── docs/                      # Datenquellen, Datenmodell und Datenqualität
├── .github/                   # Vorlagen für Zusammenarbeit
├── .gitignore
├── requirements.txt
├── CONTRIBUTING.md
└── README.md
```

## Reproduzierbarkeit und Zusammenarbeit

Die Einrichtung der Umgebung, Abhängigkeiten und Ausführungsreihenfolge werden mit der Implementierung dokumentiert. Der vorgesehene Ablauf ist Datenaufbereitung, Upload nach S3, Import nach Snowflake, dbt-Transformation und anschließende Analyse.

Das Team arbeitet mit aufgabenbezogenen Feature-Branches, nachvollziehbaren Commit-Nachrichten und Pull Requests. Änderungen werden vor der Zusammenführung in den Hauptbranch fachlich geprüft.

Zugangsdaten, AWS-Schlüssel, Snowflake-Passwörter und lokale Konfigurationsdateien gehören nicht in das Repository. Auch Notebook-Ausgaben werden vor der Veröffentlichung geprüft. Die Datennutzung richtet sich nach den Bedingungen der jeweiligen Quellen.

## Methodische Einschränkungen

- Absolute Todesfallzahlen sind keine Letalitätsraten und erlauben keine Aussage über das individuelle Sterberisiko.
- Unterschiedliche ICD-10- und Todesursachenklassifikationen können die Vergleichbarkeit einschränken. Insbesondere breitere Kostengruppen dürfen nicht ohne Kennzeichnung mit enger definierten Todesursachen gleichgesetzt werden.
- Fehlende oder nicht berechenbare Werte sind nicht mit Nullwerten gleichzusetzen.
- Nominale Krankheitskosten enthalten Preisentwicklungen; zeitliche Vergleiche werden entsprechend interpretiert.
- Regionale statistische Zusammenhänge erlauben keine unmittelbaren Rückschlüsse auf einzelne Personen oder kausale Effekte.
