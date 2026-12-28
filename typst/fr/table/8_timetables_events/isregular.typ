#import "../nelson_help.typ": *

= isregular <table:8_timetables_events.isregular>

Déterminer si les temps de lignes sont régulièrement espaces.

== Syntaxe

- #raw("tf = isregular(TT)");

== Argument d'entrée

/ TT: Timetable d'entrée.

== Argument de sortie

/ tf: Scalaire logique.

== Description

#strong[isregular]; renvoie vrai quand toutes les différences entre temps adjacents sont égales.

 L'unité peut aussi être 'endofmonth' (chaque date en fin de mois, à un nombre constant de mois d'écart) ou 'endofquarter' (chaque date en fin de trimestre, à un nombre constant de trimestres d'écart).


== Exemple

``````matlab
TT = timetable(seconds([1; 2; 3]), [10; 20; 30], 'VariableNames', {'A'});
isregular(TT)

``````


== Voir aussi

#nlink(<table:1_create_convert_tables.timetable>)[timetable];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
