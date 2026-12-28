#import "../nelson_help.typ": *

= timeseries.idealfilter <time:8_timeseries.timeseries.idealfilter>

Applique un filtre idéal dans le domaine fréquentiel aux données timeseries.

== Syntaxe

- #raw("tsOut = idealfilter(ts, band)");

== Argument d'entrée

/ ts: Objet timeseries en entrée.
/ band: Bande de fréquences a deux éléments.

== Argument de sortie

/ tsOut: Objet timeseries filtre en sortie.

== Description

#strong[idealfilter]; Filtre les données numériques avec la bande de fréquences idéale demandée et préserve l'axe temporel.


== Exemple

``````matlab
ts = timeseries([1; 2; 3], [1; 2; 3]);
ts2 = idealfilter(ts, [0 1]);
size(ts2.Data)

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
