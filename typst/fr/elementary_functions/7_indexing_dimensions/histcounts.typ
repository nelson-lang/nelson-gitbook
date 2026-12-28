#import "../nelson_help.typ": *

= histcounts <elementary_functions:7_indexing_dimensions.histcounts>

Comptage par classes d'histogramme.

== Syntaxe

- #raw("N = histcounts(X)");
- #raw("N = histcounts(X, nbins)");
- #raw("N = histcounts(X, edges)");
- #raw("[N, edges, bin] = histcounts(...)");

== Argument d'entrée

/ X: tableau numérique ou logique contenant les données a répartir en classes.
/ nbins: scalaire entier positif : nombre de classes demandé.
/ edges: vecteur numérique strictement croissant définissant les bornes des classes.

== Argument de sortie

/ N: vecteur ligne des effectifs par classe.
/ edges: bornes de classes utilisées pour le comptage.
/ bin: tableau de même taille que X contenant l'indice de classe de chaque élément.

== Description

histcounts compte les éléments de X qui appartiennent à des classes consécutives d'histogramme.

 Vous pouvez spécifier un nombre de classes ou un vecteur de bornes strictement croissantes. La dernière classe inclut sa borne droite.


== Fonction(s) utilisée(s)

histcounts

== Exemple

Compter des valeurs avec des bornes de classes explicites.

``````matlab
x = [0 1 1 2 3 3 4];
[N, edges, bin] = histcounts(x, 0:2:4)
``````


== Voir aussi

#nlink(<elementary_functions:7_indexing_dimensions.sortrows>)[sortrows];, #nlink(<graphics:1_plots.4_data_distribution_plots.histogram>)[histogram];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
