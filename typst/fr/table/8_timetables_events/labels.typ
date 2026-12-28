#import "../nelson_help.typ": *

= labels <table:8_timetables_events.labels>

Indice de ligne de timetable par valeurs de temps de ligne.

== Syntaxe

- #raw("S = labels(lbls)");

== Argument d'entrée

/ lbls: tableau datetime, duration, double ou single : valeurs de temps de ligne à sélectionner.

== Argument de sortie

/ S: indice de ligne de timetable.

== Description

#strong[labels]; distingue les valeurs de temps de ligne des positions de ligne quand un timetable a des temps de ligne numériques : #strong[TT(labels(3), :)]; sélectionne les lignes dont le temps vaut 3, alors que #strong[TT(3, :)]; est la troisième ligne. Toutes les lignes à une valeur de label sont sélectionnées, label par label. Dans une affectation, un label qui n'est pas un temps de ligne ajoute une ligne. Des labels datetime ou duration sélectionnent comme des indices datetime ou duration.


== Exemple

Lignes par valeur ou par position.

``````matlab
TT = timetable([37.3; 39.1; 42.3], 'RowTimes', [1; 3; 236], 'VariableNames', {'Temp'})
TT(labels(3), :)
TT(3, :)

``````


== Voir aussi

#nlink(<table:1_create_convert_tables.timetable>)[timetable];, #nlink(<table:8_timetables_events.withtol>)[withtol];, #nlink(<table:8_timetables_events.timerange>)[timerange];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
