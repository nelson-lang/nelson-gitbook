#import "../nelson_help.typ": *

= nweekdate <time:1_create_date_time_arrays.nweekdate>

Renvoie le n-ieme jour de semaine sélectionne dans un mois.

== Syntaxe

- #raw("d = nweekdate(n, weekdayNumber, yearNumber, monthNumber)");

== Argument d'entrée

/ inputs: Numéro d occurrence, numéro de jour de semaine, année et mois.

== Argument de sortie

/ output: Un numéro de date série, ou NaN lorsque l occurrence demandée n existe pas.

== Description

Renvoie le n-ieme jour de semaine sélectionne dans un mois.

 Les numéros de jours suivent weekday: dimanche vaut 1 et samedi vaut 7.

 Array-valued inputs keep their data shape when the operation supports arrays. Scalar operands are expanded where the implementation defines scalar expansion.


== Exemple

Utilisation de base.

``````matlab
datestr(nweekdate(2, 2, 2024, 1))
nweekdate(5, 2, 2024, 2)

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
