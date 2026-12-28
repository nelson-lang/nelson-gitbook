#import "../nelson_help.typ": *

= pagepinv <linear_algebra:4_matrix_functions.pagepinv>

Pseudo-inverse page par page.

== Syntaxe

- #raw("Y = pagepinv(X)");
- #raw("Y = pagepinv(X, tol)");

== Argument d'entrée

/ X: un tableau N-D single ou double.
/ tol: tolérance sur les valeurs singulières utilisée pour chaque page.

== Argument de sortie

/ Y: le tableau des pseudo-inversés : #strong[Y(:,:,i) \= pinv(X(:,:,i))];.

== Description

#strong[Y \= pagepinv(X)]; renvoie la pseudo-inverse de Moore-Penrose de chaque page de #strong[X];. Une page m x n donne une page n x m.

 #strong[Y \= pagepinv(X, tol)]; considère comme nulles les valeurs singulières inférieures à #strong[tol];. Par défaut, chaque page utilise la tolérance de #strong[pinv];.


== Exemple

``````matlab
Y = pagepinv(cat(3, [1 2; 2 4], [1 0; 0 2]))
``````


== Voir aussi

#nlink(<elementary_functions:2_elementary_math.pinv>)[pinv];, #nlink(<linear_algebra:4_matrix_functions.pageinv>)[pageinv];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
