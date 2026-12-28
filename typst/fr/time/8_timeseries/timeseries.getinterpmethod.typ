#import "../nelson_help.typ": *

= timeseries.getinterpmethod <time:8_timeseries.timeseries.getinterpmethod>

Renvoie le nom de la méthode d'interpolation.

== Syntaxe

- #raw("method = getinterpmethod(ts)");

== Argument d'entrée

/ ts: Objet timeseries en entrée.

== Argument de sortie

/ method: Nom de la méthode d'interpolation.

== Description

#strong[getinterpmethod]; Lit la méthode d'interpolation stockée dans ts.DataInfo.Interpolation.


== Exemple

``````matlab
ts = timeseries([1; 2; 3]);
ts = setinterpmethod(ts, 'nearest');
getinterpmethod(ts)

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
