let
    Source = Csv.Document(File.Contents("XXX"),[Delimiter=",", Columns=10, Encoding=65001, QuoteStyle=QuoteStyle.None]),
    #"Promoted Headers" = Table.PromoteHeaders(Source, [PromoteAllScalars=true]),
    #"Changed Type" = Table.TransformColumnTypes(#"Promoted Headers",{{"Jahr", Int64.Type}, {"Geschlechtscode", type text}, {"Alter_ID", type text}, {"Altersgruppe", type text}, {"Krankheitscode", type text}, {"Krankheitsbezeichnung", type text}, {"Hauptgruppe_ICD", type text}, {"Untergruppe_ICD", type text}, {"Kosten_Mio_EUR", Int64.Type}, {"Quellcode", type text}}),
    #"Removed Columns" = Table.RemoveColumns(#"Changed Type",{"Altersgruppe", "Krankheitscode"}),
    #"Filtered Rows" = Table.SelectRows(#"Removed Columns", each ([Kosten_Mio_EUR] <> -2 and [Kosten_Mio_EUR] <> -1 and [Kosten_Mio_EUR] <> 0)),
    #"Added Custom" = Table.AddColumn(#"Filtered Rows", "Custom", each Text.Trim(
    Text.Replace(
        Text.Replace([Krankheitsbezeichnung], "Rest_inkl_x – ", ""),
        "Sonstige – ", ""
    )
)),
    #"Filtered Rows1" = Table.SelectRows(#"Added Custom", each true),
    #"Changed Type1" = Table.TransformColumnTypes(#"Filtered Rows1",{{"Custom", type text}}),
    #"Reordered Columns" = Table.ReorderColumns(#"Changed Type1",{"Jahr", "Geschlechtscode", "Alter_ID", "Krankheitsbezeichnung", "Custom", "Hauptgruppe_ICD", "Untergruppe_ICD", "Kosten_Mio_EUR", "Quellcode"}),
    #"Removed Columns1" = Table.RemoveColumns(#"Reordered Columns",{"Krankheitsbezeichnung"}),
    #"Renamed Columns" = Table.RenameColumns(#"Removed Columns1",{{"Custom", "Krankheitsbezeichnung"}}),
    #"Added Custom1" = Table.AddColumn(#"Renamed Columns", "Custom", each Text.Replace([Hauptgruppe_ICD], "ICD10-", "")),
    #"Reordered Columns1" = Table.ReorderColumns(#"Added Custom1",{"Jahr", "Geschlechtscode", "Alter_ID", "Krankheitsbezeichnung", "Hauptgruppe_ICD", "Custom", "Untergruppe_ICD", "Kosten_Mio_EUR", "Quellcode"}),
    #"Changed Type2" = Table.TransformColumnTypes(#"Reordered Columns1",{{"Custom", type text}}),
    #"Filtered Rows2" = Table.SelectRows(#"Changed Type2", each true),
    #"Added Custom2" = Table.AddColumn(#"Filtered Rows2", "Custom.1", each Text.BeforeDelimiter([Custom], "_")),
    #"Removed Columns2" = Table.RemoveColumns(#"Added Custom2",{"Custom"}),
    #"Reordered Columns2" = Table.ReorderColumns(#"Removed Columns2",{"Jahr", "Geschlechtscode", "Alter_ID", "Krankheitsbezeichnung", "Hauptgruppe_ICD", "Custom.1", "Untergruppe_ICD", "Kosten_Mio_EUR", "Quellcode"}),
    #"Renamed Columns1" = Table.RenameColumns(#"Reordered Columns2",{{"Custom.1", "Krankheit_Gruppe_ID"}}),
    #"Removed Columns3" = Table.RemoveColumns(#"Renamed Columns1",{"Hauptgruppe_ICD"}),
    #"Filtered Rows3" = Table.SelectRows(#"Removed Columns3", each ([Krankheit_Gruppe_ID] <> "TOTAL")),
    #"Added Custom3" = Table.AddColumn(#"Filtered Rows3", "Custom", each Text.Replace(
    Text.Replace([Untergruppe_ICD], "ICD10-", ""),
    "_S", ""
)),
    #"Changed Type3" = Table.TransformColumnTypes(#"Added Custom3",{{"Custom", type text}}),
    #"Reordered Columns3" = Table.ReorderColumns(#"Changed Type3",{"Jahr", "Geschlechtscode", "Alter_ID", "Krankheitsbezeichnung", "Krankheit_Gruppe_ID", "Untergruppe_ICD", "Custom", "Kosten_Mio_EUR", "Quellcode"}),
    #"Removed Columns4" = Table.RemoveColumns(#"Reordered Columns3",{"Untergruppe_ICD"}),
    #"Renamed Columns2" = Table.RenameColumns(#"Removed Columns4",{{"Custom", "Krankheit_Untergruppe_ID"}}),
    #"Added Custom4" = Table.AddColumn(#"Renamed Columns2", "Custom", each Text.BeforeDelimiter(
    Text.Replace([Krankheit_Untergruppe_ID], "ICD10-", ""),
    "_"
)),
    #"Filtered Rows4" = Table.SelectRows(#"Added Custom4", each true),
    #"Reordered Columns4" = Table.ReorderColumns(#"Filtered Rows4",{"Jahr", "Geschlechtscode", "Alter_ID", "Krankheitsbezeichnung", "Krankheit_Gruppe_ID", "Custom", "Krankheit_Untergruppe_ID", "Kosten_Mio_EUR", "Quellcode"}),
    #"Removed Columns5" = Table.RemoveColumns(#"Reordered Columns4",{"Krankheit_Untergruppe_ID"}),
    #"Renamed Columns3" = Table.RenameColumns(#"Removed Columns5",{{"Custom", "Krankheit_Untergruppe_ID"}}),
    #"Removed Columns6" = Table.RemoveColumns(#"Renamed Columns3",{"Quellcode"}),
    #"Changed Type4" = Table.TransformColumnTypes(#"Removed Columns6",{{"Krankheit_Gruppe_ID", type text}, {"Krankheit_Untergruppe_ID", type text}}),
    #"Added Custom5" = Table.AddColumn(#"Changed Type4", "Custom", each if List.Contains(
    {"H00-H59", "H60-H95", "H60-H99"},
    [Krankheit_Gruppe_ID]
)
then "H00-H99"
else [Krankheit_Gruppe_ID]),
    #"Filtered Rows5" = Table.SelectRows(#"Added Custom5", each true),
    #"Reordered Columns5" = Table.ReorderColumns(#"Filtered Rows5",{"Jahr", "Geschlechtscode", "Alter_ID", "Krankheitsbezeichnung", "Krankheit_Gruppe_ID", "Custom", "Krankheit_Untergruppe_ID", "Kosten_Mio_EUR"}),
    #"Removed Columns7" = Table.RemoveColumns(#"Reordered Columns5",{"Krankheit_Gruppe_ID"}),
    #"Renamed Columns4" = Table.RenameColumns(#"Removed Columns7",{{"Custom", "Krankheit_Gruppe_ID"}}),
    #"Changed Type5" = Table.TransformColumnTypes(#"Renamed Columns4",{{"Krankheit_Gruppe_ID", type text}})
in
    #"Changed Type5"