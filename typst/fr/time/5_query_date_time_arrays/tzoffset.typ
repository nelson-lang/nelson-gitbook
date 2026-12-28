#import "../nelson_help.typ": *

= tzoffset <time:5_query_date_time_arrays.tzoffset>

Renvoie les décalages UTC pour des valeurs datetime avec fuseau horaire.

== Syntaxe

- #raw("d = tzoffset(t)");
- #raw("[d, dst] = tzoffset(t)");

== Argument d'entrée

/ t: Un tableau datetime dont TimeZone est vide, un décalage fixe, local ou un nom de fuseau supporté.

== Argument de sortie

/ d: Un tableau duration contenant les décalages par rapport à UTC, au format 'hh:mm'.
/ dst: Un tableau duration contenant le décalage d'heure d'été inclus dans d, au format 'hh:mm'.

== Description

Renvoie les décalages UTC pour des valeurs datetime avec fuseau horaire.

 Les décalages de fuseaux nommés sont lus depuis la base timezone embarquée. Les décalages fixes comme +02:30 sont analysés directement.

 Les éléments NaT, ou les tableaux datetime sans fuseau horaire, donnent des décalages NaN.

 Array-valued inputs keep their data shape when the operation supports arrays. Scalar operands are expanded where the implementation defines scalar expansion.


== Exemple

Utilisation de base.

``````matlab
tzoffset(datetime(2024, 7, 1, 'TimeZone', 'Europe/Paris'))
tzoffset(datetime(2024, 1, 1, 'TimeZone', '+02:30'))
[d, dst] = tzoffset(datetime(2024, [1 7], 1, 'TimeZone', 'America/New_York'))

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
