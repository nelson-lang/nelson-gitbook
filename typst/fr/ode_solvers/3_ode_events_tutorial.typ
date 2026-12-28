#import "nelson_help.typ": *

= tutoriel evenements edo <ode_solvers:3_ode_events_tutorial>

Localiser des événements pendant une intégration EDO.

== Description

Utilisez l'option #strong[Events]; pour arrêter ou enregistrer les instants ou une fonction événement passe par zéro. Une fonction événement retourne les tableaux value, terminal et direction.

 

#table(
  columns: 2,
  [Sortie événement], [Signification], 
  [#strong[te]; ou #strong[xe];], [Valeur du temps ou de la variable indépendante ou l'événement est localisé.], 
  [#strong[ye];], [Solution au point d'événement.], 
  [#strong[ie];], [Indice de la fonction d'événement qui traverse zéro.], 
  [#strong[isterminal];], [Les valeurs non nulles arrêtent l'intégration.], 
)
 Utilisez les événements terminaux pour arrêter a un seuil et les événements non terminaux pour collecter des instants de diagnostic.


== Exemples

Arrêter quand l'état atteint un demi.

``````matlab
function [value,isterminal,direction] = localHalfEvent(t, y)
  value = y - 0.5;
  isterminal = 1;
  direction = 1;
end
options = odeset('Events', @localHalfEvent);
[t, y, te, ye, ie] = ode45(@(t,y) 1, [0 1], 0, options)
``````

Utiliser un objet événement.

``````matlab
event = odeEvent('EventFcn', @(t,y) y - 0.5, 'Response', 'stop');
problem = ode('ODEFcn', @(t,y) 1, 'InitialValue', 0, 'EventDefinition', event);
result = solve(problem, 0, 1)
``````


== Voir aussi

#nlink(<ode_solvers:odeset>)[odeset];, #nlink(<ode_solvers:odeEvent>)[odeEvent];, #nlink(<ode_solvers:ode45>)[ode45];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
