#import "nelson_help.typ": *

= compan <polynomial_functions:compan>

Matrice compagnon.

== Syntaxe

- #raw("A = compan(c)");

== Argument d'entrée

/ c: un vecteur de coefficients polynomiaux, en puissances décroissantes.

== Argument de sortie

/ A: la matrice compagnon dont la première ligne est #strong[-c(2:end) \/ c(1)]; et dont la première sous-diagonale vaut un.

== Description

#strong[compan]; retourne la matrice compagnon du polynôme dont les coefficients sont #strong[c];.

 Les valeurs propres de la matrice compagnon sont les racines du polynôme, donc #strong[eig(compan(c))]; et #strong[roots(c)]; donnent les mêmes valeurs.

 Pour un vecteur de longueur n, le résultat est une matrice (n-1) par (n-1). Un coefficient unique retourne une matrice vide.


== Exemple

``````matlab
A = compan([1 -6 11 -6])
r = eig(A)

``````


== Voir aussi

#nlink(<polynomial_functions:roots>)[roots];, #nlink(<polynomial_functions:poly>)[poly];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Auteur: Allan CORNET
