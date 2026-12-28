#import "nelson_help.typ": *

= gammaincinv <special_functions:gammaincinv>

Inverse de la fonction gamma incomplète régularisée.

== Syntaxe

- #raw("X = gammaincinv(Y, A)");
- #raw("X = gammaincinv(Y, A, type)");

== Argument d'entrée

/ Y: probabilités dans \[0, 1\] : un tableau réel single ou double.
/ A: un tableau réel positif ou nul de la taille de #strong[Y];, ou un scalaire.
/ type: #strong['lower']; (par défaut) ou #strong['upper'];.

== Argument de sortie

/ X: valeurs telles que #strong[gammainc(X, A, type) \= Y];.

== Description

#strong[X \= gammaincinv(Y, A)]; renvoie #strong[X]; tel que #strong[gammainc(X, A) \= Y];. Avec #strong['upper'];, #strong[X]; résout #strong[gammainc(X, A, 'upper') \= Y];, ce qui garde toute la précision pour les petites probabilités de queue supérieure.

 #strong[Y]; et #strong[A]; doivent avoir la même taille, ou l'un des deux est un scalaire. #strong[gammaincinv(0, A)]; vaut #strong[0]; et #strong[gammaincinv(1, A)]; vaut #strong[Inf];.

 Des itérations de Newton sur #strong[log(X)]; partent de la meilleure de trois approximations et restent dans un encadrement réduit par dichotomie.


== Exemple

``````matlab
x = gammaincinv([0.1 0.5 0.9], 2)
gammainc(x, 2)
``````


== Voir aussi

#nlink(<special_functions:gammainc>)[gammainc];, #nlink(<special_functions:betaincinv>)[betaincinv];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
