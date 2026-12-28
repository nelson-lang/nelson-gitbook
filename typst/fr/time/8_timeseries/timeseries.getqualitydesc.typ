#import "../nelson_help.typ": *

= timeseries.getqualitydesc <time:8_timeseries.timeseries.getqualitydesc>

Renvoie les descriptions de qualité pour les codes de qualité.

== Syntaxe

- #raw("desc = getqualitydesc(ts, codes)");

== Argument d'entrée

/ ts: Objet timeseries en entrée.
/ codes: Codes de qualité à décrire.

== Argument de sortie

/ desc: Descriptions des codes de qualité.

== Description

#strong[getqualitydesc]; Recherche les descriptions des codes de qualité dans ts.QualityInfo.


== Exemple

``````matlab
ts = timeseries([1; 2], [1; 2]);
ts.QualityInfo = tsdata.qualmetadata('Code', [0 1], 'Description', {'ok', 'bad'});
getqualitydesc(ts, [0 1])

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
