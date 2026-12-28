#import "nelson_help.typ": *

= ode113 <ode_solvers:ode113>

Entrée de solveur EDO non raide a ordre variable.

== Syntaxe

- #raw("[t, y] = ode113(odefun, tspan, y0)");

== Description

#strong[ode113]; expose l'interface historique et utilise le moteur adaptatif partagé.

 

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
[t, y] = ode113(@(t,y) -y, [0 1], 1)
``````


== Voir aussi

#nlink(<ode_solvers:ode45>)[ode45];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
