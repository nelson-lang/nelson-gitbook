#import "nelson_help.typ": *

= sprandsym <sparse:sprandsym>

Matrice creuse symétrique aléatoire.

== Syntaxe

- #raw("R = sprandsym(S)");
- #raw("R = sprandsym(n, density)");
- #raw("R = sprandsym(n, density, rc)");
- #raw("R = sprandsym(n, density, rc, kind)");

== Argument d'entrée

/ n: taille de la matrice.
/ density: fraction approximative de valeurs non nulles, dans \[0, 1\].
/ S: une matrice carrée dont le triangle inférieur donne la structure creuse.
/ rc: conditionnement réciproque dans (0, 1\], ou un vecteur de n valeurs propres positives.
/ kind: #strong[1]; (par défaut) ou #strong[2];.

== Argument de sortie

/ R: une matrice creuse symétrique.

== Description

#strong[R \= sprandsym(S)]; renvoie une matrice symétrique avec la structure du triangle inférieur de #strong[S]; (reflétée) et des valeurs de loi normale.

 #strong[R \= sprandsym(n, density)]; renvoie une matrice symétrique n x n avec environ #strong[density \* n^2]; valeurs non nulles de loi normale.

 #strong[R \= sprandsym(n, density, rc)]; renvoie une matrice définie positive de conditionnement réciproque #strong[rc]; : les valeurs propres sont réparties géométriquement entre #strong[rc]; et 1 puis mélangées par des rotations planes aléatoires jusqu'à atteindre la densité.


== Exemple

``````matlab
R = sprandsym(6, 0.3);
issymmetric(R)
R = sprandsym(10, 0.2, 1e-2);
cond(full(R))
``````


== Voir aussi

#nlink(<sparse:sprandn>)[sprandn];, #nlink(<sparse:sprand>)[sprand];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
