let
    Source = Todesfaelle_neu,
    #"Removed Duplicates" = Table.Distinct(Source, {"Todesursache_ID"})
in
    #"Removed Duplicates"