#import "../nelson_help.typ": *

= diff <linear_algebra:1_linear_systems.diff>

Différences et dérivées approximatives.

== Syntaxe

- #raw("Y = diff(X)");
- #raw("Y = diff(X, n)");
- #raw("Y = diff(X, n, dim)");

== Argument d'entrée

/ X: vector or matrix (real or single)
/ n: différence order: positive integer scalar or \[\]
/ dim: dimension: positive integer scalar

== Argument de sortie

/ Y: difference array: vector or matrix.

== Description

Si #strong[X]; est un vecteur de longueur#strong[n];, le résultat de #strong[diff(X)]; est un vecteur des premières différences#strong[X(2) - X(1), ..., X(n) - X(n-1)];.

 Si #strong[X]; est une matrice, le résultat de #strong[diff(X)]; est une matrice des différences de colonnes le long de la première dimension non-singleton.

 #strong[diff(X, n)]; applique #strong[diff]; #strong[n]; fois le long de cette dimension. Lorsque #strong[n]; n'est pas inférieur à sa longueur, le résultat est vide le long de celle-ci (les autres dimensions sont conservées). #strong[diff(X, n, dim)]; travaille le long de #strong[dim];, qui peut se situer après la dernière dimension de #strong[X]; (sa longueur vaut alors 1).

 Pour un tableau datetime, #strong[diff]; renvoie le temps écoulé entre éléments consécutifs sous forme de tableau duration (un changement d'heure d'été est pris en compte). Pour un tableau duration, le résultat conserve le format d'affichage de #strong[X];.


== Exemples

``````matlab
h = .01; x = 0:h:pi;
X = sin(x.^2);
R = diff(X)
``````

Temps écoulé entre des valeurs datetime.

``````matlab
t = datetime(2024, 10, 27, 0, 30, 0, 'TimeZone', 'Europe/Paris') + hours([0 1 2 4]);
d = diff(t)
``````


== Voir aussi

#nlink(<data_analysis:sum>)[sum];, #nlink(<data_analysis:prod>)[prod];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [version initiale],
  [2.0.0], [entrées datetime et duration ; un ordre non inférieur à la longueur donne un résultat vide le long de la dimension ; toute dimension après la dernière.],
)

// Auteur: Allan CORNET
