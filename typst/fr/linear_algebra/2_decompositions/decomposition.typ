#import "../nelson_help.typ": *

= decomposition <linear_algebra:2_decompositions.decomposition>

Décomposition d'une matrice pour résoudre plusieurs systèmes linéaires.

== Syntaxe

- #raw("D = decomposition(A)");
- #raw("D = decomposition(A, type)");
- #raw("D = decomposition(A, type, 'upper')");
- #raw("D = decomposition(A, type, 'lower')");
- #raw("D = decomposition(..., 'CheckCondition', tf)");

== Argument d'entrée

/ A: matrice, double ou single.
/ type: 'auto' (par défaut), 'lu', 'qr', 'chol', 'triangular' ou 'diagonal'.
/ 'upper' ou 'lower': partie de A à utiliser avec 'chol' ou 'triangular'.
/ tf: false pour ne pas afficher l'avertissement sur les matrices mal conditionnées.

== Argument de sortie

/ D: objet décomposition.

== Description

#strong[decomposition]; factorise A une seule fois. D\\b et b\/D réutilisent ensuite les facteurs, ce qui est plus rapide que A\\b avec de nombreux seconds membres.

 D', -D, D\*c et D\/c avec un scalaire c sont pris en charge. #strong[isIllConditioned]; et #strong[rcond]; donnent le conditionnement, et #strong[rank]; le rang d'une décomposition 'qr'.


== Exemple

``````matlab
A = [4 1; 2 3];
D = decomposition(A);
x = D \ [1; 2]
y = D \ [3; 4]
D.Type
``````


== Voir aussi

#nlink(<linear_algebra:2_decompositions.lu>)[lu];, #nlink(<linear_algebra:2_decompositions.chol>)[chol];, #nlink(<linear_algebra:2_decompositions.qr>)[qr];, #nlink(<linear_algebra:1_linear_systems.linsolve>)[linsolve];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
