#import "../nelson_help.typ": *

= isregular <time:5_query_date_time_arrays.isregular>

Teste si des valeurs datetime sont régulièrement espacées.

== Syntaxe

- #raw("tf = isregular(t)");
- #raw("tf = isregular(t, unit)");

== Argument d'entrée

/ inputs: Un tableau datetime et un sélecteur optionnel comme years, quarters, months, weeks ou days.

== Argument de sortie

/ output: Un scalaire logique.

== Description

Teste si des valeurs datetime sont régulièrement espacées.

 Sans unité, la régularité est testée sur les différences de dates série. Avec une unité calendaire, la fonction compare les indices d unité.

 Array-valued inputs keep their data shape when the operation supports arrays. Scalar operands are expanded where the implementation defines scalar expansion.

 L'unité peut aussi être 'endofmonth' (chaque date en fin de mois, à un nombre constant de mois d'écart) ou 'endofquarter' (chaque date en fin de trimestre, à un nombre constant de trimestres d'écart).


== Exemple

Utilisation de base.

``````matlab
isregular(datetime(2024,1,1):days(1):datetime(2024,1,3))
isregular([datetime(2024,1,1), datetime(2024,2,1), datetime(2024,3,1)], 'months')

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
