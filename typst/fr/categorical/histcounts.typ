#import "nelson_help.typ": *

= histcounts <categorical:histcounts>

Compter les valeurs catégorielles pour des resumes de type histogramme.

== Syntaxe

- #raw("counts = histcounts(A)");

== Argument d'entrée

/ A: Tableau catégoriel d'entrée.

== Argument de sortie

/ counts: Comptes pour chaque catégorie, dans l'ordre des catégories.

== Description

#strong[histcounts]; retourne les comptes de catégories d'un tableau catégoriel.

 Le résultat est équivalent à #strong[countcats(A)];; les éléments non définis sont ignorés.


== Exemple

Compter les valeurs de chaque catégorie.

``````matlab
A = categorical({'red','blue','red'}); counts = histcounts(A)
``````


== Voir aussi

#nlink(<categorical:countcats>)[countcats];, #nlink(<categorical:categories>)[categories];, #nlink(<categorical:isundefined>)[isundefined];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
