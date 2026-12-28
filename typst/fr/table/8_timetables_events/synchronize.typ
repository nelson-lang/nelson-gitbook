#import "../nelson_help.typ": *

= synchronize <table:8_timetables_events.synchronize>

Synchroniser des timetables sur des temps communs.

== Syntaxe

- #raw("TT = synchronize(TT1, TT2)");
- #raw("TT = synchronize(TT1, TT2, newTimeBasis, method)");
- #raw("TT = synchronize(TT1, TT2, newTimes, method)");
- #raw("TT = synchronize(TT1, TT2, 'regular', method, 'TimeStep', dt)");

== Argument d'entrée

/ TT1, TT2: Timetables d'entrée.
/ newTimeBasis: 'union', 'intersection', 'first' ou 'last'.
/ method: Méthode utilisée pour retimer chaque timetable en entrée.

== Argument de sortie

/ TT: Timetable synchronisée.

== Description

#strong[synchronize]; combine des timetables et aligne leurs variables sur des temps de lignes communs.

 Les bases temporelles prises en charge incluent union, intersection, first, last, les grilles régulières, les pas nommés et les vecteurs temporels explicites.

 La méthode de retiming est transmise à #strong[retime];, y compris les méthodes de remplissage, voisinage, interpolation et agregation.


== Exemple

``````matlab
t = datetime(2024, 1, 1) + days(0:1)';
TT1 = timetable(t, [1; 2], 'VariableNames', {'A'});
TT2 = timetable(t, [10; 20], 'VariableNames', {'B'});
TT = synchronize(TT1, TT2)
``````


== Voir aussi

#nlink(<table:8_timetables_events.retime>)[retime];, #nlink(<table:1_create_convert_tables.timetable>)[timetable];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
