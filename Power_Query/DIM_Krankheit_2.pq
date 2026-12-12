let
    Source = Krankheitskosten,
    #"Removed Duplicates" = Table.Distinct(Source, {"Krankheit_Untergruppe_ID"}),
    #"Removed Columns" = Table.RemoveColumns(#"Removed Duplicates",{"Kosten_Mio_EUR", "Geschlechtscode", "Jahr", "Alter_ID"}),
    #"Merged Queries" = Table.NestedJoin(#"Removed Columns", {"Krankheit_Untergruppe_ID"}, #"Kosten_Einrichtungen _dim_kh", {"Krankheit_Untergruppe_ID"}, "Kosten_Einrichtungen _dim_kh", JoinKind.FullOuter),
    #"Expanded Kosten_Einrichtungen _dim_kh" = Table.ExpandTableColumn(#"Merged Queries", "Kosten_Einrichtungen _dim_kh", {"Krankheit_Untergruppe_ID"}, {"Kosten_Einrichtungen _dim_kh.Krankheit_Untergruppe_ID"}),
    #"Replaced Value" = Table.ReplaceValue(#"Expanded Kosten_Einrichtungen _dim_kh",null,"Ausgleichsposten",Replacer.ReplaceValue,{"Krankheitsbezeichnung"}),
    #"Replaced Value1" = Table.ReplaceValue(#"Replaced Value",null,"TOTAL_S",Replacer.ReplaceValue,{"Krankheit_Gruppe_ID"}),
    #"Replaced Value2" = Table.ReplaceValue(#"Replaced Value1",null,"TOTAL_S",Replacer.ReplaceValue,{"Krankheit_Untergruppe_ID"}),
    #"Removed Columns1" = Table.RemoveColumns(#"Replaced Value2",{"Kosten_Einrichtungen _dim_kh.Krankheit_Untergruppe_ID"}),
    #"Merged Queries1" = Table.NestedJoin(#"Removed Columns1", {"Krankheit_Gruppe_ID"}, DIM_Mapping_Todesfaelle, {"DIM_Mapping.Krankheit_Gruppe_ID"}, "DIM_Mapping_Todesfaelle", JoinKind.FullOuter),
    #"Expanded DIM_Mapping_Todesfaelle" = Table.ExpandTableColumn(#"Merged Queries1", "DIM_Mapping_Todesfaelle", {"Custom"}, {"DIM_Mapping_Todesfaelle.Custom"}),
    #"Replaced Value3" = Table.ReplaceValue(#"Expanded DIM_Mapping_Todesfaelle",null,"V01-Y98",Replacer.ReplaceValue,{"Krankheit_Gruppe_ID"}),
    #"Replaced Value4" = Table.ReplaceValue(#"Replaced Value3",null,"V01-Y98",Replacer.ReplaceValue,{"Krankheit_Untergruppe_ID"}),
    #"Replaced Value5" = Table.ReplaceValue(#"Replaced Value4",null,"Äußere Ursachen von Morbidität und Mortalität",Replacer.ReplaceValue,{"Krankheitsbezeichnung"}),
    #"Removed Columns2" = Table.RemoveColumns(#"Replaced Value5",{"DIM_Mapping_Todesfaelle.Custom"}),
    #"Merged Queries2" = Table.NestedJoin(#"Removed Columns2", {"Krankheit_Untergruppe_ID"}, #"Kosten_Einrichtungen _dim_kh", {"Krankheit_Untergruppe_ID"}, "Krankheitskosten", JoinKind.FullOuter),
    #"Expanded Krankheitskosten1" = Table.ExpandTableColumn(#"Merged Queries2", "Krankheitskosten", {"Krankheit_Untergruppe_ID"}, {"Krankheitskosten.Krankheit_Untergruppe_ID"}),
    #"Removed Columns3" = Table.RemoveColumns(#"Expanded Krankheitskosten1",{"Krankheitskosten.Krankheit_Untergruppe_ID"})
in
    #"Removed Columns3"