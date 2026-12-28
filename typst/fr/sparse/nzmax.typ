#import "nelson_help.typ": *

= nzmax <sparse:nzmax>

Taille réservée pour les éléments non nuls.

== Syntaxe

- #raw("v = nzmax(M)");

== Argument d'entrée

/ M: tableau numérique, logique ou caractère, sparse ou plein.

== Argument de sortie

/ v: une valeur entière.

== Description

#strong[nzmax]; retourne la quantité de stockage allouée pour les éléments non nuls.

 Pour les tableaux pleins, #strong[nzmax]; retourne #strong[numel(M)];. Pour les matrices sparse, il retourne la capacité de stockage sparse réservée, qui peut être supérieure à #strong[nnz(M)];.

 Les matrices sparse double, single, logiques, double complexes et single complexes sont prises en charge. Les valeurs nulles stockées peuvent contribuer a la capacité réservée même si #strong[nnz]; les ignore.


== Exemples

``````matlab
I = [1 2 3];
J = [3 1 2];
V = [32 42 53];
sp = sparse(I, J, V, 5, 4, 10)
size(sp)
nnz(sp)
nzmax(sp)
``````

``````matlab
S = sparse([1 2 1 2], [1 1 2 2], single([0 -0 complex(0, 0) complex(0, 2)]), 2, 2, 4);
[nnz(S), nzmax(S)]
``````


== Voir aussi

#nlink(<sparse:sparse>)[sparse];, #nlink(<sparse:nnz>)[nnz];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [comportement sparse single et stockage réserve documentes],
  [1.0.0], [version initiale],
)

// Auteur: Allan CORNET
