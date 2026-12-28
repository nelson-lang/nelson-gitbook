#import "nelson_help.typ": *

= sprank <sparse:sprank>

Rang structurel d'une matrice.

== Syntaxe

- #raw("r = sprank(S)");

== Argument d'entrée

/ S: une matrice sparse ou pleine a virgule flottante ou logique.

== Argument de sortie

/ r: rang structurel.

== Description

#strong[sprank]; retourne le rang structurel d'une matrice, calcule à partir de son motif non nul.

 La valeur est la taille d'un couplage maximal entre les lignes et les colonnes de la matrice.

 Les matrices double, single, logiques, double complexes et single complexes sont prises en charge, en représentation pleine ou sparse. Pour une entrée sparse, les valeurs nulles stockées sont ignorées lors de la construction du motif structurel.

 Le rang structurel peut être supérieur au rang numérique, car il dépend uniquement des positions des valeurs non nulles et non des dépendances linéaires numériques.


== Exemples

``````matlab
S = sparse([1 1; 1 1]);
r = sprank(S)

``````

``````matlab
S = sparse([1 2 1 2], [1 1 2 2], single([0 -0 complex(0, 0) complex(0, 2)]), 2, 2, 4);
r = sprank(S)

``````


== Voir aussi

#nlink(<sparse:sparse>)[sparse];, #nlink(<sparse:nnz>)[nnz];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
