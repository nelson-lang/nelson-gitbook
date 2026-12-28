#import "../nelson_help.typ": *

= eomdate <time:1_create_date_time_arrays.eomdate>

Renvoie le numéro de date série du dernier jour d un mois.

== Syntaxe

- #raw("d = eomdate(y, m)");

== Argument d'entrée

/ inputs: Nombres d années et de mois. Les tableaux sont supportés lorsque les tailles sont compatibles avec datenum et eomday.

== Argument de sortie

/ output: Un numéro de date série pour la fin de chaque mois demandé.

== Description

Renvoie le numéro de date série du dernier jour d un mois.

 eomdate combine eomday avec datenum et renvoie des dates plutôt que des numéros de jours.

 Array-valued inputs keep their data shape when the operation supports arrays. Scalar operands are expanded where the implementation defines scalar expansion.


== Exemple

Utilisation de base.

``````matlab
eomdate(2024, 2)
datestr(eomdate(2024, 2))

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
