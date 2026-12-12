let
    Source = Csv.Document(File.Contents("XXX"),[Delimiter=";", Columns=3, Encoding=65001, QuoteStyle=QuoteStyle.None]),
    #"Changed Type" = Table.TransformColumnTypes(Source,{{"Column1", type text}, {"Column2", type text}, {"Column3", type text}}),
    #"Replaced Value" = Table.ReplaceValue(#"Changed Type","Krankheiten d. Nervensystems","Krankheiten d. Nervensystems und der Sinnenorgane",Replacer.ReplaceText,{"Column2"}),
    #"Promoted Headers" = Table.PromoteHeaders(#"Replaced Value", [PromoteAllScalars=true]),
    #"Changed Type1" = Table.TransformColumnTypes(#"Promoted Headers",{{"DIM_Mapping.Krankheit_Gruppe_ID", type text}, {"Custom", type text}, {"Todesursache", type text}})
in
    #"Changed Type1"