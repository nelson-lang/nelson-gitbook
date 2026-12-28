#import "../nelson_help.typ": *

= withtol <table:8_timetables_events.withtol>

Tolérance temporelle pour l'indexation des lignes d'une timetable.

== Syntaxe

- #raw("S = withtol(rowTimes, tol)");

== Argument d'entrée

/ rowTimes: Vecteur datetime ou duration, ou texte converti en datetime.
/ tol: Duration scalaire positive ou nulle.

== Argument de sortie

/ S: Indice de lignes de timetable.

== Description

#strong[withtol]; crée un indice de lignes qui sélectionne les lignes d'une timetable dont les instants sont à moins de #strong[tol]; des instants de #strong[rowTimes]; (bornes incluses). Les lignes sont listées instant par instant, dans l'ordre de #strong[rowTimes];.

 Il s'utilise dans #strong[TT(S, vars)];, #strong[TT{S, vars}];, #strong[TT.name(S)];, ainsi que dans les affectations et suppressions.

 La tolérance doit être inférieure à la moitié du plus petit intervalle entre instants distincts de #strong[rowTimes];, pour qu'aucune ligne ne soit sélectionnée deux fois. Les instants doivent avoir le même type que les instants de la timetable.


== Exemple

``````matlab
TT = timetable(seconds([1; 2; 2.05; 3; 4]), (1:5)', 'VariableNames', {'A'});
S = withtol(seconds([2 3.9]), seconds(0.2))
TT(S, :)
TT.A(withtol(seconds(2), seconds(0.1)))

``````


== Voir aussi

#nlink(<table:8_timetables_events.timerange>)[timerange];, #nlink(<table:1_create_convert_tables.timetable>)[timetable];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
