let
    Source = Csv.Document(File.Contents("XXX"),[Delimiter=";", Columns=8, Encoding=65001, QuoteStyle=QuoteStyle.None]),
    #"Promoted Headers" = Table.PromoteHeaders(Source, [PromoteAllScalars=true]),
    #"Changed Type" = Table.TransformColumnTypes(#"Promoted Headers",{{"Region_ID", Int64.Type}, {"Jahr", Int64.Type}, {"Geschlechtscode", type text}, {"Gruppe_ID", type text}, {"Todesursache_ID", type text}, {"Todesursache_name", type text}, {"Anzahl", Int64.Type}, {"Alter_ID", type text}})
in
    #"Changed Type"