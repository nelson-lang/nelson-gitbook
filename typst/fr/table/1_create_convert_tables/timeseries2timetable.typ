#import "../nelson_help.typ": *

= timeseries2timetable <table:1_create_convert_tables.timeseries2timetable>

Convertir des données de série temporelle en timetable.

== Syntaxe

- #raw("TT = timeseries2timetable(ts)");
- #raw("TT = timeseries2timetable(ts1, ..., tsN)");
- #raw("TT = timeseries2timetable(tsArray)");

== Argument d'entrée

/ ts: Données de série temporelle.
/ ts1, ..., tsN: Séries temporelles partageant le même vecteur de temps, les mêmes TimeInfo Units et TimeInfo StartDate.
/ tsArray: Tableau non vide de séries temporelles, converti dans l'ordre des colonnes. Il doit être la seule entrée.

== Argument de sortie

/ TT: Objet timetable.

== Description

#strong[timeseries2timetable]; convertit un objet timeseries en timetable.

 Les temps numériques relatifs deviennent des durées. Les métadonnées de temps absolu deviennent des temps datetime.

 Chaque série temporelle devient une variable, nommée d'après la propriété #strong[Name]; de la série, ou #strong[Data]; si elle est vide. Les noms en double sont rendus uniques. Pour combiner des séries ayant des vecteurs de temps différents, convertissez-les séparément puis utilisez #strong[synchronize];.


== Exemple

``````matlab
ts = timeseries([1; 2; 3], [0; 1; 2], 'Name', 'speed');
TT = timeseries2timetable(ts)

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
