#import "../nelson_help.typ": *

= week <time:3_date_time_components.week>

Calcule les numéros de semaine dans l année calendaire.

== Syntaxe

- #raw("w = week(t)");

== Argument d'entrée

/ inputs: Valeurs datetime, numéros de date série ou entrées compatibles date.

== Argument de sortie

/ output: Un tableau double de numéros de semaine commençant a 1.

== Description

Calcule les numéros de semaine dans l année calendaire.

 L implémentation compte des blocs de sept jours depuis le 1 janvier de chaque année.

 Array-valued inputs keep their data shape when the operation supports arrays. Scalar operands are expanded where the implementation defines scalar expansion.


== Exemple

Utilisation de base.

``````matlab
week(datetime(2024, 1, 1))
week(datetime(2024, 1, 8))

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
