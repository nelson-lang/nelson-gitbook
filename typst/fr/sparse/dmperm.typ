#import "nelson_help.typ": *

= dmperm <sparse:dmperm>

Décomposition de Dulmage-Mendelsohn.

== Syntaxe

- #raw("p = dmperm(A)");
- #raw("[p, q, r, s, cc, rr] = dmperm(A)");

== Argument d'entrée

/ A: matrice pleine ou sparse, à virgule flottante ou logique.

== Argument de sortie

/ p: avec une seule sortie, p(j) est la ligne associée à la colonne j, ou 0. Sinon, permutation des lignes.
/ q: permutation des colonnes.
/ r, s: limites des blocs : le bloc k est A(p(r(k):r(k+1)-1), q(s(k):s(k+1)-1)).
/ cc, rr: limites des blocs grossiers.

== Description

#strong[dmperm]; permute les lignes et les colonnes de A pour que A(p, q) soit triangulaire supérieure par blocs. Seule la position des éléments non nuls est utilisée.


== Exemple

``````matlab
A = [1 0 1; 0 1 0; 1 0 1];
[p, q, r, s] = dmperm(A);
A(p, q)
``````


== Voir aussi

#nlink(<sparse:sprank>)[sprank];, #nlink(<sparse:symrcm>)[symrcm];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
