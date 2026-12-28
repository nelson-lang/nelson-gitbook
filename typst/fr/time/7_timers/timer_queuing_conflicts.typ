#import "../nelson_help.typ": *

= Conflits de file de timers <time:7_timers.timer_queuing_conflicts>

Contrôler le comportement lorsque des callbacks de timer sont encore en file quand un timer a cadence fixe se déclenche à nouveau.

== Description

L'exécution des callbacks de timer est sérialisée par l'évaluateur. Un timer a cadence fixe peut se declencher à nouveau alors qu'un callback #strong[TimerFcn]; précédent est encore en file ou en cours. La propriété #strong[BusyMode]; contrôle la résolution de ce conflit par Nelson.

 

#table(
  columns: 2,
  [BusyMode], [Comportement], 
  [drop], [Conserve au plus un callback en attente pour le timer. Les déclenchements supplémentaires sont ignorés.], 
  [queue], [Met chaque déclenchement en file. Le timer peut continuer à exécuter des callbacks après le passage des heures de déclenchement prévues.], 
  [error], [Arrête le timer et exécute #strong[ErrorFcn];, puis #strong[StopFcn]; si ces callbacks sont définis.], 
)
 #strong[BusyMode]; s'applique à l'exécution #strong[fixedRate];. Pour #strong[fixedDelay]; et #strong[fixedSpacing];, le déclenchement suivant est planifie après la fin du callback, donc les callbacks ne s'accumulent pas de la même manière.


== Exemples

Utiliser le mode queue lorsque chaque déclenchement planifie doit être conservé.

``````matlab
t = timer('ExecutionMode', 'fixedRate', ...
  'BusyMode', 'queue', ...
  'Period', 0.02, ...
  'TasksToExecute', 3, ...
  'TimerFcn', @(src, event) sleep(0.03));
start(t);
wait(t);
get(t, 'TasksExecuted')
delete(t);
``````

Utiliser le mode error pour arrêter le timer lorsque la file de callbacks ne suit pas.

``````matlab
t = timer('ExecutionMode', 'fixedRate', ...
  'BusyMode', 'error', ...
  'Period', 0.02, ...
  'TasksToExecute', 5, ...
  'TimerFcn', @(src, event) sleep(0.03), ...
  'ErrorFcn', @(src, event) disp('timer queue conflict'));
start(t);
wait(t);
get(t, 'Running')
delete(t);
``````


== Voir aussi

#nlink(<time:7_timers.timer>)[timer];, #nlink(<time:7_timers.timer_callback_functions>)[Fonctions de callback de timer];, #nlink(<time:7_timers.timer.set>)[set];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
