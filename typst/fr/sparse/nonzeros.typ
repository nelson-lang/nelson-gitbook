#import "nelson_help.typ": *

= nonzeros <sparse:nonzeros>

Éléments non nuls d'une matrice.

== Syntaxe

- #raw("v = nonzeros(A)");

== Argument d'entrée

/ A: tableau numérique, logique ou caractère, y compris les matrices sparse numériques et logiques.

== Argument de sortie

/ v: vecteur colonne dense contenant les valeurs non nulles de A.

== Description

#strong[nonzeros]; retourne les valeurs non nulles de #strong[A]; dans l'ordre colonne.

 Pour une entrée sparse, la sortie est un vecteur colonne dense contenant seulement les valeurs réellement non nulles. Les valeurs nulles stockées dans une matrice sparse sont ignorées.

 La sortie conserve la classe des valeurs de #strong[A];, y compris les entrées single, single complexes, logiques et entières.


== Exemples

``````matlab
A = sparse([1 0 2; 0 3 0]);
v = nonzeros(A)

``````

``````matlab
S = sparse([1 2 1 2], [1 1 2 2], single([0 -0 complex(0, 0) complex(0, 2)]), 2, 2, 4);
v = nonzeros(S)

``````


== Voir aussi

#nlink(<elementary_functions:7_indexing_dimensions.find>)[find];, #nlink(<sparse:sparse>)[sparse];, #nlink(<sparse:nnz>)[nnz];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
