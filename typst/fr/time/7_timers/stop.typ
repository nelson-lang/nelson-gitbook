#import "../nelson_help.typ": *

= stop <time:7_timers.stop>

Arrêter un objet timer en cours d'exécution.

== Syntaxe

- #raw("stop(t)");

== Argument d'entrée

/ t: Objet timer ou tableau d'objets timer.

== Description

#strong[stop]; arrête les timers en cours d'exécution. Si un timer a une propriété #strong[StopFcn];, Nelson l'exécute lorsque le timer passe de l'état en cours a l'état arrête.

 L'appel de #strong[stop]; sur un timer déjà arrête laisse le timer arrête.


== Exemple

Arrêter un timer répète avant qu'il atteigne sa limite de tâches.

``````matlab
t = timer('ExecutionMode', 'fixedSpacing', ...
  'Period', 0.2, ...
  'TasksToExecute', Inf, ...
  'TimerFcn', @(src, event) disp('tick'), ...
  'StopFcn', @(src, event) disp('stopped'));
start(t);
sleep(0.35);
stop(t);
delete(t);
``````


== Voir aussi

#nlink(<time:7_timers.timer>)[timer];, #nlink(<time:7_timers.start>)[start];, #nlink(<time:7_timers.wait>)[wait];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
