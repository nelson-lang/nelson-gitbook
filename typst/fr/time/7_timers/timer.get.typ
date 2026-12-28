#import "../nelson_help.typ": *

= timer.get <time:7_timers.timer.get>

Obtenir les valeurs des propriétés de timer.

== Syntaxe

- #raw("value = get(t, 'PropertyName')");
- #raw("values = get(t)");

== Argument d'entrée

/ t: Objet timer. Utilisez un timer scalaire pour demander toutes les propriétés.
/ PropertyName: Nom de la propriété a interroger.

== Argument de sortie

/ value: Valeur de propriété demandée.
/ values: Structure scalaire contenant les valeurs des propriétés du timer.

== Description

#strong[get]; retourne la valeur d'une propriété de timer nommée. L'appel de #strong[get]; avec seulement un timer scalaire retourne une structure contenant toutes les propriétés du timer, y compris les propriétés en lecture seule comme #strong[Running];, #strong[TasksExecuted];, #strong[AveragePeriod]; et #strong[InstantPeriod];.


== Exemples

Interroger une propriété puis toutes les propriétés.

``````matlab
t = timer('Name', 'getExample', ...
  'StartDelay', 0.2, ...
  'TimerFcn', @(src, event) disp('done'));
delay = get(t, 'StartDelay')
props = get(t)
delete(t);
``````

Lire le nombre de tâches terminées après la fin d'un timer répète.

``````matlab
t = timer('ExecutionMode', 'fixedSpacing', ...
  'Period', 0.05, ...
  'TasksToExecute', 2, ...
  'TimerFcn', @(src, event) disp('tick'));
start(t);
wait(t);
executed = get(t, 'TasksExecuted')
delete(t);
``````


== Voir aussi

#nlink(<time:7_timers.timer>)[timer];, #nlink(<time:7_timers.timer.set>)[set];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
