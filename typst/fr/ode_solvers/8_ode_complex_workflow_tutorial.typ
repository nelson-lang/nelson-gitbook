#import "nelson_help.typ": *

= tutoriel edo complexe <ode_solvers:8_ode_complex_workflow_tutorial>

Résoudre des problèmes EDO objet avec des états complexes.

== Description

Utilisez #strong[SeparateComplexParts]; avec le workflow objet quand une équation est écrite avec des états complexes mais que l'intégration doit avancer les parties réelles et imaginaires séparément en interne.

 

#table(
  columns: 3,
  [Mode], [Réglage], [Comportement], 
  [Complexe natif], [#strong[SeparateComplexParts]; \= #strong['off'];], [Utilise les valeurs complexes directement quand le solveur choisi les supporte.], 
  [Système réel sépare], [#strong[SeparateComplexParts]; \= #strong['on'];], [Intègre les parties réelles et imaginaires comme un système réel.], 
  [Forme retournée], [Forme de l'état initial original.], [Les résultats reprennent la disposition de l'état utilisateur.], 
)
 Les fonctions utilisateur reçoivent des valeurs complexes. L'objet résultat retourne conserve aussi des tableaux complexes #strong[Solution]; et #strong[EventSolution];.

 Le même workflow prend en charge l'interpolation avec #strong[deval];, les objets d'événement, les fonctions de sortie, les matrices de masse, les jacobiens et les équations totalement implicites.


== Exemples

Résoudre un problème complexe scalaire.

``````matlab
problem = ode('ODEFcn', @(t,y) y .* t + 2 * 1i, ...
  'InitialValue', 1 + 1i, ...
  'SeparateComplexParts', 'on');
result = solve(problem, 0, 2);
value = result.Solution(:, length(result.Time))
``````

Interpoler un résultat complexe.

``````matlab
problem = ode('ODEFcn', @(t,y) 1i * y, ...
  'InitialValue', 1, ...
  'SeparateComplexParts', 'on');
result = solve(problem, 0, 1);
yhalf = deval(result, 0.5)
``````

Arrêter sur un événement d'état complexe.

``````matlab
event = odeEvent('EventFcn', @(t,y) imag(y) - 0.5, ...
  'Response', 'stop');
problem = ode('ODEFcn', @(t,y) 1 + 1i, ...
  'InitialValue', 0, ...
  'SeparateComplexParts', 'on', ...
  'EventDefinition', event);
result = solve(problem, 0, 1);
result.EventSolution
``````


== Voir aussi

#nlink(<ode_solvers:ode>)[ode];, #nlink(<ode_solvers:odeEvent>)[odeEvent];, #nlink(<ode_solvers:deval>)[deval];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
