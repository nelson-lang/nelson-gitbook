#import "../nelson_help.typ": *

= years <time:2_duration_calendar_duration.years>

Crée des durées depuis des années ou convertit des durées en années.

== Syntaxe

- #raw("d = years(x)");
- #raw("x = years(d)");

== Argument d'entrée

/ inputs: Nombres d années numériques ou tableaux duration.

== Argument de sortie

/ output: Un tableau duration pour une entrée numérique, ou des nombres d années double pour une entrée duration.

== Description

Crée des durées depuis des années ou convertit des durées en années.

 Une année vaut 365.2425 jours pour la conversion en temps écoule. Pour l arithmétique calendaire par années, utilisez calyears.

 Array-valued inputs keep their data shape when the operation supports arrays. Scalar operands are expanded where the implementation defines scalar expansion.


== Exemple

Utilisation de base.

``````matlab
d = years([1 2])
seconds(d)
years(d)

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
