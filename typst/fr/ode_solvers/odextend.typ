#import "nelson_help.typ": *

= odextend <ode_solvers:odextend>

Prolonger une solution EDO.

== Syntaxe

- #raw("solout = odextend(sol, odefun, tfinal)");
- #raw("solout = odextend(sol, odefun, tfinal, options)");

== Description

#strong[odextend]; continue une solution depuis son dernier point calcule jusqu'a un nouveau temps final.

 

#table(
  columns: 2,
  [Élément], [Détails], 
  [Solution en entrée], [Structure #strong[sol]; existante retournée par un solveur ODE.], 
  [Continuation], [Étend la solution vers un nouveau temps final avec la même définition du problème.], 
  [Options], [Les options peuvent ajuster tolérances, événements, callbacks de sortie et limites de pas.], 
  [Résultat], [Nouvelle structure #strong[sol]; compatible avec #strong[deval];.], 
)
 Quand #strong[odefun]; est vide, la fonction stockée dans la solution d'entrée est réutilisée. Si le temps final demande est déjà couvert par l'intervalle de solution, la solution d'entrée est retournée. Prolonger dans la direction opposée est une erreur. Les champs d'événements sont conservés et prolonges quand des données d'événements existent. Les solutions sans données d'événements ne reçoivent pas de champs #strong[xe];, #strong[ye]; ou #strong[ie]; vides.


== Exemple

``````matlab
sol = ode45(@(t,y) -y, [0 0.5], 1);
sol = odextend(sol, [], 1)
``````


== Voir aussi

#nlink(<ode_solvers:deval>)[deval];, #nlink(<ode_solvers:odeset>)[odeset];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
