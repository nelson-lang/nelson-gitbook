#import "nelson_help.typ": *

= nelson.ode.ODEResults <ode_solvers:nelson.ode.ODEResults>

Objet résultat retourné par solve sur un objet ode.

== Syntaxe

- #raw("result = solve(problem, tfinal)");
- #raw("result = solve(problem, t0, tfinal)");
- #raw("result = nelson.ode.ODEResults(sol)");

== Description

#strong[nelson.ode.ODEResults]; stocke le résultat d'une intégration réalisée avec le workflow objet #strong[ode];. L'appel de #strong[solve]; sur un objet #strong[ode]; retourne une instance de cette classe.

 

#table(
  columns: 2,
  [Propriété], [Contenu], 
  [#strong[Time];], [Vecteur ligne des points de temps de l'intégration.], 
  [#strong[Solution];], [Matrice des valeurs de la solution, une ligne par composante et une colonne par point de temps.], 
  [#strong[Sensitivity];], [Valeurs de sensibilité lorsqu'une analyse de sensibilité est demandée, vide sinon.], 
  [#strong[EventTime];], [Instants auxquels des événements ont été détectés, vide lorsqu'aucune fonction d'événement n'est définie.], 
  [#strong[EventSolution];], [Valeurs de la solution aux événements détectés.], 
  [#strong[EventIndex];], [Indices des fonctions d'événement déclenchées.], 
  [#strong[EventSensitivity];], [Valeurs de sensibilité aux événements détectés, vide sinon.], 
  [#strong[AdjointGradient];], [Gradient calculé par analyse de sensibilité adjointe, vide sinon.], 
)
 La classe porte aussi les propriétés cachées #strong[RawSolution]; (la structure de solution sous-jacente, utilisable avec #strong[deval]; et #strong[odextend];), #strong[SolutionValues]; (la transposée de #strong[Solution];, une ligne par point de temps) et #strong[Stats]; (les statistiques du solveur lorsqu'elles sont disponibles).

 Le constructeur #strong[nelson.ode.ODEResults(sol)]; construit un objet résultat à partir d'une structure de solution comportant au moins les champs #strong[x]; et #strong[y];, telle que la structure retournée par les fonctions solveurs. Les propriétés d'événement et de sensibilité sont remplies à partir des champs optionnels #strong[xe];, #strong[ye];, #strong[ie];, #strong[sensitivity];, #strong[eventSensitivity]; et #strong[adjointGradient];. Appele sans argument, le constructeur retourne un objet dont toutes les propriétés sont vides.


== Exemple

Résoudre un problème et inspecter l'objet résultat.

``````matlab
problem = ode('ODEFcn', @(t,y) -y, 'InitialValue', 1);
result = solve(problem, 0, 2);
class(result)
result.Time(end)
result.Solution(:, end)
``````


== Voir aussi

#nlink(<ode_solvers:ode>)[ode];, #nlink(<ode_solvers:deval>)[deval];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
