#import "nelson_help.typ": *

= odephas3 <ode_solvers:odephas3>

Fonction de sortie EDO pour portrait de phase 3D.

== Syntaxe

- #raw("status = odephas3(t, y, flag)");

== Description

#strong[odephas3]; trace les trois premières composantes de la solution comme trajectoire de phase en trois dimensions pendant l'exécution d'un solveur EDO.

 

#table(
  columns: 3,
  [Flag], [Moment d'appel], [Valeur retournée], 
  [#strong['init'];], [Avant le début des sorties d'intégration.], [#strong[0]; ou #strong[false]; pour continuer.], 
  [#strong[''];], [Aux points de sortie acceptés.], [#strong[0]; ou #strong[false]; pour continuer; #strong[1]; ou #strong[true]; arrête l'intégration.], 
  [#strong['done'];], [Après la fin de l'intégration.], [La valeur retournée est ignorée.], 
)
 La fonction accepte le protocole de callback de sortie avec #strong[flag]; égal à #strong['init'];, #strong['']; ou #strong['done'];. Elle retourne #strong[0]; pour poursuivre l'intégration.


== Voir aussi

#nlink(<ode_solvers:odephas2>)[odephas2];, #nlink(<ode_solvers:odeplot>)[odeplot];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
