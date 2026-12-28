#import "../nelson_help.typ": *

= lsqminnorm <linear_algebra:1_linear_systems.lsqminnorm>

Solution des moindres carrés de norme minimale d'un système linéaire.

== Syntaxe

- #raw("X = lsqminnorm(A, B)");
- #raw("X = lsqminnorm(A, B, tol)");
- #raw("X = lsqminnorm(..., rankWarn)");

== Argument d'entrée

/ A: une matrice single ou double (une entrée creuse est convertie en pleine).
/ B: une matrice single ou double avec autant de lignes que #strong[A];.
/ tol: tolérance de rang. Par défaut : #strong[max(size(A)) \* eps(norm(A, 'fro'))];.
/ rankWarn: #strong['nowarn']; (par défaut) ou #strong['warn']; pour signaler un rang déficient.

== Argument de sortie

/ X: la solution de plus petite norme parmi les solutions des moindres carrés.

== Description

#strong[X \= lsqminnorm(A, B)]; renvoie la solution des moindres carrés de #strong[A \* X \= B]; de plus petite norme, y compris quand #strong[A]; est de rang déficient ou a plus de colonnes que de lignes.

 Le rang est fixé par une factorisation QR avec pivotage des colonnes : les valeurs diagonales du facteur triangulaire inférieures ou égales à #strong[tol]; sont ignorées. Une décomposition orthogonale complète donne ensuite la solution de norme minimale.

 Avec #strong['warn'];, un avertissement indique le rang quand il est inférieur à #strong[min(size(A))];.


== Exemple

``````matlab
A = [1 2; 2 4];
b = [1; 2];
x = lsqminnorm(A, b)
norm(x)
``````


== Voir aussi

#nlink(<linear_algebra:4_matrix_functions.pagelsqminnorm>)[pagelsqminnorm];, #nlink(<elementary_functions:2_elementary_math.pinv>)[pinv];, #nlink(<linear_algebra:1_linear_systems.lscov>)[lscov];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
