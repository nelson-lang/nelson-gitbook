#import "../nelson_help.typ": *

= timeseries.setabstime <time:8_timeseries.timeseries.setabstime>

Définit la date de début absolue des temps d'échantillon.

== Syntaxe

- #raw("tsOut = setabstime(ts, startDate)");

== Argument d'entrée

/ ts: Objet timeseries en entrée.
/ startDate: Chaîne de date utilisée comme origine temporelle absolue.

== Argument de sortie

/ tsOut: Objet timeseries en sortie avec la date de début absolue définie.

== Description

#strong[setabstime]; Stocke une date de début absolue dans TimeInfo. Les temps d'échantillon numériques restent relatifs à cette date de début.


== Exemple

``````matlab
ts = timeseries([1; 2], [0; 1]);
ts = setabstime(ts, '01-Jan-2024');
ts.TimeInfo.StartDate

``````


== Voir aussi

#nlink(<time:8_timeseries.timeseries>)[timeseries];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
