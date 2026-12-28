#import "../nelson_help.typ": *

= histc <elementary_functions:7_indexing_dimensions.histc>

Comptage d'histogramme avec bornes explicites.

== Syntaxe

- #raw("N = histc(X, edges)");
- #raw("[N, bin] = histc(X, edges)");
- #raw("N = histc(X, edges, dim)");

== Argument d'entrée

/ X: Tableau numérique ou logique.
/ edges: Vecteur numérique de bornes.
/ dim: Dimension de travail.

== Argument de sortie

/ N: Comptages pour chaque intervalle.
/ bin: Indice de classe pour chaque élément de X.

== Description

#strong[histc]; compte les valeurs dans les classes définies par #strong[edges];. Les valeurs égales à la dernière borne sont comptées dans la dernière classe.


== Exemple

``````matlab
[N, bin] = histc([0 1 1.5 2], [0 1 2])
``````


== Voir aussi

#nlink(<elementary_functions:7_indexing_dimensions.histcounts>)[histcounts];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Auteur: Allan CORNET
