#import "../nelson_help.typ": *

= addprop <table:4_sort_filter_rearrange.addprop>

Ajoute une propriété personnalisée a une table.

== Syntaxe

- #raw("TB = addprop(TA, name, type)");

== Argument d'entrée

/ TA: Table d'entrée.
/ name: Nom de la propriété personnalisée.
/ type: Type de propriété personnalisée : #strong['table']; ou #strong['variable'];.

== Argument de sortie

/ TB: Table avec propriété personnalisée ajoutée.

== Description

#strong[addprop]; ajoute une propriété personnalisée dans #strong[T.Properties.CustomProperties];. Le type suit les propriétés personnalisées de table: #strong['table']; ou #strong['variable'];.


== Exemple

Ajouter une propriété personnalisée

``````matlab
T = table([1; 2], 'VariableNames', {'A'});
T = addprop(T, 'Source', 'table');
T.Properties.CustomProperties.Source = 'demo';
T.Properties.CustomProperties.Source
``````


== Voir aussi

#nlink(<table:4_sort_filter_rearrange.rmprop>)[rmprop];, #nlink(<table:1_create_convert_tables.table>)[table];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
