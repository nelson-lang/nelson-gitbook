#import "nelson_help.typ": *

= odeEvent <ode_solvers:odeEvent>

Description d'événement pour le flux objet EDO.

== Syntaxe

- #raw("E = odeEvent(eventFcn)");
- #raw("E = odeEvent(nom, valeur)");

== Description

#strong[odeEvent]; stocke une fonction d'événement et sa politique pour le flux objet #strong[ode];.

 

#table(
  columns: 3,
  [Objet], [Rôle], [Utilisé par], 
  [#strong[odeEvent];], [Stocke une définition reutilisable pour le workflow objet #strong[ode];.], [La propriété correspondante de #strong[ode]; et #strong[solve];.], 
  [Validation], [Vérifie les noms et formes supportés au moment de la construction.], [Les tests et erreurs restent explicites avant intégration.], 
)
 #strong[EventFcn]; peut retourner seulement les valeurs d'événement. Dans ce cas #strong[Direction]; contrôle le sens de croisement et #strong[Response]; contrôle si le solveur continue ou s'arrête. Les fonctions d'événement historiques qui retournent valeur, drapeaux terminaux et direction sont aussi acceptées. Ces trois sorties doivent contenir le même nombre d'éléments finis.

 #strong[Direction]; accepte #strong[both];, #strong[increasing]; ou #strong[decreasing];. #strong[Response]; accepte #strong[proceed];, #strong[stop]; ou #strong[callback];. Quand #strong[Response]; vaut #strong[callback];, #strong[CallbackFcn]; est appelée avec le temps d'événement, la solution d'événement, l'indice d'événement et les paramètres optionnels du problème. Elle peut retourner un drapeau d'arrêt scalaire et une solution d'événement mise à jour.


== Exemples

Arrêter quand la solution atteint un demi.

``````matlab
E = odeEvent('EventFcn', @(t,y) y - 0.5, ...
  'Direction', 'increasing', ...
  'Response', 'stop');
problem = ode('ODEFcn', @(t,y) 1, 'InitialValue', 0, 'EventDefinition', E);
result = solve(problem, 0, 1)
``````

Appeler un callback au point d'événement.

``````matlab
function [stop, y] = myEventCallback(t, y, index)
  stop = true;
end
E = odeEvent('EventFcn', @(t,y) y - 0.5, ...
  'Response', 'callback', ...
  'CallbackFcn', @myEventCallback);
problem = ode('ODEFcn', @(t,y) 1, 'InitialValue', 0, 'EventDefinition', E);
result = solve(problem, 0, 1)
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
