#import "../nelson_help.typ": *

= calyears <time:2_duration_calendar_duration.calyears>

Crée des durées calendaires contenant des années calendaires.

== Syntaxe

- #raw("c = calyears(x)");

== Argument d'entrée

/ inputs: Nombres numériques d années calendaires.

== Argument de sortie

/ output: Un tableau calendarDuration dont les années sont stockées en mois.

== Description

Crée des durées calendaires contenant des années calendaires.

 calyears sert à l arithmétique calendaire, pas a une conversion fixe de temps écoule. Ajouter calyears a datetime préserve le comportement de fin de mois.

 Array-valued inputs keep their data shape when the operation supports arrays. Scalar operands are expanded where the implementation defines scalar expansion.


== Exemple

Utilisation de base.

``````matlab
datetime(2024, 2, 29) + calyears(1)

``````


== Voir aussi

#nlink(<time:1_create_date_time_arrays.datetime>)[datetime];, #nlink(<time:2_duration_calendar_duration.duration>)[duration];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
