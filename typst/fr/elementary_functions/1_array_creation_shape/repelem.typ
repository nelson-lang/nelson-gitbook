#import "../nelson_help.typ": *

= repelem <elementary_functions:1_array_creation_shape.repelem>

Répète les éléments d'un tableau.

== Syntaxe

- #raw("B = repelem(V, n)");
- #raw("B = repelem(V, r)");
- #raw("B = repelem(A, r, c)");

== Argument d'entrée

/ V: vecteur.
/ A: matrice.
/ n: nombre de répétitions : entier scalaire.
/ r, c: nombres de répétitions : entier scalaire ou vecteur.

== Argument de sortie

/ B: résultat : vecteur ou matrice.

== Description

#strong[repelem(V, n)]; répète chaque élément du vecteur #strong[V]; #strong[n]; fois.

 #strong[repelem(V, r)]; utilise un vecteur #strong[r]; pour répéter l'élément #strong[V(i)]; exactement #strong[r(i)]; fois.

 #strong[repelem(A, r, c)]; répète les lignes de la matrice #strong[r]; fois et les colonnes #strong[c]; fois.


== Exemple

``````matlab
repelem([1 2 3], 2)
repelem([1 2 3], [1 2 3])
``````


== Voir aussi

#nlink(<elementary_functions:1_array_creation_shape.repmat>)[repmat];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
