#import "nelson_help.typ": *

= psi <special_functions:psi>

Fonctions digamma et polygamma.

== Syntaxe

- #raw("Y = psi(X)");
- #raw("Y = psi(k, X)");

== Argument d'entrée

/ X: un tableau réel positif ou nul, single ou double.
/ k: ordre de la dérivée : un scalaire entier positif ou nul.

== Argument de sortie

/ Y: un tableau de la taille et de la classe de #strong[X];.

== Description

#strong[Y \= psi(X)]; évalue la fonction digamma, dérivée logarithmique de la fonction gamma : #strong[psi(x) \= gamma'(x) \/ gamma(x)];. #strong[psi(0)]; vaut #strong[-Inf];.

 #strong[Y \= psi(k, X)]; évalue la fonction polygamma d'ordre #strong[k];, dérivée #strong[k];-ième de #strong[psi];. #strong[psi(0, X)]; vaut #strong[psi(X)];.

 Les valeurs sont calculées avec le développement asymptotique, après décalage des petits arguments avec la récurrence #strong[psi(x + 1) \= psi(x) + 1\/x];.


== Exemple

``````matlab
psi(1)
psi(1, [1 2 3])
-psi(1) % Euler constant
``````


== Voir aussi

#nlink(<special_functions:gamma>)[gamma];, #nlink(<special_functions:gammaln>)[gammaln];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
