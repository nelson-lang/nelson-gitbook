#import "nelson_help.typ": *

= symrcm <sparse:symrcm>

Permutation Reverse Cuthill-McKee.

== Syntaxe

- #raw("p = symrcm(S)");

== Argument d'entrée

/ S: une matrice carrée sparse ou pleine a virgule flottante ou logique.

== Argument de sortie

/ p: vecteur ligne de permutation.

== Description

#strong[symrcm]; retourne une permutation Reverse Cuthill-McKee calculée à partir du motif non nul symetrise de #strong[S];.

 La permutation peut réduire la largeur de bande avant des factorisations sparse ou des solveurs itératifs.

 Les matrices carrées double, single, logiques, double complexes et single complexes sont prises en charge, en représentation pleine ou sparse. Pour une entrée sparse, les valeurs nulles stockées sont ignorées lors de la construction du graphe.

 La permutation retournée est un vecteur ligne d'indices bases sur un. L'expression #strong[S(p,p)]; réordonne les lignes et les colonnes de manière cohérente.


== Exemples

``````matlab
S = sparse([0 1 0 0; 1 0 1 0; 0 1 0 1; 0 0 1 0]);
p = symrcm(S)

``````

``````matlab
S = sparse(single([0 1i; 0 0]));
p = symrcm(S)

``````


== Voir aussi

#nlink(<sparse:sparse>)[sparse];, #nlink(<linear_algebra:5_matrix_properties.bandwidth>)[bandwidth];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
