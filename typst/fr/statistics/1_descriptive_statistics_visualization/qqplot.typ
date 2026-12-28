#import "../nelson_help.typ": *

= qqplot <statistics:1_descriptive_statistics_visualization.qqplot>

Trace quantile-quantile.

== Syntaxe

- #raw("qqplot(x)");
- #raw("qqplot(x, y)");
- #raw("qqplot(..., p)");
- #raw("h = qqplot(...)");

== Description

#strong[qqplot]; crée un trace quantile-quantile pour des données d'échantillon.

 Avec un échantillon, Nelson compare les quantiles de l'échantillon aux quantiles normaux standards. Avec deux échantillons, Nelson compare les quantiles empiriques des deux échantillons. La valeur retournée contient les handles des lignes pour les données, la ligne des quartiles et la ligne de référence extrapolée.


== Exemple

``````matlab
x = randn(100, 1);
qqplot(x)
``````


#align(center)[#image("qqplot.svg")]

== Voir aussi

#nlink(<statistics:1_descriptive_statistics_visualization.quantile>)[quantile];, #nlink(<statistics:2_probability_distributions.norminv>)[norminv];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
