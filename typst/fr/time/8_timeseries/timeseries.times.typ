#import "../nelson_help.typ": *

= timeseries.times <time:8_timeseries.timeseries.times>

Multiplication élément par élément des données timeseries.

== Syntaxe

- #raw("tsOut = times(a, b)");
- #raw("tsOut = a .* b");

== Argument d'entrée

/ a: Objet timeseries gauche ou scalaire.
/ b: Objet timeseries droit ou scalaire.

== Argument de sortie

/ tsOut: Objet timeseries résultant.

== Description

#strong[times]; Multiplie les valeurs de données élément par élément et préserve l'axe temporel d'une entrée timeseries.


== Exemple

``````matlab
ts = timeseries([1; 2], [1; 2]);
out = ts .* 10;
out.Data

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
