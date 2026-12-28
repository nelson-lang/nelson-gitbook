#import "../nelson_help.typ": *

= histfit <statistics:1_descriptive_statistics_visualization.histfit>

Histogramme avec courbe de distribution ajustée.

== Syntaxe

- #raw("histfit(data)");
- #raw("histfit(data, nbins)");
- #raw("histfit(data, nbins, dist)");
- #raw("histfit(ax, ...)");
- #raw("h = histfit(...)");

== Description

#strong[histfit]; affiche un histogramme et superpose une courbe de densité ajustée, mise à l'échelle sur les comptes de l'histogramme.

 La distribution par défaut est normale. Les noms de distribution pris en charge incluent normal, kernel, exponential, gamma, beta, extrême value, half normal, lognormal, logistic, loglogistic, rayleigh et weibull.


== Exemple

``````matlab
x = randn(100, 1);
histfit(x, 12)
``````


#align(center)[#image("histfit.svg")]

== Voir aussi

#nlink(<graphics:1_plots.4_data_distribution_plots.histogram>)[histogram];, #nlink(<statistics:1_descriptive_statistics_visualization.ksdensity>)[ksdensity];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
