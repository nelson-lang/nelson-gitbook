#import "../nelson_help.typ": *

= pagelsqminnorm <linear_algebra:4_matrix_functions.pagelsqminnorm>

Solution des moindres carrés de norme minimale page par page.

== Syntaxe

- #raw("X = pagelsqminnorm(A, B)");
- #raw("X = pagelsqminnorm(A, B, tol)");
- #raw("X = pagelsqminnorm(..., rankWarn)");

== Argument d'entrée

/ A: un tableau N-D single ou double.
/ B: un tableau N-D single ou double avec autant de lignes que #strong[A];.
/ tol: tolérance de rang, voir #strong[lsqminnorm];.
/ rankWarn: #strong['nowarn']; (par défaut) ou #strong['warn'];.

== Argument de sortie

/ X: le tableau des solutions : #strong[X(:,:,i) \= lsqminnorm(A(:,:,i), B(:,:,i))];.

== Description

#strong[X \= pagelsqminnorm(A, B)]; applique #strong[lsqminnorm]; à chaque page. Les dimensions au-delà de la deuxième doivent être égales ou valoir 1 : une dimension de taille 1 est répétée pour correspondre à l'autre entrée.


== Exemple

``````matlab
X = pagelsqminnorm(cat(3, [1 2; 2 4], [1 0; 0 2]), cat(3, [1; 2], [1; 1]))
``````


== Voir aussi

#nlink(<linear_algebra:1_linear_systems.lsqminnorm>)[lsqminnorm];, #nlink(<linear_algebra:4_matrix_functions.pagemldivide>)[pagemldivide];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
