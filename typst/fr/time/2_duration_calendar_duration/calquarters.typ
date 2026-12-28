#import "../nelson_help.typ": *

= calquarters <time:2_duration_calendar_duration.calquarters>

Crée des durées calendaires contenant des trimestres calendaires.

== Syntaxe

- #raw("c = calquarters(x)");
- #raw("c = calquarters(x, 'ArithmeticMethod', method)");

== Argument d'entrée

/ inputs: Nombres numériques de trimestres.

== Argument de sortie

/ output: Un tableau calendarDuration avec chaque trimestre stocke comme trois mois.

== Description

Crée des durées calendaires contenant des trimestres calendaires.

 Utilisez calquarters pour les décalages calendaires bases sur les mois. Cela diffère de days ou duration car la longueur des mois varie.

 Array-valued inputs keep their data shape when the operation supports arrays. Scalar operands are expanded where the implementation defines scalar expansion.

 #strong[ArithmeticMethod]; peut valoir 'default' ou 'endofquarter' (voir #strong[calendarDuration];) : avec 'endofquarter', une fin de trimestre reste une fin de trimestre quand la durée calendaire est ajoutée à un datetime.


== Exemple

Utilisation de base.

``````matlab
datetime(2024, 1, 31) + calquarters(1)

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
