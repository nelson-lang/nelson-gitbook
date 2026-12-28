#import "nelson_help.typ": *

= spalloc <sparse:spalloc>

Crée une matrice sparse avec stockage réserve.

== Syntaxe

- #raw("S = spalloc(m, n, nz)");

== Argument d'entrée

/ m: nombre de lignes.
/ n: nombre de colonnes.
/ nz: stockage demandé pour les éléments non nuls.

== Argument de sortie

/ S: une matrice sparse double.

== Description

#strong[spalloc]; crée une matrice sparse double m-par-n et réserve du stockage pour au plus #strong[nz]; éléments non nuls.


== Exemple

``````matlab
S = spalloc(3, 4, 5)
nzmax(S)
``````


== Voir aussi

#nlink(<sparse:sparse>)[sparse];, #nlink(<sparse:nzmax>)[nzmax];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
