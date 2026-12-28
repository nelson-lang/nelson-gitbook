#import "nelson_help.typ": *

= ode78 <ode_solvers:ode78>

Solveur EDO non raide haut ordre.

== Syntaxe

- #raw("[t, y] = ode78(odefun, tspan, y0)");

== Description

#strong[ode78]; expose une entrée de solveur non raide avec le moteur adaptatif partagé.

 

#table(
  columns: 2,
  [Élément], [Détails], 
  [Forme du problème], [#strong[y' \= f(t,y)];, avec valeur initiale #strong[y0];.], 
  [Entrées], [#strong[odefun];, #strong[tspan];, #strong[y0];, et options créées avec #strong[odeset];.], 
  [Sorties], [#strong[\[t,y\]]; pour les tableaux ou #strong[sol]; pour une structure compatible avec #strong[deval]; et #strong[odextend];.], 
  [Événements], [Les options #strong[Events]; renseignent #strong[te];, #strong[ye]; et #strong[ie]; ou les champs #strong[xe];, #strong[ye]; et #strong[ie]; de la structure.], 
)

== Exemple

``````matlab
[t, y] = ode78(@(t,y) -y, [0 1], 1)
``````


== Voir aussi

#nlink(<ode_solvers:ode89>)[ode89];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
