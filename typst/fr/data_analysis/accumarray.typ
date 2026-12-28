#import "nelson_help.typ": *

= accumarray <data_analysis:accumarray>

Construit un tableau par accumulation.

== Syntaxe

- #raw("A = accumarray(subs, val)");
- #raw("A = accumarray(subs, val, sz)");
- #raw("A = accumarray(subs, val, sz, fun)");
- #raw("A = accumarray(subs, val, sz, fun, fillval)");
- #raw("A = accumarray(subs, val, sz, fun, fillval, issparse)");

== Argument d'entrée

/ subs: indices : vecteur colonne, matrice d'entiers positifs (une colonne par dimension) ou tableau de cellules de vecteurs d'indices.
/ val: valeurs à accumuler : vecteur ou scalaire, numérique, logique ou caractère.
/ sz: taille de la sortie : vecteur ligne ou \[\].
/ fun: fonction d'accumulation : handle de fonction (défaut \@sum).
/ fillval: valeur des positions vides (défaut 0) : un scalaire de la classe de la sortie, ou une cellule scalaire pour une sortie en cellules.
/ issparse: scalaire logique : true retourne un tableau creux (valeurs double ou single, remplissage nul).

== Argument de sortie

/ A: tableau accumulé.

== Description

#strong[accumarray(subs, val)]; regroupe les éléments de #strong[val]; selon les indices de #strong[subs]; et applique #strong[\@sum]; à chaque groupe.

 Chaque ligne de #strong[subs]; désigne la position de sortie ou la valeur correspondante de #strong[val]; est accumulée.

 #strong[fun]; remplace la somme par défaut, et #strong[fillval]; fixe la valeur des positions ne recevant aucune contribution.

 Classe de la sortie : la somme par défaut retourné #strong[single]; pour des valeurs single et #strong[double]; pour toute autre classe (les sommes entières ne saturent pas). Avec #strong[fun];, la sortie prend la classe des valeurs retournées par #strong[fun];, qui reçoit chaque groupe avec la classe de #strong[val]; ; chaque appel doit retourner un scalaire de même classe. Une fonction retournant une cellule scalaire donne un tableau de cellules.

 #strong[fillval]; doit avoir la classe de la sortie. Si aucun groupe n'est formé, #strong[fun]; n'est jamais appelée et la sortie prend la classe de #strong[fillval]; (double par défaut).


== Exemple

``````matlab
accumarray([1;2;1;3], [10;20;30;40])
accumarray([1;1;2], [3;5;7], [], @max)
class(accumarray([1;2;1], single([1;2;3])))
accumarray([1;2;1], int8([1;2;3]), [], @max)
``````


== Voir aussi

#nlink(<data_analysis:sum>)[sum];, #nlink(<data_analysis:unique>)[unique];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
