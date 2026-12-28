#import "nelson_help.typ": *

= ddeget <ode_solvers:ddeget>

Récupère une option DDE.

== Syntaxe

- #raw("value = ddeget(options, name)");
- #raw("value = ddeget(options, name, defaultValue)");

== Description

#strong[ddeget]; récupère une valeur d'une structure d'options DDE et retourne la valeur par défaut quand l'option est vide.

 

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

#nlink(<ode_solvers:ddeset>)[ddeset];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
