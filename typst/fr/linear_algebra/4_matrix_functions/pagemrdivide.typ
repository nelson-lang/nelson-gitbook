#import "../nelson_help.typ": *

= pagemrdivide <linear_algebra:4_matrix_functions.pagemrdivide>

Division matricielle à droite page par page.

== Syntaxe

- #raw("X = pagemrdivide(B, A)");
- #raw("[X, rcondA] = pagemrdivide(B, A)");

== Argument d'entrée

/ B: un tableau N-D single ou double.
/ A: un tableau N-D single ou double avec autant de colonnes que #strong[B];.

== Argument de sortie

/ X: le tableau des solutions : #strong[X(:,:,i) \= B(:,:,i) \/ A(:,:,i)];.
/ rcondA: un tableau 1 x 1 x pages des estimations du conditionnement réciproque des pages de #strong[A];.

== Description

#strong[X \= pagemrdivide(B, A)]; résout #strong[X(:,:,i) \* A(:,:,i) \= B(:,:,i)]; pour chaque page, comme #strong[mrdivide];.

 Les dimensions au-delà de la deuxième doivent être égales ou valoir 1 : une dimension de taille 1 est répétée pour correspondre à l'autre entrée. Aucun avertissement n'est affiché pour les pages mal conditionnées.


== Exemple

``````matlab
A = cat(3, [4 1; 2 3], [2 0; 1 5]);
X = pagemrdivide([1 2], A)
``````


== Voir aussi

#nlink(<linear_algebra:4_matrix_functions.pagemldivide>)[pagemldivide];, #nlink(<linear_algebra:4_matrix_functions.pagemtimes>)[pagemtimes];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
