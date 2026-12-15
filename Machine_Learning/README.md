# Machine Learning – Vorzeitige Sterblichkeit
 
## Zielsetzung
 
Ziel ist die Entwicklung eines Regressionsmodells zur
Vorhersage der vorzeitigen Sterblichkeit auf Kreisebene
anhand demografischer, sozioökonomischer und
gesundheitsbezogener Indikatoren.
 
## Datengrundlage
 
- Datenquelle: INKAR (BBSR)
- Zeitraum: 2016–2022
- 400 Kreise und kreisfreie Städte
- 2.800 Beobachtungen
- 8 Eingangsvariablen (Features)
 
## Methodik
 
- Explorative Datenanalyse (EDA)
- Merkmalsauswahl und Korrelationsanalyse
- Imputation fehlender Werte
- Standardisierung der Eingangsvariablen
- Gruppenbasierte Trainings- und Testaufteilung
- Lineare Regression und DummyRegressor als Baseline
- 3- und 5-fache gruppenbasierte Cross-Validation
 
## Modellevaluation
 
| Modell / Evaluation | R² | MAE |
| --- | ---: | ---: |
| DummyRegressor | -0,01 | 0,59 |
| Lineare Regression | 0,79 | 0,26 |
| 5-fache Cross-Validation | 0,79 ± 0,04 | 0,26 ± 0,02 |
| 3-fache Cross-Validation | 0,79 ± 0,006 | 0,26 ± 0,001 |
 
Das Modell erklärt rund 79 % der Varianz der
Zielvariable in den Testdaten. Der durchschnittliche
absolute Vorhersagefehler wurde gegenüber der
Baseline um rund 56 % reduziert.
 
## Zentrale Erkenntnisse
 
- Positive statistische Zusammenhänge mit dem
  Bevölkerungsanteil ab 65 Jahren und der Arbeitslosenquote.
- Negativer statistischer Zusammenhang mit dem Anteil
  Hochqualifizierter.
- Unterschätzung der vorzeitigen Sterblichkeit in
  mehreren ostdeutschen Kreisen.
 
## Technologien
 
Python, pandas, NumPy, scikit-learn, Matplotlib, Seaborn
 
## Methodische Einschränkungen
 
Die Ergebnisse zeigen statistische Zusammenhänge,
keine kausalen Beziehungen. Das Modell dient der
Schätzung der vorzeitigen Sterblichkeit in bisher
nicht trainierten Regionen und stellt keine
Zukunftsprognose dar.
 
Die vollständige technische Umsetzung befindet sich
im Jupyter Notebook.
