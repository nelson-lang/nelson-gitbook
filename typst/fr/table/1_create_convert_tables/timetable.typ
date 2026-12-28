#import "../nelson_help.typ": *

= timetable <table:1_create_convert_tables.timetable>

Créer une timetable à partir de variables et de temps de lignes.

== Syntaxe

- #raw("TT = timetable(rowTimes, var1, ..., varN)");
- #raw("TT = timetable(var1, ..., varN, 'RowTimes', rowTimes)");
- #raw("TT = timetable('Size', sz, 'VariableTypes', types)");

== Argument d'entrée

/ rowTimes: Vecteur datetime ou duration utilisé comme temps de lignes.
/ var1, ..., varN: Variables avec une ligne par temps de ligne.

== Argument de sortie

/ TT: Objet timetable.

== Description

#strong[timetable]; crée une timetable, un objet tabulaire dont les lignes sont identifiées par des temps.

 Les temps de lignes peuvent être fournis comme premier argument ou avec l'argument nom-valeur #strong['RowTimes'];.

 Les noms de variables, noms de dimensions, description, données utilisateur et propriétés personnalisées sont stockés dans #strong[TT.Properties];.

 Les temps de ligne peuvent aussi être des nombres réels #strong[double]; ou #strong[single]; (distance, profondeur, ...), donnés par l'argument nom-valeur #strong[RowTimes];, ou produits par un #strong[StartTime]; ou un #strong[TimeStep]; numérique (#strong[timetable(x, 'SampleRate', 100, 'StartTime', 1)]; donne 1, 1.01, 1.02, ...). Un indice numérique reste une position de ligne : utilisez #strong[labels]; pour sélectionner les lignes par leurs temps de ligne numériques (#strong[TT(labels(3), :)];). Le premier argument positionnel doit rester un vecteur datetime ou duration.


== Exemple

``````matlab
t = datetime(2024, 1, 1) + days(0:2)';
TT = timetable(t, [10; 20; 30], 'VariableNames', {'A'});
TT.Properties.RowTimes
``````


== Voir aussi

#nlink(<table:1_create_convert_tables.table>)[table];, #nlink(<table:1_create_convert_tables.array2timetable>)[array2timetable];, #nlink(<table:1_create_convert_tables.table2timetable>)[table2timetable];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
