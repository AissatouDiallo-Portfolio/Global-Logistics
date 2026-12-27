// Aissatou Diallo / Global Logistics
let
    Serie = List.Numbers(0,31,1),
    Choix = Table.FromList(Serie,Splitter.SplitByNothing(),{"Valeur"}),
    Sortie = Table.TransformColumnTypes(Choix,{{"Valeur",Int64.Type}})
in
    Sortie
