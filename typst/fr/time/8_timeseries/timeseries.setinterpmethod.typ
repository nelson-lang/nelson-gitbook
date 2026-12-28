#import "../nelson_help.typ": *

= timeseries.setinterpmethod <time:8_timeseries.timeseries.setinterpmethod>

Définit la méthode d'interpolation.

== Syntaxe

- #raw("tsOut = setinterpmethod(ts, method)");

== Argument d'entrée

/ ts: Objet timeseries en entrée.
/ method: Méthode d'interpolation : linear, zoh ou nearest.

== Argument de sortie

/ tsOut: Objet timeseries en sortie avec la méthode d'interpolation définie.

== Description

#strong[setinterpmethod]; Met à jour ts.DataInfo.Interpolation avec la méthode d'interpolation demandée.


== Exemple

``````matlab
ts = timeseries([1; 2; 3]);
ts = setinterpmethod(ts, 'zoh');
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
