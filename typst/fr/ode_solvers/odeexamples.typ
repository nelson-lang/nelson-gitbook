#import "nelson_help.typ": *

= odeexamples <ode_solvers:odeexamples>

Point d'entrée des exemples EDO.

== Syntaxe

- #raw("odeexamples()");

== Description

#strong[odeexamples]; ouvre la page d'aide des workflows EDO, qui contient des exemples exécutables et des tutoriels.

 

#table(
  columns: 3,
  [Exemple], [Objectif], [Sortie], 
  [ODE de base], [Résolution de valeur initiale et sortie dense.], [Courbes de solution et valeurs échantillonnées.], 
  [Événements et matrice de masse], [Localisation d'événements, matrices de masse et options solveur.], [Points d'événement et traces diagnostiques.], 
  [Fonctionnalités DDE\/BVP ajoutées], [Équations a retard et problèmes aux limites.], [Traces et structures de solution.], 
)
 Le répertoire #strong[ode\_solvers\/examples]; contient aussi des scripts complets pour les événements et l'interpolation, les équations totalement implicites, les sensibilités avec retard, les workflows DDE\/BVP et le preconditionnement creux SUNDIALS optionnel.


== Exemples

Ouvrir le point d'entrée des exemples.

``````matlab
odeexamples()
``````

Exécuter l'exemple événements et interpolation.

``````matlab
rootPath = modulepath('ode_solvers', 'root');
run([rootPath, '/examples/ode_object_event_interpolation_example.m'])
``````

Exécuter l'exemple DDE et BVP.

``````matlab
rootPath = modulepath('ode_solvers', 'root');
run([rootPath, '/examples/dde_bvp_added_features_example.m'])
``````

Exécuter l'exemple SUNDIALS optionnel avec preconditionnement creux.

``````matlab
rootPath = modulepath('ode_solvers', 'root');
run([rootPath, '/examples/ode_sundials_sparse_preconditioner_example.m'])
``````


== Voir aussi

#nlink(<ode_solvers:1_ode_workflows>)[workflows EDO];, #nlink(<ode_solvers:ode>)[ode];, #nlink(<ode_solvers:dde23>)[dde23];, #nlink(<ode_solvers:bvp4c>)[bvp4c];, #nlink(<ode_solvers:nelson.ode.options.CVODESStiff>)[nelson.ode.options.CVODESStiff];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
