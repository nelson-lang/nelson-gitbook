#import "nelson_help.typ": *

= colperm <sparse:colperm>

Permutation de colonnes triée par nombre de non-zéros.

== Syntaxe

- #raw("p = colperm(S)");

== Argument d'entrée

/ S: une matrice creuse ou pleine.

== Argument de sortie

/ p: une permutation en vecteur ligne.

== Description

#strong[p \= colperm(S)]; ordonne les colonnes de #strong[S]; par nombre croissant de valeurs non nulles ; les colonnes de même nombre gardent leur ordre. #strong[S(:, p)]; crée souvent moins de remplissage dans les factorisations.


== Exemple

``````matlab
S = sparse([1 0 1; 1 1 1; 0 0 1; 1 0 0]);
p = colperm(S)
``````


== Voir aussi

#nlink(<sparse:symrcm>)[symrcm];, #nlink(<sparse:nnz>)[nnz];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
