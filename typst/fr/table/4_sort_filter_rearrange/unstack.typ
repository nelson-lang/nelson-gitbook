#import "../nelson_help.typ": *

= unstack <table:4_sort_filter_rearrange.unstack>

Déplie des lignes en variables de table.

== Syntaxe

- #raw("U = unstack(S, dataVar, indicatorVar)");

== Argument d'entrée

/ S: Table empilée.
/ dataVar: Nom de la variable de données.
/ indicatorVar: Nom de la variable indicatrice.

== Argument de sortie

/ U: Table dépliée.

== Description

#strong[unstack]; crée des variables à partir des valeurs d'une variable indicatrice.


== Exemple

``````matlab
S = table({'a'; 'a'; 'b'; 'b'}, {'X'; 'Y'; 'X'; 'Y'}, [1; 3; 2; 4], 'VariableNames', {'ID', 'Measure', 'Value'});
U = unstack(S, 'Value', 'Measure')
``````


== Voir aussi

#nlink(<table:4_sort_filter_rearrange.stack>)[stack];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
