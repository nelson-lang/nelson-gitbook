#import "nelson_help.typ": *

= bvpget <ode_solvers:bvpget>

Récupère une option BVP.

== Syntaxe

- #raw("value = bvpget(options, name)");
- #raw("value = bvpget(options, name, defaultValue)");

== Description

#strong[bvpget]; récupère une valeur d'une structure d'options BVP et retourne la valeur par défaut quand l'option est vide.

 

#table(
  columns: 2,
  [Appel], [Rôle], 
  [#strong[value \= \*get(options,name)];], [Retourne la valeur stockée pour #strong[name];.], 
  [#strong[value \= \*get(options,name,default)];], [Retourne #strong[default]; si l option est absente ou vide.], 
)

== Exemple

Exemple complet des fonctionnalités DDE et BVP ajoutées.

``````matlab
rootPath = modulepath('ode_solvers', 'root');
run([rootPath, '/examples/dde_bvp_added_features_example.m'])
``````


== Voir aussi

#nlink(<ode_solvers:bvpset>)[bvpset];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
