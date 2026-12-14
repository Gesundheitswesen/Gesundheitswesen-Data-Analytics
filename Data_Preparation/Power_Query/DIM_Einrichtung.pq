let
    Source = Csv.Document(File.Contents("XXX"),[Delimiter=";", Columns=4, Encoding=65001, QuoteStyle=QuoteStyle.None]),
    #"Changed Type" = Table.TransformColumnTypes(Source,{{"Column1", type text}, {"Column2", type text}, {"Column3", type text}, {"Column4", type text}}),
    #"Promoted Headers" = Table.PromoteHeaders(#"Changed Type", [PromoteAllScalars=true]),
    #"Changed Type1" = Table.TransformColumnTypes(#"Promoted Headers",{{"Einrichtungscode", type text}, {"Einrichtung", type text}, {"Gruppe_Code", type text}, {"Gruppe", type text}}),
    #"Renamed Columns" = Table.RenameColumns(#"Changed Type1",{{"Einrichtungscode", "Einrichtung_Untergruppe_ID"}, {"Gruppe_Code", "Einrivhtung_Gruppe_Id"}})
in
    #"Renamed Columns"