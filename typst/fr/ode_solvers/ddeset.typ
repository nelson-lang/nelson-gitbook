#import "nelson_help.typ": *

= ddeset <ode_solvers:ddeset>

Crée ou met à jour des options DDE.

== Syntaxe

- #raw("options = ddeset()");
- #raw("options = ddeset(name, value)");

== Description

#strong[ddeset]; crée une structure d'options pour les solveurs d'équations a retard. Elle accepte les options ODE communes ainsi que #strong[InitialY]; et #strong[Jumps];.

 

#table(
  columns: 2,
  [Option], [Rôle], 
  [#strong[InitialY];], [Valeur d historique initiale utilisée quand un historique structure n est pas fourni.], 
  [#strong[Jumps];], [Instants de discontinuité connus.], 
  [Options EDO communes], [Tolérances, pas, événements et sorties partagés avec #strong[odeset];.], 
)

== Exemple

Exemple complet des fonctionnalités DDE et BVP ajoutées.

``````matlab
rootPath = modulepath('ode_solvers', 'root');
run([rootPath, '/examples/dde_bvp_added_features_example.m'])
``````


== Voir aussi

#nlink(<ode_solvers:ddeget>)[ddeget];, #nlink(<ode_solvers:dde23>)[dde23];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
