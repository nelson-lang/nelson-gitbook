#import "nelson_help.typ": *

= expint <special_functions:expint>

Intégrale exponentielle.

== Syntaxe

- #raw("Y = expint(X)");

== Argument d'entrée

/ X: un tableau réel ou complexe, single ou double.

== Argument de sortie

/ Y: un tableau de la taille et de la classe de #strong[X];.

== Description

#strong[Y \= expint(X)]; évalue l'intégrale exponentielle #strong[E1(x)];, intégrale de #strong[exp(-t) \/ t]; de #strong[x]; à l'infini, prolongée aux valeurs complexes.

 Pour les valeurs réelles négatives, le résultat est complexe avec une partie imaginaire de #strong[-pi];. #strong[expint(0)]; vaut #strong[Inf];.

 Une série entière est utilisée près de l'origine et sur le demi-plan gauche, et une fraction continue ailleurs.


== Exemple

``````matlab
expint([0.5 1 2])
expint(-1)
expint(1 + 2i)
``````


== Voir aussi

#nlink(<special_functions:gammainc>)[gammainc];, #nlink(<elementary_functions:2_elementary_math.exp>)[exp];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
