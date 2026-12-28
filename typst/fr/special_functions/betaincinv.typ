#import "nelson_help.typ": *

= betaincinv <special_functions:betaincinv>

Inverse de la fonction bêta incomplète régularisée.

== Syntaxe

- #raw("X = betaincinv(Y, Z, W)");
- #raw("X = betaincinv(Y, Z, W, type)");

== Argument d'entrée

/ Y: probabilités dans \[0, 1\] : un tableau réel single ou double.
/ Z: un tableau réel positif ou nul, ou un scalaire.
/ W: un tableau réel positif ou nul, ou un scalaire.
/ type: #strong['lower']; (par défaut) ou #strong['upper'];.

== Argument de sortie

/ X: valeurs dans \[0, 1\] telles que #strong[betainc(X, Z, W, type) \= Y];.

== Description

#strong[X \= betaincinv(Y, Z, W)]; renvoie #strong[X]; tel que #strong[betainc(X, Z, W) \= Y];. Avec #strong['upper'];, #strong[X]; résout #strong[betainc(X, Z, W, 'upper') \= Y];.

 Les entrées doivent avoir la même taille, ou être des scalaires. #strong[betaincinv(0, Z, W)]; vaut #strong[0]; et #strong[betaincinv(1, Z, W)]; vaut #strong[1];.

 Des itérations de Newton sur le logit #strong[log(X \/ (1 - X))]; partent de la meilleure de trois approximations et restent dans un encadrement réduit par dichotomie.


== Exemple

``````matlab
x = betaincinv([0.1 0.5 0.9], 2, 3)
betainc(x, 2, 3)
``````


== Voir aussi

#nlink(<special_functions:betainc>)[betainc];, #nlink(<special_functions:gammaincinv>)[gammaincinv];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
