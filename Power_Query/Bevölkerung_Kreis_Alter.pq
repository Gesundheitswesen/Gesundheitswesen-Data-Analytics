let
    Source = Csv.Document(File.Contents("XXX"),[Delimiter=";", Columns=8, Encoding=65001, QuoteStyle=QuoteStyle.None]),
    #"Promoted Headers" = Table.PromoteHeaders(Source, [PromoteAllScalars=true]),
    #"Changed Type" = Table.TransformColumnTypes(#"Promoted Headers",{{"Bevoelkerung_ID", Int64.Type}, {"Region_ID", Int64.Type}, {"Quell_Regionscode", Int64.Type}, {"Regionsebene", type text}, {"Jahr", Int64.Type}, {"Geschlechtscode", type text}, {"Anzahl", Int64.Type}, {"Alter_ID", type text}})
in
    #"Changed Type"