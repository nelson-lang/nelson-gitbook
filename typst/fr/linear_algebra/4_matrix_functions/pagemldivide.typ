#import "../nelson_help.typ": *

= pagemldivide <linear_algebra:4_matrix_functions.pagemldivide>

Division matricielle à gauche page par page.

== Syntaxe

- #raw("X = pagemldivide(A, B)");
- #raw("[X, rcondA] = pagemldivide(A, B)");

== Argument d'entrée

/ A: un tableau N-D single ou double : chaque page #strong[A(:,:,i)]; est une matrice.
/ B: un tableau N-D single ou double avec autant de lignes que #strong[A];.

== Argument de sortie

/ X: le tableau des solutions : #strong[X(:,:,i) \= A(:,:,i) \\ B(:,:,i)];.
/ rcondA: un tableau 1 x 1 x pages des estimations du conditionnement réciproque des pages de #strong[A];.

== Description

#strong[X \= pagemldivide(A, B)]; résout #strong[A(:,:,i) \* X(:,:,i) \= B(:,:,i)]; pour chaque page. Les pages carrées sont résolues directement et les pages rectangulaires au sens des moindres carrés, comme #strong[mldivide];.

 Les dimensions au-delà de la deuxième doivent être égales ou valoir 1 : une dimension de taille 1 est répétée pour correspondre à l'autre entrée.

 Aucun avertissement n'est affiché pour les pages mal conditionnées : demandez #strong[rcondA]; pour les contrôler. Pour une page rectangulaire, c'est l'estimation de son facteur triangulaire QR.


== Exemple

``````matlab
A = cat(3, [4 1; 2 3], [2 0; 1 5]);
B = cat(3, [1; 2], [3; 4]);
X = pagemldivide(A, B)
``````


== Voir aussi

#nlink(<linear_algebra:4_matrix_functions.pagemrdivide>)[pagemrdivide];, #nlink(<linear_algebra:4_matrix_functions.pagemtimes>)[pagemtimes];, #nlink(<linear_algebra:4_matrix_functions.pageinv>)[pageinv];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
