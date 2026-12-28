#import "nelson_help.typ": *

= tutoriel objet edo <ode_solvers:7_ode_object_workflow_tutorial>

Définir et résoudre des problèmes EDO avec des objets.

== Description

La classe #strong[ode]; stocke une définition de problème : équation, état initial, paramètres, événements, matrice de masse, Jacobien et options de solveur.

 

#table(
  columns: 2,
  [Propriété], [Rôle], 
  [#strong[ODEFcn];, #strong[InitialValue];], [Définit l'équation différentielle et l'état initial.], 
  [#strong[Solver];, #strong[SolverOptions];], [Sélectionne la méthode d'intégration et ses options.], 
  [#strong[EventDefinition];, #strong[MassMatrix];, #strong[Jacobian];], [Ajoute événements, matrice de masse ou jacobien.], 
  [#strong[Sensitivity];, #strong[DelayDefinition];], [Ajoute sensibilités ou retards quand le workflow choisi le permet.], 
)
 Appelez #strong[solve]; pour obtenir un objet résultat, ou #strong[solutionFcn]; pour obtenir une fonction d'interpolation et l'objet de résultat.


== Exemples

Créer un objet problème reutilisable.

``````matlab
problem = ode('ODEFcn', @(t,y,rate) -rate * y, ...
  'InitialValue', 1, 'Parameters', {2});
result = solve(problem, 0, 1)
``````

Utiliser solutionFcn pour interpoler.

``````matlab
problem = ode('ODEFcn', @(t,y) -y, 'InitialValue', 1);
[f, result] = solutionFcn(problem, 0, 1);
f(0.5)
``````


== Voir aussi

#nlink(<ode_solvers:ode>)[ode];, #nlink(<ode_solvers:odeset>)[odeset];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
