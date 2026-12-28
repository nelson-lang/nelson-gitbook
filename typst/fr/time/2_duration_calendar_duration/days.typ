#import "../nelson_help.typ": *

= days <time:2_duration_calendar_duration.days>

Crée des durées depuis des jours ou convertit des durées en jours.

== Syntaxe

- #raw("d = days(x)");
- #raw("x = days(d)");

== Argument d'entrée

/ inputs: Nombres de jours numériques ou tableaux duration.

== Argument de sortie

/ output: Un tableau duration pour une entrée numérique, ou des nombres de jours double pour une entrée duration.

== Description

Crée des durées depuis des jours ou convertit des durées en jours.

 days représente des périodes écoulées de 24 heures. Pour une arithmétique calendaire en calendarDuration, utilisez caldays.

 Array-valued inputs keep their data shape when the operation supports arrays. Scalar operands are expanded where the implementation defines scalar expansion.


== Exemple

Utilisation de base.

``````matlab
d = days([1 2])
seconds(d)
days(hours(48))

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
