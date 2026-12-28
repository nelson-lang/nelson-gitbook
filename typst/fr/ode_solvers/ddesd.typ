#import "nelson_help.typ": *

= ddesd <ode_solvers:ddesd>

Résout des équations a temps retardes dépendants de l'état.

== Syntaxe

- #raw("sol = ddesd(ddefun, delays, history, tspan)");
- #raw("sol = ddesd(ddefun, delays, history, tspan, options)");

== Description

#strong[ddesd]; résout des équations a retard ou #strong[delays(t,y)]; retourne des temps retardes. Les vecteurs constants sont interprétés comme des lags positifs.

 

#table(
  columns: 2,
  [Élément], [Détails], 
  [Type de retard], [Temps retardes dépendants de #strong[t]; et #strong[y];.], 
  [Callback], [#strong[f(t,y,z)];], 
  [Historique], [Scalaire, vecteur, structure de solution ou fonction selon la forme appelée.], 
  [Solution], [Structure #strong[sol]; avec #strong[x];, #strong[y];, #strong[yp];, #strong[solver]; et interpolation par #strong[deval];.], 
)

== Exemple

Exemple complet des fonctionnalités DDE et BVP ajoutées.

``````matlab
rootPath = modulepath('ode_solvers', 'root');
run([rootPath, '/examples/dde_bvp_added_features_example.m'])
``````


== Voir aussi

#nlink(<ode_solvers:dde23>)[dde23];, #nlink(<ode_solvers:ddensd>)[ddensd];, #nlink(<ode_solvers:deval>)[deval];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
