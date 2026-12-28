#import "../nelson_help.typ": *

= calmonths <time:2_duration_calendar_duration.calmonths>

Crée des durées calendaires contenant des mois calendaires.

== Syntaxe

- #raw("c = calmonths(x)");
- #raw("c = calmonths(x, 'ArithmeticMethod', method)");

== Argument d'entrée

/ inputs: Nombres numériques de mois.

== Argument de sortie

/ output: Un tableau calendarDuration avec composants mois.

== Description

Crée des durées calendaires contenant des mois calendaires.

 L arithmétique par mois gère les longueurs de mois variables et borne au dernier jour du mois destination si nécessaire.

 Array-valued inputs keep their data shape when the operation supports arrays. Scalar operands are expanded where the implementation defines scalar expansion.

 #strong[ArithmeticMethod]; peut valoir 'default' ou 'endofmonth' (voir #strong[calendarDuration];) : avec 'endofmonth', une fin de mois reste une fin de mois quand la durée calendaire est ajoutée à un datetime.


== Exemple

Utilisation de base.

``````matlab
datetime(2024, 1, 31) + calmonths(1)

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
