#import "../nelson_help.typ": *

= month <time:3_date_time_components.month>

Extrait les numéros ou noms de mois de valeurs de date et heure.

== Syntaxe

- #raw("m = month(t)");
- #raw("name = month(t, 'name')");
- #raw("abbr = month(t, 'shortname')");

== Argument d'entrée

/ inputs: Valeurs datetime, numéros de date série ou entrées compatibles date, avec sélecteur optionnel de nom.

== Argument de sortie

/ output: Un tableau double de numéros de mois, ou un tableau string de noms de mois.

== Description

Extrait les numéros ou noms de mois de valeurs de date et heure.

 Utilisez name pour les noms anglais complets et shortname pour les noms abrégés.

 Array-valued inputs keep their data shape when the operation supports arrays. Scalar operands are expanded where the implementation defines scalar expansion.


== Exemple

Utilisation de base.

``````matlab
month(datetime(2024, 5, 17))
month(datetime(2024, 5, 17), 'name')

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
