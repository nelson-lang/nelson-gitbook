#import "nelson_help.typ": *

= spaugment <sparse:spaugment>

Construit une matrice sparse augmentée pour les moindres carrés.

== Syntaxe

- #raw("S = spaugment(A)");
- #raw("S = spaugment(A, c)");

== Argument d'entrée

/ A: matrice 2-D numérique ou logique non vide, sparse ou pleine.
/ c: facteur d'échelle du résidu. Le premier élément est utilisé. La valeur par défaut est max(max(abs(A))) \/ 1000.

== Argument de sortie

/ S: matrice sparse augmentée.

== Description

#strong[spaugment]; construit la matrice sparse #strong[\[c \* I, A; A', 0\]];.

 Cette matrice est utile pour réécrire des problèmes sparse de moindres carrés sous forme de systèmes symétriques indéfinis.

 Les entrées double, single, logiques, double complexes et single complexes sont prises en charge. La sortie est sparse, et les entrées sparse numériques single conservent la classe single.

 Les valeurs nulles stockées dans #strong[A]; sparse sont ignorées par les opérations sparse utilisées pour former la matrice augmentée.


== Exemples

``````matlab
A = sparse([1 0; 2 3; 0 4]);
S = spaugment(A, 2)

``````

``````matlab
A = sparse(single([1 + 2i 0; 0 3]));
S = spaugment(A, single(2))

``````


== Voir aussi

#nlink(<sparse:sparse>)[sparse];, #nlink(<sparse:speye>)[speye];, #nlink(<linear_algebra:6_iterative_solvers.lsqr>)[lsqr];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
