#import "nelson_help.typ": *

= bvpinit <ode_solvers:bvpinit>

Crée une estimation initiale BVP.

== Syntaxe

- #raw("solinit = bvpinit(xinit, yinit)");
- #raw("solinit = bvpinit(xinit, yinit, parameters)");

== Description

#strong[bvpinit]; crée le maillage initial, l'estimation d'état et les paramètres inconnus optionnels utilisés par les solveurs BVP.

 

#table(
  columns: 3,
  [Entrée], [Forme acceptée], [Rôle], 
  [#strong[xinit];], [Vecteur de maillage croissant.], [Définit le premier maillage BVP.], 
  [#strong[yinit];], [Vecteur constant, tableau sur le maillage ou handle de fonction.], [Définit l'estimation initiale de la solution.], 
  [#strong[parameters];], [Vecteur optionnel.], [Estimation initiale des paramètres inconnus.], 
  [#strong[solinit];], [Structure.], [Entrée pour #strong[bvp4c]; et #strong[bvp5c];.], 
)

== Exemple

Exemple complet des fonctionnalités DDE et BVP ajoutées.

``````matlab
rootPath = modulepath('ode_solvers', 'root');
run([rootPath, '/examples/dde_bvp_added_features_example.m'])
``````


== Voir aussi

#nlink(<ode_solvers:bvp4c>)[bvp4c];, #nlink(<ode_solvers:bvp5c>)[bvp5c];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
