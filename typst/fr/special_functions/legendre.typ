#import "nelson_help.typ": *

= legendre <special_functions:legendre>

Fonctions de Legendre associées.

== Syntaxe

- #raw("P = legendre(n, X)");
- #raw("P = legendre(n, X, normalization)");

== Argument d'entrée

/ n: degré : un scalaire entier positif ou nul.
/ X: un tableau réel single ou double avec des valeurs dans \[-1, 1\].
/ normalization: #strong['unnorm']; (par défaut), #strong['sch']; (semi-normalisée de Schmidt) ou #strong['norm']; (complètement normalisée).

== Argument de sortie

/ P: valeurs des ordres #strong[m \= 0..n]; le long de la première dimension.

== Description

#strong[P \= legendre(n, X)]; évalue les fonctions de Legendre associées #strong[P(n, m, x)]; de degré #strong[n]; et d'ordres #strong[m \= 0, 1, ..., n];, avec le facteur #strong[(-1)^m];. La ligne #strong[m + 1]; de #strong[P]; contient l'ordre #strong[m];.

 Pour un vecteur #strong[X];, #strong[P]; est de taille #strong[(n + 1)]; x #strong[numel(X)];. Pour un tableau, #strong[P]; est de taille #strong[\[n + 1, size(X)\]];.

 #strong['sch']; multiplié par #strong[(-1)^m \* sqrt(2 \* (n - m)! \/ (n + m)!)]; pour #strong[m \> 0];, et #strong['norm']; par #strong[(-1)^m \* sqrt((n + 1\/2) \* (n - m)! \/ (n + m)!)];.

 Les valeurs sont calculées avec une récurrence normalisée qui ne déborde pas pour les grands #strong[n];.


== Exemple

``````matlab
legendre(2, [0 0.5 1])
legendre(3, 0.1, 'sch')
``````


== Voir aussi

#nlink(<polynomial_functions:polyval>)[polyval];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
