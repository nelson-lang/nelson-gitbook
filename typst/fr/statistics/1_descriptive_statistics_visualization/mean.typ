#import "../nelson_help.typ": *

= mean <statistics:1_descriptive_statistics_visualization.mean>

Moyenne des éléments d'un tableau.

== Syntaxe

- #raw("R = mean(M)");
- #raw("R = mean(M, d)");
- #raw("R = mean(M, 'all')");
- #raw("R = mean(M, d, t)");
- #raw("R = mean(M, 'all', t)");
- #raw("R = mean(M, d, t, f)");
- #raw("R = mean(M, 'all', t, f)");
- #raw("R = mean(M, vecdim, t, f)");

== Argument d'entrée

/ M: un tableau de double, single, entiers, ...
/ d: dimension le long de laquelle opérer : scalaire entier positif.
/ vecdim: vecteur d'entiers positifs : dimensions selon lesquelles opérer.
/ t: une chaîne : 'default', 'double' ou 'native'.
/ f: une chaîne : 'includenan' ou 'omitnan'.

== Argument de sortie

/ R: Moyenne des éléments du tableau.

== Description

#strong[R \= mean(M)]; renvoie la moyenne (valeur moyenne) des éléments du tableau M.

 La moyenne arithmétique d'un ensemble de valeurs

 #latex("x_1, x_2, \\ldots, x_n"); est définie comme :

 #latex("\\bar{x} = \\frac{1}{n} \\sum_{i=1}^{n} x_i"); où

 #latex("n"); est le nombre d'éléments.

 #strong[R \= mean(M, vecdim)]; calcule la moyenne sur toutes les dimensions listées dans vecdim : chaque résultat est la somme des éléments sélectionnés divisée par leur nombre. Avec #strong['omitnan'];, les NaN sont exclus des deux. Avec #strong['native'];, la moyenne d'entiers est calculée en double puis arrondie une seule fois dans la classe de M.

 Pour un M logique, #strong['native']; utilise la somme logique, qui sature à true : le résultat est double, 1\/n si au moins un élément sélectionné est vrai et 0 sinon (par exemple, #strong[mean(logical(\[1 0 1 1\]), 'native')]; vaut 0.25). #strong['default']; et #strong['double']; renvoient la vraie moyenne.


== Fonction(s) utilisée(s)

median mode std var

== Exemple

``````matlab
M = uint8([10:30:70;20:30:80;30:30:90]);
R = mean(M, 'native')
``````


== Voir aussi

#nlink(<data_analysis:sum>)[sum];, #nlink(<data_analysis:prod>)[prod];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [version initiale],
)

// Auteur: Allan CORNET
