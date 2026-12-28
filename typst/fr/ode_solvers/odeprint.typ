#import "nelson_help.typ": *

= odeprint <ode_solvers:odeprint>

Fonction de sortie EDO pour la console.

== Syntaxe

- #raw("status = odeprint(t, y, flag)");

== Description

#strong[odeprint]; est un callback de sortie pour les solveurs EDO. Il affiche les points de sortie acceptés et retourne #strong[0]; pour poursuivre l'intégration.

 

#table(
  columns: 3,
  [Flag], [Moment d'appel], [Valeur retournée], 
  [#strong['init'];], [Avant le début des sorties d'intégration.], [#strong[0]; ou #strong[false]; pour continuer.], 
  [#strong[''];], [Aux points de sortie acceptés.], [#strong[0]; ou #strong[false]; pour continuer; #strong[1]; ou #strong[true]; arrête l'intégration.], 
  [#strong['done'];], [Après la fin de l'intégration.], [La valeur retournée est ignorée.], 
)

== Voir aussi

#nlink(<ode_solvers:odeset>)[odeset];, #nlink(<ode_solvers:odeplot>)[odeplot];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
