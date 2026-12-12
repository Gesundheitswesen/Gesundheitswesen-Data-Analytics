let
    Source = Kosten_Einrichtungen,
    #"Removed Duplicates" = Table.Distinct(Source, {"Krankheit_Untergruppe_ID"}),
    #"Removed Columns" = Table.RemoveColumns(#"Removed Duplicates",{"Region_ID", "Jahr", "Geschlechtscode", "Einrichtung_Gruppe_ID", "Einrichtungs_Untergruppe_ID", "Kosten_Mio_EUR"})
in
    #"Removed Columns"