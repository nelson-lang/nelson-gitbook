#import "../nelson_help.typ": *

= timeseries.getdatasamples <time:8_timeseries.timeseries.getdatasamples>

Renvoie les échantillons de données par indice.

== Syntaxe

- #raw("data = getdatasamples(ts, indices)");

== Argument d'entrée

/ ts: Objet timeseries en entrée.
/ indices: Indices d'échantillons.

== Argument de sortie

/ data: Échantillons de données extraits.

== Description

#strong[getdatasamples]; Extrait les valeurs de données pour les indices d'échantillons demandes sans renvoyer d'enveloppe timeseries.


== Exemple

``````matlab
ts = timeseries([10; 20; 30], [1; 2; 3]);
getdatasamples(ts, [1 3])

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
