let
    Source = Excel.Workbook(File.Contents("XXX"), null, true),
    Todesfaelle_Bund_Sheet = Source{[Item="Todesfaelle_Bund",Kind="Sheet"]}[Data],
    #"Promoted Headers" = Table.PromoteHeaders(Todesfaelle_Bund_Sheet, [PromoteAllScalars=true]),
    #"Changed Type" = Table.TransformColumnTypes(#"Promoted Headers",{{"Todesfall_ID", type text}, {"Region_ID", Int64.Type}, {"Jahr", Int64.Type}, {"Geschlechtscode", type text}, {"Krankheitscode", type text}, {"ICD_Kandidat", type text}, {"Anzahl", Int64.Type}, {"Status", type text}, {"Alter_ID", type text}, {"Original_Krankheitscode", type text}, {"Original_Krankheitsbezeichnung", type text}, {"Hierarchiestufe", Int64.Type}, {"Quellzeilen", Int64.Type}, {"Numerische_Werte", Int64.Type}, {"Teilbetrag_bekannt", Int64.Type}}),
    #"Removed Columns" = Table.RemoveColumns(#"Changed Type",{"Todesfall_ID"}),
    #"Filtered Rows" = Table.SelectRows(#"Removed Columns", each ([Anzahl] <> null)),
    #"Removed Columns1" = Table.RemoveColumns(#"Filtered Rows",{"Status", "Hierarchiestufe", "Quellzeilen", "Numerische_Werte", "Teilbetrag_bekannt"}),
    #"Split Column by Delimiter" = Table.SplitColumn(#"Removed Columns1", "Original_Krankheitscode", Splitter.SplitTextByDelimiter(":", QuoteStyle.None), {"Original_Krankheitscode.1", "Original_Krankheitscode.2"}),
    #"Changed Type1" = Table.TransformColumnTypes(#"Split Column by Delimiter",{{"Original_Krankheitscode.1", type text}, {"Original_Krankheitscode.2", type text}}),
    #"Removed Columns2" = Table.RemoveColumns(#"Changed Type1",{"Original_Krankheitscode.1"}),
    #"Renamed Columns" = Table.RenameColumns(#"Removed Columns2",{{"Original_Krankheitscode.2", "Todesursache_ID"}}),
    #"Reordered Columns" = Table.ReorderColumns(#"Renamed Columns",{"Region_ID", "Jahr", "Geschlechtscode", "Krankheitscode", "ICD_Kandidat", "Todesursache_ID", "Anzahl", "Alter_ID", "Original_Krankheitsbezeichnung"}),
    #"Split Column by Delimiter1" = Table.SplitColumn(#"Reordered Columns", "Krankheitscode", Splitter.SplitTextByDelimiter(":", QuoteStyle.None), {"Krankheitscode.1", "Krankheitscode.2"}),
    #"Changed Type2" = Table.TransformColumnTypes(#"Split Column by Delimiter1",{{"Krankheitscode.1", type text}, {"Krankheitscode.2", type text}}),
    #"Removed Columns3" = Table.RemoveColumns(#"Changed Type2",{"Krankheitscode.1"}),
    #"Renamed Columns1" = Table.RenameColumns(#"Removed Columns3",{{"Krankheitscode.2", "Gruppe_ID"}})
in
    #"Renamed Columns1"